//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float expand;

void main()
{
    gl_FragColor = texture2D( gm_BaseTexture, v_vTexcoord );
}
