shader_type canvas_item;


uniform float dissolve_amount : hint_range(0.0, 1.0) = 0.0;
uniform sampler2D dissolve;
uniform vec3 dissolve_color: source_color;
uniform vec3 dissolve_color2: source_color;
uniform float edge_width = 0.1;

void fragment() {
	if(dissolve_amount > 0.0) {} 
	vec4 tex_color = texture(TEXTURE, UV);
	COLOR = tex_color;
	float noise = texture(dissolve, UV).r;
	if (noise < dissolve_amount) discard;
	
	float edge = 1.0 - smoothstep(dissolve_amount, dissolve_amount+edge_width, noise);
	float edge2 = 1.0 - smoothstep(dissolve_amount, dissolve_amount+0.05, noise);
	
	if  (dissolve_amount < 1.0) {
		COLOR.rgb = mix(COLOR.rgb, dissolve_color, edge) +
		mix(vec3(0), dissolve_color2, edge2);
	}
	
}