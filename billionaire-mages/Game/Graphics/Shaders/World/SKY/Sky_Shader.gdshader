shader_type sky;

//DAY/NIGHT CYCLE

uniform float Time_of_Day;

//COLOR PICKERS

//nascent
uniform vec3 Dawn_Nascent :
	source_color;
uniform vec3 Day_Nascent :
	source_color;
uniform vec3 Sunset_Nascent :
	source_color;
uniform vec3 Night_Nascent :
	source_color;

//base
uniform vec3 Dawn_Base :
	source_color;
uniform vec3 Day_Base :
	source_color;
uniform vec3 Sunset_Base :
	source_color;
uniform vec3 Night_Base :
	source_color;

//apex
uniform vec3 Dawn_Apex :
	source_color;
uniform vec3 Day_Apex :
	source_color;
uniform vec3 Sunset_Apex :
	source_color;
uniform vec3 Night_Apex :
	source_color;

//zenith
uniform vec3 Dawn_Zenith :
	source_color;
uniform vec3 Day_Zenith :
	source_color;
uniform vec3 Sunset_Zenith :
	source_color;
uniform vec3 Night_Zenith :
	source_color;

//sun

uniform vec3 Sun_Color :
	source_color;

//moon

uniform vec3 Moon_Color :
	source_color;

//stars
uniform vec3 Star_Color :
	source_color;
//shooting stars

//clouds

uniform vec3 Dawn_C_Depth :
	source_color;
uniform vec3 Day_C_Depth :
	source_color;
uniform vec3 Sunset_C_Depth :
	source_color;
uniform vec3 Night_C_Depth :
	source_color;

uniform vec3 Dawn_C_Volume :
	source_color;
uniform vec3 Day_C_Volume :
	source_color;
uniform vec3 Sunset_C_Volume :
	source_color;
uniform vec3 Night_C_Volume :
	source_color;

uniform vec3 Dawn_C_Prime :
	source_color;
uniform vec3 Day_C_Prime :
	source_color;
uniform vec3 Sunset_C_Prime :
	source_color;
uniform vec3 Night_C_Prime :
	source_color;


//COLOR CYCLE

vec3 Palette_Blend(
		vec3 Dawn, 
		vec3 Day, 
		vec3 Sunset, 
		vec3 Night, 
		float time
	)
	{
		float t = time;

		if(t < 0.25)
		{
			float k = t / 0.25;
			return mix(Night, Dawn, k);
		}
		else if(t < 0.5)
		{
			float k = (t - 0.25) / 0.25;
			return mix(Dawn, Day, k);
		}
		else if(t < 0.75)
		{
			float k = (t - 0.5) / 0.25;
			return mix(Day, Sunset, k);
		}
		else
		{
			float k = (t - 0.75) / 0.25;
			return mix(Sunset, Night, k);
		}
	}

//IMAGE SAMPLING

uniform sampler2D sun_tex;
uniform sampler2D moon_tex;
uniform sampler2D star_tex;
uniform sampler2D clouddepth_tex;
uniform sampler2D cloudvolume_tex;
uniform sampler2D cloudprime_tex;
uniform sampler2D distortion_tex;


//IMAGE SETTINGS

//astro
uniform vec3 sun_position = vec3 (0.0, 1.0, 0.0);
uniform vec3 moon_position = vec3 (0.0, 1.0, 0.0);
uniform float sun_size = 0.1;
uniform float moon_size = 0.1;


//clouds
uniform vec2 d_scale = vec2(2.0, 1.0);
uniform vec2 v_scale = vec2(2.0, 0.0);
uniform vec2 p_scale = vec2(2.0, 0.0);

//astro

uniform float Zenith_Strength = 1.0;
uniform vec2 s_scale = vec2(2.0, 1.0);

//clouds
uniform float d_vert_offset = 0.1;
uniform float v_vert_offset = 0.1;
uniform float p_vert_offset = 0.1;

//IMAGE ANIMATION

uniform float d_speed = 0.03;
uniform float v_speed = 0.05;
uniform float p_speed = 0.01;

uniform float d_distortion = 0.01;
uniform float v_distortion = 0.01;
uniform float p_distortion = 0.01;

//SKY GRADIENT SETTINGS

uniform float base_height = 0.35;
uniform float apex_height = 0.75;


