#version 330

#extension GL_ARB_separate_shader_objects : require
#include <minecraft:globals.glsl>

uniform sampler2D InSampler;
uniform sampler2D DepthSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    float d = 0.05;
    vec3 col1 = texture(InSampler, texCoord + vec2(-d, -d)).rgb;
    vec3 col2 = texture(InSampler, texCoord + vec2(d, -d)).rgb;
    vec3 col3 = texture(InSampler, texCoord + vec2(-d, d)).rgb;
    vec3 col4 = texture(InSampler, texCoord + vec2(d, d)).rgb;
    float d1 = texture(DepthSampler, texCoord + vec2(-d, -d)).r;
    float d2 = texture(DepthSampler, texCoord + vec2(d, -d)).r;
    float d3 = texture(DepthSampler, texCoord + vec2(-d, d)).r;
    float d4 = texture(DepthSampler, texCoord + vec2(d, d)).r;
    vec3 col = col1;
    float depth = 999999;
    if (d1 < depth) {
        col = col1;
        depth = d1;
    }
    if (d2 < depth) {
        col = col2;
        depth = d2;
    }
    if (d3 < depth) {
        col = col3;
        depth = d3;
    }
    if (d4 < depth) {
        col = col4;
        depth = d4;
    }
    fragColor = vec4(col, 1.0);

}
