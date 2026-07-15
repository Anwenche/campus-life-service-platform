import type { BaseEntity, StatusEntity } from './common'

export interface Article extends BaseEntity, StatusEntity {
  title: string
  content: string
  summary: string
  coverImage: string
  authorId: number
  authorName: string
  categoryId: number
  categoryName: string
  viewCount: number
  likeCount: number
  updatedAt: string
}

export interface ArticleCreateRequest {
  title: string
  content: string
  summary?: string
  coverImage?: string
  authorId?: number
  categoryId?: number
  status?: number
}