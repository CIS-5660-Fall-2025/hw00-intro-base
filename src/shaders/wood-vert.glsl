#version 300 es

uniform mat4 u_Model;
uniform mat4 u_ModelInvTr;
uniform mat4 u_ViewProj;

in vec4 vs_Pos;
in vec4 vs_Nor;
in vec4 vs_Col;

out vec4 fs_Pos;
out vec4 fs_Nor;
out vec4 fs_LightVec;

void main() {
    fs_Pos = u_Model * vs_Pos;
    fs_Nor = u_ModelInvTr * vs_Nor;
    
    vec4 lightPos1 = vec4(5, 5, 5, 1);
    vec4 lightPos2 = vec4(-5, 3, -5, 1);
    fs_LightVec = lightPos1 - fs_Pos;

    gl_Position = u_ViewProj * u_Model * vs_Pos;
}