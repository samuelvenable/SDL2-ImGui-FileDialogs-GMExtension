window_set_caption("Dear ImGui File Dialogs");
window_set_min_width(800);
window_set_min_height(600);

dwSystemBackgroundColor = SystemGetBackgroundColor();
dwSystemForegroundColor = SystemGetForegroundColor();
dwSystemAccentColor = SystemGetAccentColor();

// Remember the Good Old Days of GameMaker 8.1 and before?
// Remember the super-customizable Mark Overmars' Pop-Ups?
// Well, they're back, and potentially better than ever...

// Ubuntu requires GTK+3 and related packages to be installed:
// sudo apt install libgtk-3-dev libglib2.0-dev

// Set Window Size for Dialogs:
DialogSetWindowSize(720, 394);

// Set Title Bar Caption of Non-File-or-Directory-Selection Dialogs:
environment_set_variable("IMGUI_DIALOG_CAPTION", window_get_caption());

// Do Not Display Any Dialogs in Borderless Mode (Default Behavior):
environment_set_variable("IMGUI_DIALOG_NOBORDER", string(false));

// Do Not Display Any Dialog as a Fullscreen Window (Default Behavior):
environment_set_variable("IMGUI_DIALOG_FULLSCREEN", string(false));

// Desired Font Size:
scr_example(20);

nDialogId = 0;
