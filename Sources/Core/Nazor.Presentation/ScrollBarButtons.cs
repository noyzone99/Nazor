using Nazor.Graphics;
using Nazor.Rendering;
using Nazor.Style;

namespace Nazor.Presentation;

public sealed partial class Scene
{
    private readonly record struct ScrollBarButtonTarget(ElementNode Element, bool Horizontal, bool Decrease);
    private ScrollBarButtonTarget? hoveredScrollBarButton;
    private ScrollBarButtonTarget? pressedScrollBarButton;
    private TimeSpan scrollBarButtonRepeatDue;

    /// <summary>Presses an end button, scrolls one step and starts its configured repeat timer.</summary>
    /// <param name="element">The scroll container.</param>
    /// <param name="horizontal">Whether to press a horizontal scrollbar button.</param>
    /// <param name="decrease">Whether to decrease the scroll offset.</param>
    public void PressScrollBarButton(ElementNode element, bool horizontal, bool decrease)
    {
        var target = new ScrollBarButtonTarget(element, horizontal, decrease);
        pressedScrollBarButton = target;
        scrollBarButtonRepeatDue = Transitions.Clock.Now + GetStyle(element).Get(StyleProperties.ScrollbarButtonRepeatDelay);
        StepScrollBarButton(target);
    }

    /// <summary>Releases the pressed scrollbar end button and cancels its repeat timer.</summary>
    public void ReleaseScrollBarButton() => pressedScrollBarButton = null;

    private bool CanStepScrollBarButton(ScrollBarButtonTarget target)
    {
        if (target.Element.IsRemoved || target.Element.IsDisabled || !IsRendered(target.Element) ||
            GetScrollState(target.Element) is not { } scroll) return false;
        var style = GetStyle(target.Element);
        if (style.Get(StyleProperties.ScrollbarVisibility) == ScrollbarVisibility.None || style.Get(StyleProperties.ScrollbarButtons) == ScrollbarButtons.None ||
            style.Get(StyleProperties.ScrollbarButtonStep).Resolve(0) <= 0) return false;
        var offset = target.Horizontal ? scroll.OffsetX : scroll.OffsetY;
        var max = target.Horizontal ? scroll.MaxOffsetX : scroll.MaxOffsetY;
        return target.Decrease ? offset > 0 : offset < max;
    }

    private void StepScrollBarButton(ScrollBarButtonTarget target)
    {
        if (!CanStepScrollBarButton(target)) return;
        var step = (float)GetStyle(target.Element).Get(StyleProperties.ScrollbarButtonStep).Resolve(0) * (target.Decrease ? -1 : 1);
        ScrollBy(target.Element, target.Horizontal ? step : 0, target.Horizontal ? 0 : step);
    }

    private void RepeatScrollBarButton()
    {
        if (pressedScrollBarButton is not { } target || target != hoveredScrollBarButton || !CanStepScrollBarButton(target)) return;
        var interval = GetStyle(target.Element).Get(StyleProperties.ScrollbarButtonRepeatInterval);
        if (interval <= TimeSpan.Zero || Transitions.Clock.Now < scrollBarButtonRepeatDue) return;
        StepScrollBarButton(target);
        scrollBarButtonRepeatDue = Transitions.Clock.Now + interval;
    }

