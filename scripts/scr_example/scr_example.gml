function DialogSetFontSize(argument0) {
  return environment_set_variable("IMGUI_FONT_SIZE", string(argument0));
}

function DialogSetWindowSize(argument0, argument1) {
  return ((environment_set_variable("IMGUI_DIALOG_WIDTH", string(argument0))) && environment_set_variable("IMGUI_DIALOG_HEIGHT", string(argument1)));
}