import { defineCollection, z } from 'astro:content';

const blog = defineCollection({
  type: 'content',
  schema: z.object({
    title: z.string(),
    description: z.string(),
    pubDate: z.coerce.date(),
    updatedDate: z.coerce.date().optional(),
    tags: z.array(z.string()).default([]),
    // 封面图（可选）
    cover: z.string().optional(),
    // 是否草稿
    draft: z.boolean().default(false),
    // 置顶
    pinned: z.boolean().default(false),
  }),
});

export const collections = { blog };
