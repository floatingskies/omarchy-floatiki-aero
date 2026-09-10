#version 300 es
// Windows 7 / Frutiger Aero glossy screen shader.
// Adds a glossy glass sheen across the top of the screen, a subtle
// saturation boost, an Aero-glass blue tint toward the screen edges,
// and a soft center vignette.
//
// Apply with:  decoration:screen_shader = "~/.config/hypr/glossy.frag"
precision mediump float;
in vec2 v_texcoord;
layout(location = 0) out vec4 fragColor;
uniform sampler2D tex;

void main() {
  vec4 pix = texture(tex, v_texcoord);

  // --- 1. Frutiger Aero saturation boost --------------------------------
  float luma = dot(pix.rgb, vec3(0.2126, 0.7152, 0.0722));
  vec3 col = mix(vec3(luma), pix.rgb, 1.10);

  // --- 2. Glossy sheen -----------------------------------------------------
  // The big deliberately-bright band near the top of the screen, like light
  // hitting a reflective glass surface. Falls off vertically and softens
  // to nothing at the very bottom.
  float topSheen = 0.14 * exp(-v_texcoord.y * 4.5);

  // A narrower, brighter "glare" hotspot just under the top edge.
  float glare = 0.10 * exp(-v_texcoord.y * 14.0)
    * smoothstep(0.05, 0.35, 1.0 - abs(v_texcoord.x - 0.5));

  // --- 3. Aero glass blue tint toward the edges -----------------------------
  // The screen behaves like a pane of bluish glass: darker, desaturated and
  // slightly blue near the borders, clearer toward the center.
  vec2 edge = min(v_texcoord, 1.0 - v_texcoord);
  float glassFrame = 1.0 - smoothstep(0.0, 0.22, min(edge.x, edge.y));
  col = mix(col, col * vec3(0.55, 0.78, 1.00), glassFrame * 0.22);

  // --- 4. Soft focus vignette ----------------------------------------------
  // Slight darkening toward the edges focuses attention on content, the
  // way Aero glass panels had a lighter center than their borders.
  float vig = 1.0 - 0.16 * pow(distance(v_texcoord, vec2(0.5, 0.44)), 1.55);
  col *= clamp(vig, 0.0, 1.0);

  // --- 5. Compose ------------------------------------------------------------
  col += vec3(topSheen + glare);
  fragColor = vec4(col, pix.a);
}