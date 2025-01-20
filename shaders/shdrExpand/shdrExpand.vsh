//
// Simple passthrough vertex shader
//
attribute vec3 in_Position;                  // (x,y,z)
//attribute vec3 in_Normal;                  // (x,y,z)     unused in this shader.
attribute vec4 in_Colour;                    // (r,g,b,a)
attribute vec2 in_TextureCoord;              // (u,v)

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec2 sprite_Size;
uniform vec2 sprite_Center;
uniform float expand;

void main()
{
    vec4 pos = vec4( in_Position.x, in_Position.y, in_Position.z, 1.0);
	vec2 o = sprite_Center - sprite_Size * 0.5;
	vec2 uv = (pos.xy - o) / sprite_Size;
	
	float k = 1.0;
	float h = 0.5;
	float c; 
	if (h == 0.0)
	{
		c = 0.0;
	}
	else
	{
		c = -k / pow(h, 2.0);
	}
	vec2 result = vec2(0.1 * (c * pow(uv.y - h, 2.0) + k), 0.1 * (c * pow(uv.x - h, 2.0) + k));
	result += vec2((- 2.0 * uv.x) * result.x, (- 2.0 * uv.y) * result.y);
	
	uv.xy += expand * result;
	
	pos.xy = uv * sprite_Size + o;
	vec4 object_space_pos = pos;
	
	
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * object_space_pos;
	
    v_vColour = in_Colour;
    v_vTexcoord = in_TextureCoord;
}
