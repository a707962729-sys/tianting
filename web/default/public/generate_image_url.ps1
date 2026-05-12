$apiUrl = "https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image"
$params = @{
    prompt = "A magnificent golden Heavenly Palace background, epic golden Chinese celestial palace architecture, glittering gold roofs and pillars, auspicious clouds drifting across a warm golden sky, divine light radiating from the palace, ethereal mystical atmosphere, grand imperial architecture with intricate details, golden and amber color palette, majestic and divine scene, 4K ultra high quality, cinematic composition perfect for website hero background"
    image_size = "landscape_16_9"
}

$fullUrl = "$apiUrl`?prompt=[URL编码后的提示词]&image_size=landscape_16_9"
$encodedPrompt = [System.Web.HttpUtility]::UrlEncode($params.prompt)
$fullUrl = "$apiUrl`?prompt=$encodedPrompt&image_size=landscape_16_9"

Write-Host "Generated Image URL: $fullUrl"
