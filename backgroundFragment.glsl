#version 330 core

in vec2 uv;


out vec4 FragColor;


void main()
{
    float gray = .4;
    if(uv.y > 0)
        gray = .2;
   FragColor = vec4(gray, gray, gray, 1.0);
}