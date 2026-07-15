import request from '@/utils/request'
import type { Article, ArticleCreateRequest } from '@/types/article'
import type { PageResult } from '@/types/common'

export const articleApi = {
  page(
    pageNum: number,
    pageSize: number,
    categoryId?: number,
    keyword?: string
  ): Promise<PageResult<Article>> {
    return request.get('/articles', {
      params: { pageNum, pageSize, categoryId, keyword }
    })
  },

  getById(id: number): Promise<Article> {
    return request.get(`/articles/${id}`)
  },

  create(data: ArticleCreateRequest): Promise<Article> {
    return request.post('/articles', data)
  },

  update(id: number, data: Article): Promise<Article> {
    return request.put(`/articles/${id}`, data)
  },

  delete(id: number): Promise<void> {
    return request.delete(`/articles/${id}`)
  },

  getHotArticles(limit: number): Promise<Article[]> {
    return request.get('/articles/hot', {
      params: { limit }
    })
  },

  publish(id: number): Promise<Article> {
    return request.post(`/articles/${id}/publish`)
  },

  like(id: number): Promise<void> {
    return request.post(`/articles/${id}/like`)
  }
}