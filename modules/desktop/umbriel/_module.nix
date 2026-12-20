_: {
  xdg.configFile = {
    "umbriel/config.toml" = {
      source = ./files/config.toml;
      force = true;
    };
    "umbriel/custom.toml".source = ./files/custom.toml;
    "umbriel/appearance.toml".source = ./files/appearance.toml;
    "umbriel/shaders".source = ./files/shaders;
    "umbriel/scratchpads.toml".source = ./files/scratchpads.toml;
    "umbriel/core" = {
      source = ./files/core;
      force = true;
    };
    "umbriel/binds" = {
      source = ./files/binds;
      force = true;
    };
    "umbriel/rules" = {
      source = ./files/rules;
      force = true;
    };
  };
}
