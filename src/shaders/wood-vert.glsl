#version 300 es

uniform mat4 u_Model;
uniform mat4 u_ModelInvTr;
uniform mat4 u_ViewProj;
uniform float u_Time;

in vec4 vs_Pos;
in vec4 vs_Nor;
in vec4 vs_Col;

out vec4 fs_Pos;
out vec4 fs_Nor;
out vec4 fs_LightVec;

void main() {
    vec4 pos = vs_Pos;
    float plankIndex = floor((pos.x + 1.0) * 4.0);
    
    float t = u_Time * 0.8;
    float phase = plankIndex * 0.785;  // 2π/8
    float yOffset = sin(t + phase) * 0.15;

    vec4 origPos = u_Model * pos;
    
    pos.y += yOffset;
    
    fs_Pos = origPos;
    fs_Nor = u_ModelInvTr * vs_Nor;
    vec4 lightPos = vec4(5, 5, 5, 1);
    fs_LightVec = lightPos - origPos;

    gl_Position = u_ViewProj * u_Model * pos;
}