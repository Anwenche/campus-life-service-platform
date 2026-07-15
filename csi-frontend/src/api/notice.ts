import request from '@/utils/request'
import type { PageResult } from './types'

export interface Notice {
  id?: number | string
  title: string
  content: string
  type?: number
  typeName?: string
  priority?: number
  priorityName?: string
  publishTime?: string
  status?: number
  statusName?: string
  authorId?: number | string
  authorName?: string
  viewCount?: number
  createdAt?: string
  updatedAt?: string
}

export function getNoticePage(params: {
  pageNum: number
  pageSize: number
  type?: number
}) {
  return request.get<PageResult<Notice>>('/notices', { params })
}

export function getLatestNotices(limit = 5) {
  return request.get<Notice[]>('/notices/latest', { params: { limit } })
}

export function getNotice(id: number | string) {
  return request.get<Notice>(`/notices/${id}`)
}

export function addNotice(data: Partial<Notice>) {
  return request.post<Notice>('/notices', data)
}

export function updateNotice(id: number | string, data: Partial<Notice>) {
  return request.put<Notice>(`/notices/${id}`, data)
}

export function deleteNotice(id: number | string) {
  return request.delete(`/notices/${id}`)
}

export function publishNotice(id: number | string) {
  return request.post<Notice>(`/notices/${id}/publish`)
}