    private void PaintScrollBarButton(ScrollBarButtonTarget target, Rect bounds, ComputedStyle style, DisplayListBuilder builder)
    {
        if (bounds.IsEmpty) return;
        var element = target.Element;
        var enabled = CanStepScrollBarButton(target);
        var hovered = enabled && target == hoveredScrollBarButton;
        var pressed = hovered && target == pressedScrollBarButton;
        var background = hovered
            ? pressed ? StyleProperties.ScrollbarButtonActiveBackground : StyleProperties.ScrollbarButtonHoverBackground
            : StyleProperties.ScrollbarButtonBackground;
        var color = Effective(element, style, enabled ? StyleProperties.ScrollbarButtonColor : StyleProperties.ScrollbarButtonDisabledColor);
        var fill = ToGraphics(Effective(element, style, background));
        var radius = (float)Effective(element, style, StyleProperties.ScrollbarButtonRadius).Resolve(0);
        if (!fill.IsTransparent) builder.Add(new FillRectangle(bounds, radius, fill));

        var borderWidth = (float)Effective(element, style, StyleProperties.ScrollbarButtonBorderWidth).Resolve(0);
        var shadow = ToGraphics(Effective(element, style, StyleProperties.ScrollbarButtonBorderColor));
        var highlight = Effective(element, style, StyleProperties.ScrollbarButtonBorderHighlightColor).Value is { } light ? ToGraphics(light) : shadow;
        var flat = pressed && Effective(element, style, StyleProperties.ScrollbarButtonActiveBorderColor).Value is { } active ? ToGraphics(active) : (Graphics.Color?)null;
        if (pressed && flat is null) (highlight, shadow) = (shadow, highlight);

        var glyph = style.Get(StyleProperties.ScrollbarButtonGlyph);
        if (glyph != ScrollbarButtonGlyph.RaisedTriangle && borderWidth > 0)
        {
            if (flat is { } ring)
                AddBevel(bounds, radius, borderWidth, ring, ring, builder);
            else
            {
                AddBevel(bounds, radius, borderWidth, highlight, shadow, builder);
                var innerShadow = ToGraphics(Effective(element, style, StyleProperties.ScrollbarButtonInnerBorderColor));
                var innerHighlight = Effective(element, style, StyleProperties.ScrollbarButtonInnerBorderHighlightColor).Value is { } inner
                    ? ToGraphics(inner) : innerShadow;
                if (pressed) (innerHighlight, innerShadow) = (innerShadow, innerHighlight);
                AddBevel(bounds.Deflate(new Thickness(borderWidth, borderWidth, borderWidth, borderWidth)), Math.Max(0, radius - borderWidth),
                    borderWidth, innerHighlight, innerShadow, builder);
            }
        }

        var offset = pressed ? (float)Effective(element, style, StyleProperties.ScrollbarButtonActiveGlyphOffset).Resolve(0) : 0;
        var glyphBounds = offset == 0 ? bounds : new Rect(bounds.X + offset, bounds.Y + offset, bounds.Width, bounds.Height);
        switch (glyph)
        {
            case ScrollbarButtonGlyph.Chevron:
                PaintChevron(glyphBounds, color, target.Horizontal ? target.Decrease ? "chevron-left" : "chevron-right"
                    : target.Decrease ? "chevron-up" : "chevron-down", Length.Zero, 0, 1, builder);
                break;
            case ScrollbarButtonGlyph.RaisedTriangle:
                PaintRaisedArrow(glyphBounds, ToGraphics(color), borderWidth, highlight, shadow, target.Horizontal, target.Decrease, Scale, builder);
                break;
            default:
                PaintScrollBarArrow(glyphBounds, ToGraphics(color), glyph == ScrollbarButtonGlyph.Caret, target.Horizontal, target.Decrease, Scale, builder);
                break;
        }
    }

    private static void AddBevel(Rect rect, float radius, float width, Graphics.Color highlight, Graphics.Color shadow, DisplayListBuilder builder)
    {
        if (rect.IsEmpty || width <= 0 || highlight.IsTransparent && shadow.IsTransparent) return;
        var (leading, trailing) = (new BorderSide(highlight), new BorderSide(shadow));
        builder.Add(new DrawBorder(rect, radius, new Thickness(width, width, width, width), leading, trailing, trailing, leading));
    }

