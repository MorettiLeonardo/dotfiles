// Pixel night: dark sky, dim white stars, a shooting star every second.
// Same scene as the T3 Code "LazyVim" theme. Only pixels close to the theme background are painted,
// so text and selections stay untouched.
const vec3 BG = vec3(0.133, 0.141, 0.212);   // #222436, background of "T3 LazyVim"
const float PX = 3.0;                         // knob: screen pixels per art pixel
const float STAR_BRIGHT = 0.4, STAR_DIM = 0.18; // knob: star opacity
const float METEOR_PERIOD = 1.0;              // knob: seconds between shooting stars (keep >= 0.7, the streak duration)

float hash(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }

// a fading diagonal streak, head moving down-right; start/travel in art pixels, y up
float meteor(vec2 p, vec2 start, vec2 travel, float t0, float dur, float t) {
    float k = (t - t0) / dur;
    if (k < 0.0 || k > 1.0) return 0.0;
    vec2 dir = normalize(travel);
    vec2 d = (start + travel * k) - p;
    float along = dot(d, dir);
    float perp = abs(d.x * dir.y - d.y * dir.x);
    return (along >= 0.0 && along < 20.0 && perp < 0.8) ? 1.0 - along / 20.0 : 0.0;
}

vec3 scene(vec2 p, vec2 res, float y01) {
    // sky: deep navy at the top, the theme background near the bottom
    vec3 col = mix(BG, vec3(0.02, 0.025, 0.10), smoothstep(0.2, 1.0, y01));

    // stars: sparse, static, dim
    float s = hash(p);
    if (s > 0.9965) col = mix(col, vec3(1.0), s > 0.9985 ? STAR_BRIGHT : STAR_DIM);

    // shooting stars: one per period, each at a random spot near the top
    float slot = floor(iTime / METEOR_PERIOD);
    vec2 start = res * vec2(mix(0.05, 0.75, hash(vec2(slot, 1.0))), mix(0.75, 0.99, hash(vec2(slot, 2.0))));
    float m = meteor(p, start, vec2(140.0, -70.0), 0.0, 0.7, mod(iTime, METEOR_PERIOD));
    return mix(col, vec3(1.0), clamp(m, 0.0, 1.0));
}

vec3 toLinear(vec3 c) { return pow(c, vec3(2.2)); }

// distance to a reference color, trying both straight and premultiplied alpha
float colorDist(vec4 t, vec3 ref) {
    vec3 u = t.a > 0.0 ? t.rgb / t.a : t.rgb;
    return min(distance(t.rgb, ref), distance(u, ref));
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);
    vec2 res = floor(iResolution.xy / PX);
    vec3 bg = scene(floor(fragCoord / PX), res, uv.y);

    // with alpha-blending = linear(-corrected), iChannel0 holds linear colors: match and paint in that space
    float dS = colorDist(term, BG), dL = colorDist(term, toLinear(BG));
    bool lin = dL < dS;
    // ponytail: background detected by color distance; a theme swap needs BG updated
    float isBg = lin ? 1.0 - smoothstep(0.015, 0.05, dL) : 1.0 - smoothstep(0.04, 0.14, dS);
    fragColor = vec4(mix(term.rgb, (lin ? toLinear(bg) : bg) * term.a, isBg), term.a);
}
