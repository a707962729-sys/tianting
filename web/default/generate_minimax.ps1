$prompt = @"
A breathtaking golden Heavenly Palace homepage hero background, magnificent Chinese celestial palace architecture, golden imperial roofs with intricate carvings, warm golden light streaming through ornate windows, soft volumetric light rays, ethereal golden mist and clouds, detailed jade decorations, pearl ornaments, luxurious silk drapes, royal golden pillars, divine atmosphere, cinematic composition, ultra-detailed 8K quality, smooth gradient transitions, subtle particle effects like floating golden dust motes, professional product photography lighting, masterpiece artwork
"@

$encodedPrompt = [System.Web.HttpUtility]::UrlEncode($prompt)

# MiniMax Image API (using the same endpoint as Doubao)
$url = "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=$encodedPrompt&image_size=landscape_16_9"

Write-Host "Calling MiniMax/Doubao API..."
Write-Host "URL: $url"

try {
    $response = Invoke-RestMethod -Uri $url -Method Get
    Write-Host "Response: $($response | ConvertTo-Json -Depth 10)"
} catch {
    Write-Host "Error: $($_.Exception.Message)"
    Write-Host "Response: $($_.Exception.Response)"
}