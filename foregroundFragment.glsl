#version 330 core

in vec2 uv;

uniform sampler2D texture0;


out vec4 FragColor;

float hash1D(float f){
    return fract(sin(f*10.8098089) * 10000.980808);
}

float hash2D(vec2 xy){
    return fract(sin(dot(xy, vec2(10.8098089, 78.9028340982))) * 10000.980808);
}



void main()
{
    if(uv.y > 0) discard;
    if(uv.y > -.5){
        if(uv.x > -1/4.f && uv.x < 1/4.f){
            float u = (uv.x+1/4.f)*2.f;
            float v = uv.y*-2.f;
            vec4 handColor = texture(texture0, vec2(u,v));
            FragColor = handColor;
            if(FragColor.w <= 0.1) discard;
        }
        else discard;
    }
    else{
        vec2 i = floor(uv*10);
        vec2 f = fract(uv*10);
        f = f*f*(3.f-2.f*f);

        float ul = hash2D(i);
        float ur = hash2D(i + vec2(1,0));
        float ll = hash2D(i + vec2(0, 1));
        float lr = hash2D(i + vec2(1, 1));

        float top = mix(ul, ur, f.x);
        float bottom = mix(ll, lr, f.x);
        float gray = mix(top, bottom, f.y);
        gray = (gray + 1.f)/2.f;


        //float gray = mix(hash(i), hash(i+1), f);
        FragColor = vec4(gray, gray, gray, 1.0);
    }
}