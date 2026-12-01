@media (forced-colors: none) {
    :root {
        font-family: Helvetica, "Liberation Sans", Arial, sans-serif;
        font-size: 13px;
        --nz-surface: #c6b2a8;
        --nz-on-surface: #25201e;
        --nz-control: var(--nz-surface);
        --nz-on-control: #25201e;
        --nz-border: #6a564e;
        --nz-field: #b29f95;
        --nz-on-field: #000000;
        --nz-accent: #1d5e71;
        --nz-on-accent: #ffffff;
        --nz-selection: #285d6e;
        --nz-on-selection: #ffffff;
        --nz-link: #134a66;
        --nz-muted: #51403b;
        --nz-danger: #8c0f1b;
        --cde-title: #eda870;
        --cde-on-title: #2a1e19;
        --cde-title-hover-shade: white;
        --cde-inactive-title: #999999;
        --cde-on-inactive-title: #202020;
        --cde-panel: #4992a7;
        --cde-on-panel: #10232b;
        --cde-light-edge: #e7ded9;
        --cde-dark-edge: #6e605a;
        --cde-pressed: #b69e92;
        --cde-on-pressed: #25201e;
        --cde-focus: #164b69;
        --cde-scrollbar-trough: #a8988f;
        --cde-view: #a99890;
        scrollbar-visibility: visible;
        scrollbar-placement: reserve;
        scrollbar-width: 15px;
        scrollbar-inset: 0;
        scrollbar-radius: 0;
        scrollbar-min-thumb-length: 6px;
        scrollbar-track-color: var(--cde-scrollbar-trough);
        scrollbar-track-border-width: 1px;
        scrollbar-track-border-color: var(--cde-dark-edge);
        scrollbar-thumb-color: var(--nz-control);
        scrollbar-thumb-hover-color: var(--nz-control);
        scrollbar-thumb-active-color: var(--cde-pressed);
        scrollbar-thumb-border-width: 2px;
        scrollbar-thumb-border-color: var(--cde-dark-edge);
        scrollbar-thumb-border-highlight-color: var(--cde-light-edge);
        /* Motif arrows: raised triangles in the face color lying in the trough, lit on the edges facing up or left. Pressing
           one sinks it. Motif keeps the arrows active at the scroll limits. */
        scrollbar-buttons: visible;
        scrollbar-button-glyph: raised-triangle;
        scrollbar-button-length: 15px;
        scrollbar-button-radius: 0;
        scrollbar-button-color: var(--nz-control);
        scrollbar-button-disabled-color: var(--nz-control);
        scrollbar-button-background: transparent;
        scrollbar-button-hover-background: transparent;
        scrollbar-button-active-background: transparent;
        scrollbar-button-border-width: 1px;
        scrollbar-button-border-color: var(--cde-dark-edge);
        scrollbar-button-border-highlight-color: var(--cde-light-edge);
        scrollbar-button-step: 16px;
        scrollbar-button-repeat-delay: 250ms;
        scrollbar-button-repeat-interval: 50ms;
    }

    @media (prefers-color-scheme: dark) {
        :root {
            --nz-surface: #828585;
            --nz-on-surface: #151616;
            --nz-on-control: #151616;
            --nz-border: #414544;
            --nz-field: #737676;
            --nz-on-field: #ffffff;
            --nz-accent: #395951;
            --nz-selection: #454f4c;
            --nz-link: #102420;
            --nz-muted: #1c2322;
            --cde-title: #87b4b0;
            --cde-on-title: #162a28;
            --cde-inactive-title: #767279;
            --cde-on-inactive-title: #ffffff;
            --cde-panel: #636f6d;
            --cde-on-panel: #ffffff;
            --cde-light-edge: #c5c7c7;
            --cde-dark-edge: #414544;
            --cde-pressed: #737575;
            --cde-on-pressed: #ffffff;
            --cde-focus: #133b36;
            --cde-scrollbar-trough: #6f7171;
            --cde-view: #6f7272;
        }

        Button[intent="danger"]:not([appearance="accent"], :disabled),
        FieldError, LabelRequiredMark { color: #390008; }
        MenuItem[intent="danger"]:not(:disabled) { color: #ffd9d8; }
    }

    :focus-visible { outline: 2px solid var(--cde-focus); outline-offset: 2px; }
    :disabled { color: var(--nz-muted); }
    MenuItem[intent="danger"]:is(:hover, :focus):where(:not(:disabled)) { color: var(--nz-on-selection); }
    MenuItem:is(:hover, :focus):not(:disabled) > MenuItemDescription { color: inherit; }
    :root[frame-owner="nazor"][client-titlebar] {
        -window-frame-border: 3px solid var(--cde-title);
        -window-frame-border-radius: 0px;
        -window-frame-box-shadow: none;
    }
    :root[frame-owner="nazor"][client-titlebar][window-state="normal"] > WindowContent {
        border: 2px solid var(--cde-dark-edge);
        border-top-color: var(--cde-light-edge);
        border-left-color: var(--cde-light-edge);
    }
    TitleBar {
        background: var(--cde-title);
        color: var(--cde-on-title);
        border-top: 2px solid var(--cde-light-edge);
        border-bottom: 2px solid var(--cde-dark-edge);
    }
    TitleBar[source="nazor"] { position: relative; }
    TitleBar[source="nazor"][height="standard"] {
        min-height: max(var(--nz-window-controls-height, 26px), 26px);
    }
    TitleBar[source="nazor"] > TitleBarHeading {
        position: absolute;
        inset: 0 104px;
        justify-content: center;
        pointer-events: none;
    }
    :root:window-inactive {
        --cde-title: var(--cde-inactive-title);
        --cde-on-title: var(--cde-on-inactive-title);
        --cde-title-hover-shade: black;
    }
    TitleBarTitle { font-size: 13px; font-weight: 700; }
    CaptionButtons { align-items: center; gap: 2px; padding: 0 4px; }
    CaptionButtonsButton {
        width: 22px;
        min-height: 22px;
        background: var(--cde-title);
        color: var(--cde-on-title);
        border: 2px solid var(--cde-dark-edge);
        border-top-color: var(--cde-light-edge);
        border-left-color: var(--cde-light-edge);
    }
    CaptionButtonsButton:hover:not(:disabled),
    CaptionButtonsButton[kind="close"]:hover:not(:disabled) {
        background: color-mix(in srgb, var(--cde-title) 85%, var(--cde-title-hover-shade));
        color: var(--cde-on-title);
    }
    CaptionButtonsButton:active:not(:disabled),
    CaptionButtonsButton[kind="close"]:active:not(:disabled) {
        background: var(--cde-pressed);
        color: var(--cde-on-pressed);
        border-color: var(--cde-light-edge);
        border-top-color: var(--cde-dark-edge);
        border-left-color: var(--cde-dark-edge);
    }
    CaptionButtonsButton[kind="close"] { order: -1; margin-right: 4px; }
    CaptionButtonsGlyph[kind="minimize"] {
        width: 4px; height: 4px; stroke-trim-end: 0;
        border: 1px solid; border-color: var(--cde-light-edge) var(--cde-dark-edge) var(--cde-dark-edge) var(--cde-light-edge);
    }
    CaptionButtonsGlyph[kind="maximize"], CaptionButtonsGlyph[kind="restore"] {
        width: 10px; height: 10px; margin: 0;
        border: 1px solid; border-color: var(--cde-light-edge) var(--cde-dark-edge) var(--cde-dark-edge) var(--cde-light-edge);
    }
    CaptionButtonsGlyphBack { display: none; }
    CaptionButtonsGlyph[kind="close"] {
        width: 11px; height: 4px;
        border: 1px solid; border-color: var(--cde-light-edge) var(--cde-dark-edge) var(--cde-dark-edge) var(--cde-light-edge);
    }
    CaptionButtonsGlyphStroke { display: none; }
    StatusBar {
        min-height: 22px; margin: 0; padding: 0 6px; border: 2px solid;
        border-color: var(--cde-dark-edge) var(--cde-light-edge) var(--cde-light-edge) var(--cde-dark-edge);
        background: var(--nz-surface); color: var(--nz-on-surface); font-size: 13px;
    }
    StatusBarSection + StatusBarSection { border-left: 2px solid var(--cde-dark-edge); }
    MenuBarItem { padding: 3px 10px; border: 2px solid transparent; }
    MenuBarItem:hover { background: transparent; color: var(--cde-on-panel); }
    MenuBarItem:focus, MenuBarItem[expanded] {
        background: var(--cde-panel); color: var(--cde-on-panel);
        border-color: var(--cde-light-edge) var(--cde-dark-edge) var(--cde-dark-edge) var(--cde-light-edge);
    }
    ListView, TreeView, ListBox, GridView { background: var(--cde-view); color: var(--nz-on-surface); }
    CaptionButtonsButton:disabled, CaptionButtonsButton[kind="close"]:disabled:is(:hover, :active) {
        background: var(--cde-title);
        color: var(--cde-on-title);
        opacity: 0.5;
    }
    Toolbar, MenuBar, TableHeaderCell { background: var(--cde-panel); color: var(--cde-on-panel); }
    Toolbar, MenuBar { border-bottom: 2px solid var(--cde-dark-edge); }

    Button, ToggleButton { min-height: 28px; padding: 2px 10px; }
    Button:where([appearance="standard"]:not([default], [shape="pill"], [shape="circle"])),
    Button[default]:where(:is([appearance="standard"], [appearance="accent"]):not(:disabled, [shape="pill"], [shape="circle"], [intent="danger"], [intent="warning"], [intent="success"])),
    ToggleButton:where([appearance="standard"]:not([pressed], [shape="pill"], [shape="circle"])),
    SliderThumb, Menu, SelectPopup, ComboBoxPopup, SearchFieldPopup, ContextMenu, Dialog, DialogContainer,
    AlertDialog, Popover, PopoverContainer, Toast, CommandPalette, Card:where([appearance="standard"]),
    Expander, SegmentedControl {
        border-width: 2px;
        border-top-color: var(--cde-light-edge);
        border-left-color: var(--cde-light-edge);
        border-right-color: var(--cde-dark-edge);
        border-bottom-color: var(--cde-dark-edge);
    }
    Button[default]:where(:is([appearance="standard"], [appearance="accent"]):not(:disabled, [shape="pill"], [shape="circle"], [intent="danger"], [intent="warning"], [intent="success"])) {
        background: var(--nz-control);
        color: var(--nz-on-control);
        box-shadow: 0 0 0 1px var(--nz-on-control);
    }
    Button:active:where([appearance="standard"]:not(:disabled, [shape="pill"], [shape="circle"])),
    Button[default]:active:where([appearance="accent"]:not(:disabled, [shape="pill"], [shape="circle"], [intent="danger"], [intent="warning"], [intent="success"])),
    ToggleButton:active:where([appearance="standard"]:not(:disabled, [shape="pill"], [shape="circle"])),
    ToggleButton[pressed]:where([appearance="standard"]:not(:disabled, [shape="pill"], [shape="circle"])) {
        background: var(--cde-pressed);
        color: var(--cde-on-pressed);
        border-width: 2px;
        border-top-color: var(--cde-dark-edge);
        border-left-color: var(--cde-dark-edge);
        border-right-color: var(--cde-light-edge);
        border-bottom-color: var(--cde-light-edge);
    }

    :is(TextField, TextArea, Select, NumberField, ComboBox, SearchField, PasswordField, TokenField,
        DateField, TimeField, MaskedField, ShortcutField):where([appearance="outline"]),
    CheckBoxMark, RadioButtonMark, RadioButton:hover:not(:disabled) > RadioButtonMark,
    SwitchTrack, SliderTrack, ProgressBarTrack {
        border-width: 2px;
        border-top-color: var(--cde-dark-edge);
        border-left-color: var(--cde-dark-edge);
        border-right-color: var(--cde-light-edge);
        border-bottom-color: var(--cde-light-edge);
    }
    :is(TextField, TextArea, Select, NumberField, ComboBox, SearchField, PasswordField, TokenField,
        DateField, TimeField, MaskedField, ShortcutField):is([appearance="plain"], [appearance="filled"], [appearance="underline"]):not(:disabled) {
        color: var(--nz-on-control);
    }
    CheckBoxMark { width: 16px; height: 16px; }
    RadioButtonMark { width: 12px; height: 12px; margin: 2px; border-radius: 0; transform: rotate(45deg); }
    RadioButtonDot { width: 4px; height: 4px; border-radius: 0; }
    CheckBox:is(:checked, [indeterminate]):not(:disabled) > CheckBoxMark,
    RadioButton:checked:not(:disabled) > RadioButtonMark {
        background: var(--cde-pressed);
        color: var(--cde-on-pressed);
        border-color: var(--cde-light-edge);
        border-top-color: var(--cde-dark-edge);
        border-left-color: var(--cde-dark-edge);
    }
    RadioButton:checked:not(:disabled) > RadioButtonMark > RadioButtonDot { background: var(--cde-on-pressed); }
    SwitchTrack, SwitchThumb { border-radius: 0; }
    ProgressBarTrack { height: 11px; }
    Menu, ContextMenu, Tooltip, TooltipContainer {
        background: var(--cde-panel);
        color: var(--cde-on-panel);
        --nz-muted: var(--cde-on-panel);
    }
    MenuItem:disabled, MenuCheckItem:disabled, MenuRadioItem:disabled, Submenu:disabled { opacity: 0.6; }
    MenuItemDescription { color: inherit; }
    Dialog, DialogContainer { padding: 10px; gap: 10px; }
    AlertDialog { padding: 10px; row-gap: 10px; }
    DialogFooter, AlertDialogFooter { gap: 10px; }
    DialogButton > Button { min-width: 76px; }
    Tab, Tabs[presentation="document"] Tab { border: 2px solid transparent; border-radius: 0; }
    Tab[selected]:where(:not(:disabled)) {
        background: var(--nz-control);
        color: var(--nz-on-control);
        border-top-color: var(--cde-light-edge);
        border-left-color: var(--cde-light-edge);
        border-right-color: var(--cde-dark-edge);
    }
}
