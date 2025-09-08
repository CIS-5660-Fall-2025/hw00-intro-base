#version 300 es
precision highp float;

uniform vec4 u_Color;
uniform float u_Seed;

in vec4 fs_Nor;
in vec4 fs_LightVec;
in vec4 fs_Pos;

out vec4 out_Col;

const float NOISE_SCALE = 3.0;
const float PLANK_SCALE = 2.0;
const float RING_SCALE = 8.0;

const int P[512] = int[](
    151,160,137,91,90,15,131,13,201,95,96,53,194,233,7,225,140,36,103,30,69,142,
    8,99,37,240,21,10,23,190,6,148,247,120,234,75,0,26,197,62,94,252,219,203,117,
    35,11,32,57,177,33,88,237,149,56,87,174,20,125,136,171,168,68,175,74,165,71,
    134,139,48,27,166,77,146,158,231,83,111,229,122,60,211,133,230,220,105,92,41,
    55,46,245,40,244,102,143,54,65,25,63,161,1,216,80,73,209,76,132,187,208,89,
    18,169,200,196,135,130,116,188,159,86,164,100,109,198,173,186,3,64,52,217,226,
    250,124,123,5,202,38,147,118,126,255,82,85,212,207,206,59,227,47,16,58,17,182,
    189,28,42,223,183,170,213,119,248,152,2,44,154,163,70,221,153,101,155,167,43,
    172,9,129,22,39,253,19,98,108,110,79,113,224,232,178,185,112,104,218,246,97,
    228,251,34,242,193,238,210,144,12,191,179,162,241,81,51,145,235,249,14,239,
    107,49,192,214,31,181,199,106,157,184,84,204,176,115,121,50,45,127,4,150,254,
    138,236,205,93,222,114,67,29,24,72,243,141,128,195,78,66,215,61,156,180,
    151,160,137,91,90,15,131,13,201,95,96,53,194,233,7,225,140,36,103,30,69,142,
    8,99,37,240,21,10,23,190,6,148,247,120,234,75,0,26,197,62,94,252,219,203,117,
    35,11,32,57,177,33,88,237,149,56,87,174,20,125,136,171,168,68,175,74,165,71,
    134,139,48,27,166,77,146,158,231,83,111,229,122,60,211,133,230,220,105,92,41,
    55,46,245,40,244,102,143,54,65,25,63,161,1,216,80,73,209,76,132,187,208,89,
    18,169,200,196,135,130,116,188,159,86,164,100,109,198,173,186,3,64,52,217,226,
    250,124,123,5,202,38,147,118,126,255,82,85,212,207,206,59,227,47,16,58,17,182,
    189,28,42,223,183,170,213,119,248,152,2,44,154,163,70,221,153,101,155,167,43,
    172,9,129,22,39,253,19,98,108,110,79,113,224,232,178,185,112,104,218,246,97,
    228,251,34,242,193,238,210,144,12,191,179,162,241,81,51,145,235,249,14,239,
    107,49,192,214,31,181,199,106,157,184,84,204,176,115,121,50,45,127,4,150,254,
    138,236,205,93,222,114,67,29,24,72,243,141,128,195,78,66,215,61,156,180
);

vec3 grad3[16] = vec3[](
    vec3(1,1,0), vec3(-1,1,0), vec3(1,-1,0), vec3(-1,-1,0),
    vec3(1,0,1), vec3(-1,0,1), vec3(1,0,-1), vec3(-1,0,-1),
    vec3(0,1,1), vec3(0,-1,1), vec3(0,1,-1), vec3(0,-1,-1),
    vec3(1,1,0), vec3(-1,1,0), vec3(0,-1,1), vec3(0,-1,-1)
);

float fade(float t) {
    return t * t * t * (t * (t * 6.0 - 15.0) + 10.0);
}