void sky() 
{
	//TEXTURE SETTINGS
	
	//astro
	
	vec3 Astro_Pos = normalize(EYEDIR);
	
	float angle = Time_of_Day * 6.283185; // 2π

	vec3 Sun_Cycle = normalize(vec3(cos(angle), sin(angle), 0.0));
	vec3 Moon_Cycle = -Sun_Cycle;
	
	vec3 Sun_Vert = Sun_Cycle;
	vec3 Sun_Hor = normalize(cross(vec3(0.0, 1.0, 0.0), Sun_Vert));
	float Sun_Facing = dot(Astro_Pos, Sun_Vert);
	
	vec3 Moon_Vert = Moon_Cycle;
	vec3 Moon_Hor = normalize(cross(vec3(0.0, 1.0, 0.0), Moon_Vert));
	float Moon_Facing = dot(Astro_Pos, Moon_Vert);
	
	vec3 Sun_Mov = normalize(cross(Sun_Vert, Sun_Hor));
	vec3 Moon_Mov = normalize(cross(Moon_Vert, Moon_Hor));
	vec2 StarScale = SKY_COORDS;
	StarScale *= s_scale;
	vec2 Star_Map;
	Star_Map.x = atan(Astro_Pos.x, Astro_Pos.z) / (1.0 * PI) + 0.5;
	Star_Map.y = asin(Astro_Pos.y) / PI + 0.5;
	
	//clouds
	
	vec2 DepthScale = SKY_COORDS;
	DepthScale *= d_scale;
	vec2 VolumeScale = SKY_COORDS;
	VolumeScale *= v_scale;
	vec2 PrimeScale = SKY_COORDS;
	PrimeScale *= p_scale;
	
	
	vec2 DepthOffset = SKY_COORDS;
	DepthOffset.y += d_vert_offset;
	vec2 VolumeOffset = SKY_COORDS;
	VolumeOffset.y += v_vert_offset;
	vec2 PrimeOffset = SKY_COORDS;
	PrimeOffset.y += p_vert_offset;
	
	//TEXTURE ANIMATION
	
	vec2 D_Movement = SKY_COORDS;
	D_Movement.x += TIME * d_speed;
	vec2 V_Movement = SKY_COORDS;
	V_Movement.x += TIME * v_speed;
	vec2 P_Movement = SKY_COORDS;
	P_Movement.x += TIME * p_speed;
	
	//TEXTURE WARPING
	
	vec2 D_Warp = texture(distortion_tex, SKY_COORDS + TIME * 0.05).rg;
	D_Warp = (D_Warp * 2.0 - 1.0) * d_distortion;
	vec2 V_Warp = texture(distortion_tex, SKY_COORDS + TIME * 0.01).rg;
	V_Warp = (D_Warp * 2.0 - 1.0) * v_distortion;
	vec2 P_Warp = texture(distortion_tex, SKY_COORDS + TIME * 0.05).rg;
	P_Warp = (D_Warp * 2.0 - 1.0) * p_distortion;
	
	
	
	//TEXTURE BEHAVIOUR
	
	//astro
	
	vec2 Sun_UV = vec2(dot(EYEDIR, Sun_Hor), dot(EYEDIR, Sun_Mov));
	vec2 Moon_UV = vec2(dot(EYEDIR, Moon_Hor), dot(EYEDIR, Moon_Mov));
	
	float Sun_Limit = length(Sun_UV);
	float Sun_Mask = smoothstep(sun_size, 0.0, Sun_Limit);
	float Hemisphere_Mask_Day = smoothstep(-0.1, 0.1, Sun_Facing);
	Sun_UV = Sun_UV / sun_size * 0.5 + 0.5;
	Sun_UV = clamp(Sun_UV, vec2(0.0), vec2(1.0));
	
	float Moon_Limit = length(Moon_UV);
	float Moon_Mask = smoothstep(moon_size, 0.0, Moon_Limit);
	float Hemisphere_Mask_Night = smoothstep(-0.1, 0.1, Moon_Facing);
	
	
	
	
	Moon_UV = Moon_UV / moon_size * 0.5 + 0.5;
	Moon_UV = clamp(Moon_UV, vec2(0.0), vec2(1.0));
	vec2 Star_UV = StarScale + Star_Map;
	
	//clouds
	
	vec2 Depth_UV = DepthScale + DepthOffset + D_Movement + D_Warp;
	vec2 Volume_UV = VolumeScale + VolumeOffset + V_Movement + V_Warp;
	vec2 Prime_UV = PrimeScale + PrimeOffset + P_Movement + P_Warp;
	
	Depth_UV.y = clamp(Depth_UV.y, 0.0, 1.0);
	Volume_UV.y = clamp(Volume_UV.y, 0.0, 1.0);
	Prime_UV.y = clamp(Prime_UV.y, 0.0, 1.0);
	
	
	//DAY TINTS
	
	//sky
	vec3 Nascent_Sky = Palette_Blend(
		Dawn_Nascent,
		Day_Nascent,
		Sunset_Nascent,
		Night_Nascent,
		Time_of_Day);
	
	vec3 Base_Sky = Palette_Blend(
		Dawn_Base,
		Day_Base,
		Sunset_Base,
		Night_Base,
		Time_of_Day
	);
	
	vec3 Apex_Sky = Palette_Blend(
		Dawn_Apex,
		Day_Apex,
		Sunset_Apex,
		Night_Apex,
		Time_of_Day
	);
	
	vec3 Zenith_Color = Palette_Blend(
		Dawn_Zenith,
		Day_Zenith,
		Sunset_Zenith,
		Night_Zenith,
		Time_of_Day
	);
	//clouds
	
	vec3 C_Depth_Color = Palette_Blend(
		Dawn_C_Depth,
		Day_C_Depth,
		Sunset_C_Depth,
		Night_C_Depth,
		Time_of_Day
	);
	vec3 C_Volume_Color = Palette_Blend(
		Dawn_C_Volume,
		Day_C_Volume,
		Sunset_C_Volume,
		Night_C_Volume,
		Time_of_Day
	);
	vec3 C_Prime_Color = Palette_Blend(
		Dawn_C_Prime,
		Day_C_Prime,
		Sunset_C_Prime,
		Night_C_Prime,
		Time_of_Day
	);
	
	
	//TEXTURE PRINTING
	
	//sky
	float Gradient = clamp(EYEDIR.y * 0.5 + 0.5, 0.0, 1.0);
	
	float L_Sky_Mask = smoothstep(0.0, base_height, Gradient);
	float H_Sky_Mask = smoothstep(base_height, apex_height, Gradient);
	
	float Zenith = smoothstep(apex_height, 1.0, Gradient);
	
	vec3 Lower_Sky = mix(Nascent_Sky, Base_Sky, smoothstep(0.0, L_Sky_Mask, Gradient));
	vec3 Higher_Sky = mix(Base_Sky, Apex_Sky, smoothstep(0.5, H_Sky_Mask, Gradient));
	
	vec3 Sky_Background = mix(Lower_Sky, Higher_Sky, smoothstep(0.5, 0.6, Gradient));
	
	
	
	//sun/moon/stars
	
	vec3 Sun = texture(sun_tex, Sun_UV).rgb * Hemisphere_Mask_Day;
	vec3 Moon = texture(moon_tex, Moon_UV).rgb * Hemisphere_Mask_Night;
	vec3 Stars = texture(star_tex, Star_UV).rgb;
	
	//clouds
	
	float Depth = texture(clouddepth_tex,   Depth_UV).r;
	float Volume = texture(cloudvolume_tex, Volume_UV).r;
	float CloudPrime = texture(cloudprime_tex, Prime_UV).r;
	

	//COLOR SETTINGS
	
	//astro
	
	float CloudMask =
    smoothstep(0.2, 0.8, Depth) +
    smoothstep(0.2, 0.8, Volume) +
    smoothstep(0.2, 0.8, CloudPrime);

	CloudMask = clamp(CloudMask, 0.0, 1.0);
	
	float Sun_Factor = smoothstep(0.20, 0.50, Time_of_Day)
                 * (1.0 - smoothstep(0.50, 0.80, Time_of_Day));
	vec3 Sky_Sun = Sun_Color * Sun;
	Sky_Sun *= Sun_Factor;
	
	float Moon_Factor = smoothstep(0.25, 0.5, Time_of_Day)
                  * (1.0 - smoothstep(0.5, 0.75, Time_of_Day));
	vec3 Sky_Moon = Moon_Color * Moon;
	Sky_Moon *= Moon_Factor;
	vec3 Zenith_Layer = Zenith_Color * Zenith * Zenith_Strength;
	
	float Star_Factor = (1.0 - smoothstep(0.15, 0.35, 1.0 - Time_of_Day))
                  + smoothstep(0.75, 0.95, Time_of_Day);
	Star_Factor = clamp(Star_Factor, 0.0, 1.0);
	vec3 Sky_Stars = Star_Color * Stars;
	Sky_Stars *= (1.0 - CloudMask);
	Sky_Stars *= Star_Factor;
	vec3 Astro = Sky_Sun + Sky_Moon + Sky_Stars;
	
	//clouds
	
	float depth_mask = smoothstep(0.2, 0.8, Depth);
	float volume_mask = smoothstep(0.2, 0.8, Volume);
	float prime_mask = smoothstep(0.2, 0.8, CloudPrime);
	
	
	vec3 SkyDepth = C_Depth_Color * Depth;
	vec3 SkyVolume = C_Volume_Color * Volume;
	vec3 SkyCloud =  C_Prime_Color * CloudPrime;
	
	vec3 Sky_Color = Sky_Background;
	
	Sky_Color = mix(Sky_Color, SkyDepth, depth_mask);
	Sky_Color = mix(Sky_Color, SkyVolume, Volume);
	Sky_Color = mix(Sky_Color, SkyCloud, prime_mask);
	
	vec3 Final_Sky = mix(Sky_Color, Zenith_Layer, Zenith);
	//vec3(EYEDIR.y);
	
	COLOR =  Final_Sky + Astro;
	
	// Called for every visible pixel in the sky background, as well as all pixels
	// in the radiance cubemap.
}
