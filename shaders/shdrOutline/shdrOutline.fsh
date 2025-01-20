//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec3 outlineColor;
uniform float outlineSize;
uniform vec2 textureSize;

float getAlphaWithAngle(float angle)
{
	float rad = angle * 0.01745329252;
	vec2 unit = 1.0 / textureSize.xy;
	vec2 offset = vec2(outlineSize * cos(rad) * unit.x, outlineSize * sin(rad) * unit.y);
	return (v_vColour * texture2D( gm_BaseTexture,  v_vTexcoord + offset)).a;
}

void main()
{    
	/*
    //获取当前贴图的颜色
	float offset = outlineSize / textureSize;//.007;
    vec4 _texCol = v_vColour * texture2D( gm_BaseTexture,  v_vTexcoord);
    //获取附近贴图的颜色，偏移值为0.005,适当调节偏移值，获取合适的影响范围
    vec4 _texCol1 = texture2D( gm_BaseTexture,  vec2(v_vTexcoord.x+offset, v_vTexcoord.y));
    vec4 _texCol2 = texture2D( gm_BaseTexture,  vec2(v_vTexcoord.x-offset, v_vTexcoord.y));
    vec4 _texCol3 = texture2D( gm_BaseTexture,  vec2(v_vTexcoord.x, v_vTexcoord.y+offset));
    vec4 _texCol4 = texture2D( gm_BaseTexture,  vec2(v_vTexcoord.x, v_vTexcoord.y-offset));
    //当前色的Alpha通道大于0 并且附近有小于0.01的Alpha的像素，我们认为他为边缘。
    if (_texCol.a > 0.0 && (_texCol1.a < .01 ||  _texCol2.a < .01 || _texCol3.a < .01 || _texCol4.a < .01))
        {
            //最终值
           _texCol.rgba = vec4(outlineColor,_texCol.a);
        }
    gl_FragColor = _texCol; //* v_vColour;
	*/
	
	vec4 _texCol = v_vColour * texture2D( gm_BaseTexture,  v_vTexcoord);
	if (_texCol.a > 0.5)
	{
		gl_FragColor = _texCol;
		return;
	}

	float maxAlpha = 0.0;
	for (float i = 0.0; i < 12.0; i ++)
	{
		maxAlpha = max(maxAlpha, getAlphaWithAngle(i * 30.0));
	}
	if (maxAlpha> 0.0)
	{
		_texCol.rgb = outlineColor;
		_texCol.a = maxAlpha;
	}
	gl_FragColor = _texCol;
}