float perlin(vec3 p) {
    vec3 Pi = floor(p);
    vec3 Pf = p - Pi;
    vec3 Pf_min1 = Pf - 1.0;

    int px = int(Pi.x);
    int py = int(Pi.y);
    int pz = int(Pi.z);

    int A  = P[px & 255] + py;
    int AA = P[A & 255] + pz;
    int AB = P[(A + 1) & 255] + pz;
    int B  = P[(px + 1) & 255] + py;
    int BA = P[B & 255] + pz;
    int BB = P[(B + 1) & 255] + pz;

    vec3 g1 = grad3[AA & 15];
    vec3 g2 = grad3[BA & 15];
    vec3 g3 = grad3[AB & 15];
    vec3 g4 = grad3[BB & 15];
    vec3 g5 = grad3[(AA + 1) & 15];
    vec3 g6 = grad3[(BA + 1) & 15];
    vec3 g7 = grad3[(AB + 1) & 15];
    vec3 g8 = grad3[(BB + 1) & 15];

    float v1 = dot(g1, Pf);
    float v2 = dot(g2, vec3(Pf_min1.x, Pf.y, Pf.z));
    float v3 = dot(g3, vec3(Pf.x, Pf_min1.y, Pf.z));
    float v4 = dot(g4, vec3(Pf_min1.x, Pf_min1.y, Pf.z));
    float v5 = dot(g5, vec3(Pf.x, Pf.y, Pf_min1.z));
    float v6 = dot(g6, vec3(Pf_min1.x, Pf.y, Pf_min1.z));
    float v7 = dot(g7, vec3(Pf.x, Pf_min1.y, Pf_min1.z));
    float v8 = dot(g8, Pf_min1);

    vec3 u = vec3(fade(Pf.x), fade(Pf.y), fade(Pf.z));

    return mix(
        mix(mix(v1, v2, u.x), mix(v3, v4, u.x), u.y),
        mix(mix(v5, v6, u.x), mix(v7, v8, u.x), u.y),
        u.z
    ) * 0.5 + 0.5;
}

float fbm(vec3 x) {
    float v = 0.0;
    float a = 0.5;
    for (int i = 0; i < 4; ++i) {
        v += a * perlin(x);
        x = x * 2.0 + 100.0;
        a *= 0.5;
    }
    return v;
}

float growthRings(vec2 pos, vec2 plankIndex) {
    vec2 offset = vec2(
        perlin(vec3(plankIndex.x * 8.0, plankIndex.y * 3.5, 0.0)),
        perlin(vec3(plankIndex.y * 5.7, plankIndex.x * 9.0, 1.0))
    ) * 2.0 - 1.0;
    
    vec2 shiftedPos = pos - offset;
    float dist = length(shiftedPos) * RING_SCALE;
    float rings = abs(fract(dist) - 0.5) * 2.0;
    rings = pow(rings, 0.3);
    
    float noise = fbm(vec3(shiftedPos * 2.0 + plankIndex * 4.5, plankIndex.x + plankIndex.y));
    return mix(rings, noise, 0.2);
}

void main() {
    vec3 pos = fs_Pos.xyz;
    vec3 localPos = pos;
    
    vec3 absNormal = abs(fs_Nor.xyz);
    if(absNormal.x > 0.9) {
        localPos = vec3(localPos.z, localPos.y, localPos.x);
    } else if(absNormal.y > 0.9) {
        localPos = vec3(localPos.x, localPos.z, localPos.y);
    }

    float plankX = floor(localPos.x * PLANK_SCALE);
    float plankZ = floor(localPos.z * PLANK_SCALE);
    
    vec2 plankLocalPos = vec2(
        fract(localPos.x * PLANK_SCALE) * 2.0 - 1.0,
        fract(localPos.z * PLANK_SCALE) * 2.0 - 1.0
    );
    
    vec2 plankIndex = vec2(plankX + u_Seed * 13.8, plankZ + u_Seed * 7.3);
    float ringPattern = growthRings(plankLocalPos, plankIndex);
    float grainDetail = fbm(vec3(localPos * NOISE_SCALE)) * 0.2;
    
    float plankLines = max(
        1.0 - smoothstep(0.0, 0.02, abs(fract(localPos.x * PLANK_SCALE) - 0.5)),
        1.0 - smoothstep(0.0, 0.02, abs(fract(localPos.z * PLANK_SCALE) - 0.5))
    );
    
    vec3 woodColor = mix(u_Color.rgb * 0.4, u_Color.rgb, ringPattern * 0.7 + grainDetail);
    woodColor *= mix(1.0, 0.3, plankLines);
    
    vec3 normal = normalize(fs_Nor.xyz);
    float diffuse = max(dot(normal, normalize(fs_LightVec.xyz)), 0.0) +
                    max(dot(normal, normalize(vec3(-5, 3, -5) - fs_Pos.xyz)), 0.0);
    
    out_Col = vec4(woodColor * (0.4 + 0.3 * diffuse), u_Color.a);
}