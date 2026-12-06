// Remember the Good Old Days of GameMaker 8.1 and before?
// Remember the super-customizable Mark Overmars' Pop-Ups?
// Well, they're back, and potentially better than ever...

// Ubuntu requires GTK+3 and related packages to be installed:
// sudo apt install libgtk-3-dev libglib2.0-dev libgio-2.0-dev

// All Parts of the Dialogs have Editable Text
// Not only useful to change the wording of it
// Also good for creating your own translation 
// American English is the Language by Default
// There are Two Other Language Localizations:
DialogSetLocaleToAmericanEnglish();
//DialogSetLocaleToSimplifiedChinese();
//DialogSetLocaleToBrazilianPortuguese();

// Set Window Size for Dialogs:
DialogSetWindowSize(720, 394);

if (os_type == os_windows) {
  // Embed All Dialogs in Main Game Window (Windows-Only):
  environment_set_variable("IMGUI_DIALOG_EMBEDDED", string(true));
} else if (os_type == os_linux) {
  // Force Linux Adwaita Theme Blue Accent Color:
  environment_unset_variable("XDG_CURRENT_DESKTOP");
  // Uncomment the line below for Ubuntu Orange Core Accent Color:
  // environment_set_variable("XDG_CURRENT_DESKTOP", "ubuntu:GNOME");
}

// Set Title Bar Caption of Non-File-or-Directory-Selection Dialogs:
environment_set_variable("IMGUI_DIALOG_CAPTION", window_get_caption());

// Do Not Display Any Dialogs in Borderless Mode (Default Behavior):
environment_set_variable("IMGUI_DIALOG_NOBORDER", string(false));

// Do Not Display Any Dialog as a Fullscreen Window (Default Behavior):
environment_set_variable("IMGUI_DIALOG_FULLSCREEN", string(false));

// Desired Font Size:
DialogSetFontSize(20);

nDialogId = 0;
