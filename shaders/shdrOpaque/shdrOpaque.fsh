//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    vec4 col = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	float alp;
	if (col.a > 0.0){
		alp = 1.0;
	}else{
		alp = 0.0;
	}
	gl_FragColor = vec4(col.r,col.g,col.b,alp);
}