    /// <summary>Draws a Motif-style raised arrow: a filled triangle whose edges facing up or left catch the light.</summary>
    private static void PaintRaisedArrow(Rect bounds, Graphics.Color color, float edge, Graphics.Color highlight, Graphics.Color shadow,
        bool horizontal, bool decrease, float scale, DisplayListBuilder builder)
    {
        var cross = Math.Min(bounds.Width, bounds.Height);
        var size = cross * 5 / 8;
        var device = scale > 0 ? scale : 1;
        float Snap(float value) => MathF.Floor(value * device + 0.5f) / device;
        var (x, y) = (Snap(bounds.X + (bounds.Width - size) / 2), Snap(bounds.Y + (bounds.Height - size) / 2));
        var tip = decrease ? -1 : 1;
        var half = size / 2;
        Point Map(float across, float along) => horizontal ? new(x + half + along, y + half + across) : new(x + half + across, y + half + along);
        Point[] points = [Map(0, tip * half), Map(-half, -tip * half), Map(half, -tip * half)];
        if (!color.IsTransparent) builder.Add(new DrawPolyline(points, 0, color, Filled: true));
        if (edge <= 0) return;
        var center = new Point((points[0].X + points[1].X + points[2].X) / 3, (points[0].Y + points[1].Y + points[2].Y) / 3);
        var inradius = InRadius(points);
        var shrink = inradius > 0 ? Math.Max(0, (inradius - edge / 2) / inradius) : 0;
        Point Inset(Point p) => new(center.X + (p.X - center.X) * shrink, center.Y + (p.Y - center.Y) * shrink);
        for (var i = 0; i < 3; i++)
        {
            var (a, b) = (points[i], points[(i + 1) % 3]);
            var normal = new Point(b.Y - a.Y, a.X - b.X);
            var mid = new Point((a.X + b.X) / 2, (a.Y + b.Y) / 2);
            if (normal.X * (mid.X - center.X) + normal.Y * (mid.Y - center.Y) < 0) normal = new(-normal.X, -normal.Y);
            var lit = normal.X + normal.Y < 0;
            var side = lit ? highlight : shadow;
            if (!side.IsTransparent) builder.Add(new DrawPolyline([Inset(a), Inset(b)], edge, side));
        }

        static float InRadius(Point[] p)
        {
            static float Length(Point a, Point b) => MathF.Sqrt((a.X - b.X) * (a.X - b.X) + (a.Y - b.Y) * (a.Y - b.Y));
            var perimeter = Length(p[0], p[1]) + Length(p[1], p[2]) + Length(p[2], p[0]);
            var area = MathF.Abs((p[1].X - p[0].X) * (p[2].Y - p[0].Y) - (p[2].X - p[0].X) * (p[1].Y - p[0].Y)) / 2;
            return perimeter > 0 ? 2 * area / perimeter : 0;
        }
    }

    /// <summary>Fills a triangle pointing in the button's scroll direction, centered in the button.</summary>
    private static void PaintScrollBarArrow(Rect bounds, Graphics.Color color, bool rounded, bool horizontal, bool decrease, float scale,
        DisplayListBuilder builder)
    {
        if (color.IsTransparent) return;
        var cross = Math.Min(bounds.Width, bounds.Height);
        var width = rounded ? cross / 2 : cross * 7 / 16;
        var height = rounded ? width * 3 / 4 : width * 4 / 7;
        var (x, y) = (bounds.X + bounds.Width / 2, bounds.Y + bounds.Height / 2);
        var tip = decrease ? -1 : 1;
        var device = scale > 0 ? scale : 1;
        float Snap(float value) => MathF.Floor(value * device + 0.5f) / device;
        var (across, along) = horizontal ? (y, x) : (x, y);
        across += Snap(across - width / 2) - (across - width / 2);
        along += Snap(along - tip * height / 2) - (along - tip * height / 2);
        (x, y) = horizontal ? (along, across) : (across, along);
        Point Map(float across, float along) => horizontal ? new(x + along, y + across) : new(x + across, y + along);
        Point[] points = [Map(0, tip * height / 2), Map(-width / 2, -tip * height / 2), Map(width / 2, -tip * height / 2)];
        var corner = rounded ? width / 16 : 0;
        if (corner > 0)
        {
            var (a, b, c) = (Distance(points[1], points[2]), Distance(points[0], points[2]), Distance(points[0], points[1]));
            var perimeter = a + b + c;
            var center = new Point((a * points[0].X + b * points[1].X + c * points[2].X) / perimeter, (a * points[0].Y + b * points[1].Y + c * points[2].Y) / perimeter);
            var inradius = width * height / perimeter;
            var shrink = Math.Max(0, (inradius - corner) / inradius);
            for (var i = 0; i < points.Length; i++)
                points[i] = new(center.X + (points[i].X - center.X) * shrink, center.Y + (points[i].Y - center.Y) * shrink);
        }
        builder.Add(new DrawPolyline(points, 2 * corner, color, Filled: true));

        static float Distance(Point p, Point q) => MathF.Sqrt((p.X - q.X) * (p.X - q.X) + (p.Y - q.Y) * (p.Y - q.Y));
    }
}
