namespace Nazor.Style;

/// <summary>Controls the end buttons of scrollbars.</summary>
public enum ScrollbarButtons : byte
{
    /// <summary>Shows no end buttons; the thumb uses the whole scrollbar length.</summary>
    None,

    /// <summary>Shows end buttons whenever the scrollbar is shown.</summary>
    Visible,

    /// <summary>
    /// Reserves the end buttons' space at all times but paints them only while the scrollbar is expanded: when the pointer
    /// is over it, its thumb is dragged or one of its buttons is held. The thumb keeps the same track in both states.
    /// </summary>
    Expanded,
}
