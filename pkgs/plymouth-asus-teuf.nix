{
  lib,
  stdenvNoCC,
  librsvg,
}:

let
  logoSvg = builtins.toFile "asus-teuf-logo.svg" ''
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340">
      <defs>
        <linearGradient id="tufGold" x1="0%" y1="0%" x2="100%" y2="100%">
          <stop offset="0%" stop-color="#FFD000"/>
          <stop offset="50%" stop-color="#FFA200"/>
          <stop offset="100%" stop-color="#FF6B00"/>
        </linearGradient>
        <linearGradient id="tufSteel" x1="0%" y1="0%" x2="0%" y2="100%">
          <stop offset="0%" stop-color="#FFFFFF"/>
          <stop offset="100%" stop-color="#B0B4BC"/>
        </linearGradient>
      </defs>

      <!-- Geometric TUF-style angular wings / shield emblem -->
      <g transform="translate(320, 105)">
        <!-- Outer left wing -->
        <polygon points="-135,-30 -65,-30 -45,-10 -95,-10 -115,10 -55,10 -35,30 -110,30" fill="url(#tufGold)"/>
        <!-- Outer right wing -->
        <polygon points="135,-30 65,-30 45,-10 95,-10 115,10 55,10 35,30 110,30" fill="url(#tufGold)"/>

        <!-- Central angular shield -->
        <polygon points="0,-58 48,-32 38,34 0,58 -38,34 -48,-32" fill="#141519" stroke="url(#tufGold)" stroke-width="5"/>
        <!-- Inner geometric "T" / chevron -->
        <polygon points="-28,-22 28,-22 22,-8 7,-8 7,30 -7,30 -7,-8 -22,-8" fill="url(#tufSteel)"/>
        <!-- Accent rave/fan slash -->
        <polygon points="-18,38 0,48 18,38 10,32 0,38 -10,32" fill="url(#tufGold)"/>
      </g>

      <!-- ASUS TEUF GAMING -->
      <text x="320" y="218" text-anchor="middle"
            font-family="DejaVu Sans, Liberation Sans, sans-serif"
            font-weight="900" font-size="38" letter-spacing="6"
            fill="url(#tufSteel)">ASUS <tspan fill="url(#tufGold)">TEUF</tspan> GAMING</text>

      <!-- Angular divider -->
      <polygon points="120,236 520,236 508,240 132,240" fill="url(#tufGold)" opacity="0.85"/>

      <!-- Parody Slogan -->
      <text x="320" y="272" text-anchor="middle"
            font-family="DejaVu Sans Mono, Liberation Mono, monospace"
            font-weight="700" font-size="16" letter-spacing="3.5"
            fill="#9CA3AF">CERTIFIED RAVE &amp; FAN NOISE</text>
    </svg>
  '';

  barBgSvg = builtins.toFile "progress-bg.svg" ''
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 360 10" width="360" height="10">
      <polygon points="6,0 360,0 354,10 0,10" fill="#1F2229" stroke="#374151" stroke-width="1"/>
    </svg>
  '';

  barFgSvg = builtins.toFile "progress-fg.svg" ''
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 360 10" width="360" height="10">
      <defs>
        <linearGradient id="barGrad" x1="0%" y1="0%" x2="100%" y2="0%">
          <stop offset="0%" stop-color="#FF6B00"/>
          <stop offset="50%" stop-color="#FFA200"/>
          <stop offset="100%" stop-color="#FFD000"/>
        </linearGradient>
      </defs>
      <polygon points="6,0 360,0 354,10 0,10" fill="url(#barGrad)"/>
    </svg>
  '';

  plymouthConfig = ''
    [Plymouth Theme]
    Name=ASUS TEUF Gaming
    Description=ASUS TEUF Gaming - Certified Rave & Fan Noise
    ModuleName=script

    [script]
    ImageDir=@out@/share/plymouth/themes/asus-teuf
    ScriptFile=@out@/share/plymouth/themes/asus-teuf/asus-teuf.script
  '';

  plymouthScript = ''
    Window.SetBackgroundTopColor(0.04, 0.04, 0.05);
    Window.SetBackgroundBottomColor(0.02, 0.02, 0.03);

    logo.image = Image("logo.png");
    logo.sprite = Sprite(logo.image);
    logo.x = Window.GetWidth() / 2 - logo.image.GetWidth() / 2;
    logo.y = Window.GetHeight() / 2 - logo.image.GetHeight() / 2 - 20;
    logo.sprite.SetPosition(logo.x, logo.y, 10);
    logo.sprite.SetOpacity(0);

    bar_bg.image = Image("progress-bg.png");
    bar_bg.sprite = Sprite(bar_bg.image);
    bar_bg.x = Window.GetWidth() / 2 - bar_bg.image.GetWidth() / 2;
    bar_bg.y = logo.y + logo.image.GetHeight() + 12;
    bar_bg.sprite.SetPosition(bar_bg.x, bar_bg.y, 10);
    bar_bg.sprite.SetOpacity(0);

    bar_fg.image = Image("progress-fg.png");
    bar_fg.sprite = Sprite();
    bar_fg.sprite.SetPosition(bar_bg.x, bar_bg.y, 11);
    bar_fg.sprite.SetOpacity(0);

    tick = 0;
    progress_val = 0.05;

    fun refresh_callback() {
      tick++;
      // Smooth fade-in over first ~25 frames
      if (tick < 25) {
        opacity = tick / 25.0;
        logo.sprite.SetOpacity(opacity);
        bar_bg.sprite.SetOpacity(opacity);
        bar_fg.sprite.SetOpacity(opacity);
      } else {
        // Subtle "rave & fan" pulse on the progress bar
        pulse = 0.85 + 0.15 * Math.Sin(tick * 0.15);
        bar_fg.sprite.SetOpacity(pulse);
      }
    }
    Plymouth.SetRefreshFunction(refresh_callback);

    fun boot_progress_callback(duration, progress) {
      if (progress > progress_val) {
        progress_val = progress;
      }
      w = Math.Int(bar_fg.image.GetWidth() * progress_val);
      if (w < 8) w = 8;
      scaled = bar_fg.image.Crop(0, 0, w, bar_fg.image.GetHeight());
      bar_fg.sprite.SetImage(scaled);
    }
    Plymouth.SetBootProgressFunction(boot_progress_callback);

    // Password prompt support (e.g. LUKS)
    prompt_sprite = Sprite();
    fun display_password_callback(prompt, bullets) {
      bullet_str = "";
      for (i = 0; i < bullets; i++) {
        bullet_str += "*";
      }
      prompt_image = Image.Text(prompt + " " + bullet_str, 1.0, 0.82, 0.0, 1.0, "DejaVu Sans Mono 14");
      prompt_sprite.SetImage(prompt_image);
      prompt_sprite.SetPosition(Window.GetWidth() / 2 - prompt_image.GetWidth() / 2, bar_bg.y + 32, 20);
      prompt_sprite.SetOpacity(1);
    }
    Plymouth.SetDisplayPasswordFunction(display_password_callback);

    fun display_normal_callback() {
      prompt_sprite.SetOpacity(0);
    }
    Plymouth.SetDisplayNormalFunction(display_normal_callback);
  '';
in
stdenvNoCC.mkDerivation {
  pname = "plymouth-asus-teuf";
  version = "1.0.0";

  dontUnpack = true;

  nativeBuildInputs = [ librsvg ];

  installPhase = ''
    runHook preInstall

    themeDir="$out/share/plymouth/themes/asus-teuf"
    mkdir -p "$themeDir"

    rsvg-convert -w 640 -h 340 "${logoSvg}" -o "$themeDir/logo.png"
    rsvg-convert -w 360 -h 10 "${barBgSvg}" -o "$themeDir/progress-bg.png"
    rsvg-convert -w 360 -h 10 "${barFgSvg}" -o "$themeDir/progress-fg.png"

    cat > "$themeDir/asus-teuf.plymouth" <<'EOF'
    ${plymouthConfig}
    EOF
    substituteInPlace "$themeDir/asus-teuf.plymouth" --replace-fail "@out@" "$out"

    cat > "$themeDir/asus-teuf.script" <<'EOF'
    ${plymouthScript}
    EOF

    runHook postInstall
  '';

  meta = {
    description = "Custom ASUS TEUF Gaming Plymouth boot theme";
    platforms = lib.platforms.linux;
  };
}
