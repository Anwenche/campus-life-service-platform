import request from '@/utils/request'
import type { Notice, NoticeCreateRequest } from '@/types/notice'
import type { PageResult } from '@/types/common'

export const noticeApi = {
  page(pageNum: number, pageSize: number, type?: number): Promise<PageResult<Notice>> {
    return request.get('/notices', {
      params: { pageNum, pageSize, type }
    })
  },

  getById(id: number): Promise<Notice> {
    return request.get(`/notices/${id}`)
  },

  create(data: NoticeCreateRequest): Promise<Notice> {
    return request.post('/notices', data)
  },

  update(id: number, data: Notice): Promise<Notice> {
    return request.put(`/notices/${id}`, data)
  },

  delete(id: number): Promise<void> {
    return request.delete(`/notices/${id}`)
  },

  getLatestNotices(limit: number): Promise<Notice[]> {
    return request.get('/notices/latest', {
      params: { limit }
    })
  },

  publish(id: number): Promise<Notice> {
    return request.post(`/notices/${id}/publish`)
  }
}