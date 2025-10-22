// UNITY_SHADER_NO_UPGRADE
#ifndef PIECE_SLICING_INCLUDED
#define PIECE_SLICING_INCLUDED

#define DEG2RAD 3.14159265359/180.0
#define NOISE_MAX_DISTANCE 0.15
#define BLOOD_RANGE_LENGTH 0.015
#define RED float3(1, 0, 0)
#define BLOOD_FADE_LENGTH 0.1
#define FADE_MAX_INTENSITY 0.5

void ApplyPieceSlicing_float(
    float3 InColor, float InAlpha, float2 InUV, float InNoise,
    out float3 OutColor, out float OutAlpha
) {

    // "Reads" inputs
	float2 uv = InUV - 0.5;
	float3 color = InColor;
	float alpha = InAlpha;

    // Vectors calculations
    float angleRad = _CutAngle * DEG2RAD;
    float2 cutDirection = float2(cos(angleRad), sin(angleRad));
    float2 cutNormal = float2(-cutDirection.y, cutDirection.x);

    // Applies noise
    float2 cutPosition = _CutPosition;
    cutPosition += cutNormal * InNoise * NOISE_MAX_DISTANCE;

    // Visibility calculation
    float2 toPoint = uv - cutPosition;
    float distanceFromCutLine = dot(toPoint, cutNormal);
    bool isVisible = step(0, distanceFromCutLine);

    // Blood range calculation
    bool isOutsideBloodRange = step(BLOOD_RANGE_LENGTH, abs(distanceFromCutLine));
    bool isBloodRange = 1 - isOutsideBloodRange;

    // Applies border color and alpha
    color = lerp(color, RED, isBloodRange);
    alpha *= max(isVisible, isBloodRange);

    // Applies blood fade
    float fade = 1 - clamp(distanceFromCutLine / BLOOD_FADE_LENGTH, 0, 1);
    color = lerp(color, RED, fade * FADE_MAX_INTENSITY);

    // "Writes" output
	OutColor = color;
	OutAlpha = alpha;
}

#endif // PIECE_SLICING_INCLUDED