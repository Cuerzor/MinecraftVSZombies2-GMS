//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec2 texcoord_Offset;
uniform vec2 warp_Offset;

const float pai = 3.14159;

float EdgeAlpha(float f)
{
	float k = 5.0;
	float h = 0.5;
	float c = -k / pow(h, 2.0);
	return clamp( c * pow(f - h, 2.0) + k, 0.0, 1.0);
}

void main()
{
	
	vec2 coord = v_vTexcoord + texcoord_Offset;
	vec2 coord2 = vec2(v_vTexcoord.x / 1.5 - texcoord_Offset.x, v_vTexcoord.y - texcoord_Offset.y);
	
	float warp_size = 1.0 / 32.0;
	vec2 warp = vec2(sin(coord.y * 12.0 * pai) * sin(warp_Offset.x) * warp_size, 
					sin(coord.x * 12.0 * pai) * sin(warp_Offset.y) * warp_size);
	coord += warp;
	
    vec4 col = texture2D( gm_BaseTexture, coord );
	vec4 col2 = texture2D( gm_BaseTexture, coord2 );
	
	vec2 tex = vec2(mod(v_vTexcoord.x, 1.0), mod(v_vTexcoord.y, 1.0));
	float edge = 0.5 * EdgeAlpha(tex.x) * EdgeAlpha(tex.y);
	col.a *= edge;
	col2.a *= edge;
	
	col.a = clamp(abs(col.a - col2.a), 0.0, 1.0);
	gl_FragColor = v_vColour * col;
}
