import type { BaseEntity, StatusEntity } from './common'

export interface Notice extends BaseEntity, StatusEntity {
  title: string
  content: string
  type: number
  typeName: string
  priority: number
  priorityName: string
  publishTime: string
  authorId: number
  authorName: string
  viewCount: number
  updatedAt: string
}

export interface NoticeCreateRequest {
  title: string
  content: string
  type?: number
  priority?: number
  publishTime?: string
  status?: number
  authorId?: number
}