namespace Nazor.Style;

/// <summary>Selects the arrow drawn on scrollbar end buttons.</summary>
public enum ScrollbarButtonGlyph : byte
{
    /// <summary>A stroked chevron spanning half of the button's cross size.</summary>
    Chevron,

    /// <summary>A filled triangle with sharp corners, 7/16 of the button's cross size wide and half as tall.</summary>
    Triangle,

    /// <summary>A filled triangle with rounded corners, half of the button's cross size wide and 3/4 as tall.</summary>
    Caret,

    /// <summary>
    /// A raised triangle as wide as 5/8 of the button's cross size and as tall as it is wide: filled with the arrow color
    /// and shaded with the button border colors, highlight on edges facing up or left. The button itself gets no frame.
    /// </summary>
    RaisedTriangle,
}
