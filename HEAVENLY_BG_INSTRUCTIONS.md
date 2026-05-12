# 天庭主题 - 金色宫殿背景图

## 图片生成提示词 (Prompt)

```
A magnificent golden Heavenly Palace background, epic golden Chinese celestial palace architecture, glittering gold roofs and pillars, auspicious clouds drifting across a warm golden sky, divine light radiating from the palace, ethereal mystical atmosphere, grand imperial architecture with intricate details, golden and amber color palette, majestic and divine scene, 4K ultra high quality, cinematic composition perfect for website hero background
```

## 图片尺寸
- **尺寸**: landscape_16_9 (1920x1080)
- **适合**: 网站Hero背景

## 使用方法

1. 复制上述提示词
2. 访问图片生成网站（如 Midjourney、DALL-E、Stable Diffusion 等）
3. 粘贴提示词并生成图片
4. 将生成的图片保存到 `web/default/public/` 目录
5. 在Hero组件中引用该图片作为背景

## 示例代码

在 Hero 组件中添加背景图片：

```tsx
<div
  className='absolute inset-0 -z-10'
  style={{
    backgroundImage: 'url(/heavenly-palace-bg.jpg)',
    backgroundSize: 'cover',
    backgroundPosition: 'center',
    opacity: 0.3, // 降低不透明度以确保文字可读
  }}
/>
```

## 推荐尺寸
- 最小: 1920x1080 (Full HD)
- 推荐: 2560x1440 (2K)
- 最大: 3840x2160 (4K)

## 版权说明
- 如果使用 AI 生成图片，确保遵守相应平台的使用条款
- 建议生成后自行检查图片质量和版权问题
