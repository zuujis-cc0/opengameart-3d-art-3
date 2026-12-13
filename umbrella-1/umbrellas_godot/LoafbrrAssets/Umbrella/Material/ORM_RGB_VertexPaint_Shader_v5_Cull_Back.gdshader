// NOTE: Shader automatically converted from Godot Engine 4.4.stable's StandardMaterial3D.
shader_type spatial;
render_mode blend_mix, depth_draw_always, cull_back, diffuse_burley, specular_schlick_ggx;

//uniform sampler2D texture_RGBNoise : source_color, filter_linear_mipmap, repeat_enable;
//uniform float NoiseStr : hint_range(-3.0, 3.0, 0.01);


//TextureA->BlackPaint->BaseTextures
uniform vec4 albedoA : source_color = vec4(1.0,1.0,1.0,1.0);

uniform sampler2D texture_albedoA : source_color, filter_linear_mipmap, repeat_enable;

uniform sampler2D texture_ormA : source_color, filter_linear_mipmap, repeat_enable;

//uniform float ao_light_affectA : hint_range(0.0, 1.0, 0.01);

uniform float roughnessA : hint_range(0.0,2.0) = 1.0;
uniform float specularA : hint_range(0.0, 1.0, 0.01)=0.5;
uniform float metallicA : hint_range(0.0, 1.0, 0.01) = 0.0;

uniform sampler2D texture_normalA : hint_roughness_normal, filter_linear_mipmap, repeat_enable;
uniform float normal_scaleA : hint_range(-16.0, 16.0) = 1.0;


uniform sampler2D texture_alphaA : hint_roughness_g, filter_linear_mipmap, repeat_enable;
uniform float alpha_scissor_thresholdA : hint_range(0.0, 1.0, 0.001) = 0.9;


uniform sampler2D texture_emissionA : source_color, hint_default_black, filter_linear_mipmap, repeat_enable;
uniform vec4 emissionA : source_color;
uniform float emission_energyA : hint_range(0.0, 100.0, 0.01);


uniform vec3 uv1_scale = vec3(1.0,1.0,1.0);
uniform vec3 uv1_offset;
//uniform vec3 uv2_scale;
//uniform vec3 uv2_offset;

void vertex() {
	UV = UV * uv1_scale.xy + uv1_offset.xy;
}

void fragment() {
	vec2 base_uv = UV;
	
	vec4 vert_col = COLOR;
	
	vec4 albedo_texA = texture(texture_albedoA, base_uv);
	
	//ALBEDO = albedoA.rgb * albedo_mix.rgb;
	ALBEDO = albedo_texA.rgb * vert_col.rgb;
	
	
	float alpha_texA = dot(texture(texture_alphaA, base_uv),vec4(1.0, 0.0, 0.0, 0.0));
		
	ALPHA = alpha_texA;
	
	
	ALPHA_SCISSOR_THRESHOLD = alpha_scissor_thresholdA;

	vec4 orm_texA = texture(texture_ormA, base_uv);
	//vec4 orm_texB = texture(texture_ormB, base_uv);
	//vec4 orm_texC = texture(texture_ormC, base_uv);
	
	
	
	
	METALLIC = orm_texA.b;
	
	SPECULAR = specularA;
	
	
	
	ROUGHNESS = orm_texA.g;
	
	// Ambient Occlusion: Enabled
	
	AO = orm_texA.r;
	AO_LIGHT_AFFECT = float(1.0);

	// Normal Map: Enabled
	vec4 normal_texA = texture(texture_normalA, base_uv);
	//vec4 normal_texB = texture(texture_normalB, base_uv);
	//vec4 normal_texC = texture(texture_normalC, base_uv);
	
	
	
	NORMAL_MAP = normal_texA.rgb;
	NORMAL_MAP_DEPTH = normal_scaleA;

	vec4 emission_texA = texture(texture_emissionA, base_uv);
	
	// Emission Operator: Add
	EMISSION = (emissionA.rgb * emission_texA.rgb) * emission_energyA;
	
	
}
