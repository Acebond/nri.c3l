struct VertexOutput {
    float4 position : SV_Position;
    float3 color : COLOR;
};

VertexOutput vs_main(float2 position : POSITION, float3 color : COLOR) {
    VertexOutput output;
    output.position = float4(position, 0.0, 1.0);
    output.color = color;
    return output;
}

float4 ps_main(VertexOutput input) : SV_Target {
    return float4(input.color, 1.0);
}
