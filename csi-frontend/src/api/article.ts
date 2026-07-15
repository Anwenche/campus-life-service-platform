import request from '@/utils/request'
import type { PageResult } from './types'

export interface Article {
  id?: number | string
  title: string
  content: string
  summary?: string
  coverImage?: string
  authorId?: number | string
  authorName?: string
  authorAvatar?: string
  categoryId?: number | string
  categoryName?: string
  viewCount?: number
  likeCount?: number
  status?: number
  statusName?: string
  createdAt?: string
  updatedAt?: string
}

export interface ArticleCategory {
  id?: number | string
  name: string
  parentId?: number | string
  sort?: number
}

export interface ArticleComment {
  id?: number | string
  articleId?: number | string
  userId?: number | string
  content: string
  parentId?: number | string
  likeCount?: number
  status?: number
  createdAt?: string
  updatedAt?: string
}

export function getArticlePage(params: {
  pageNum: number
  pageSize: number
  categoryId?: number | string
  keyword?: string
}) {
  return request.get<PageResult<Article>>('/articles', { params })
}

export function getHotArticles(limit = 5) {
  return request.get<Article[]>('/articles/hot', { params: { limit } })
}

export function getArticleCategories() {
  return request.get<ArticleCategory[]>('/articles/categories')
}

export function getArticle(id: number | string) {
  return request.get<Article>(`/articles/${id}`)
}

export function addArticle(data: Partial<Article>) {
  return request.post<Article>('/articles', data)
}

export function updateArticle(id: number | string, data: Partial<Article>) {
  return request.put<Article>(`/articles/${id}`, data)
}

export function deleteArticle(id: number | string) {
  return request.delete(`/articles/${id}`)
}

export function publishArticle(id: number | string) {
  return request.post<Article>(`/articles/${id}/publish`)
}

export function likeArticle(id: number | string) {
  return request.post(`/articles/${id}/like`)
}

export function getArticleComments(articleId: number | string) {
  return request.get<ArticleComment[]>(`/comments/article/${articleId}`)
}

export function addArticleComment(data: Partial<ArticleComment>) {
  return request.post<ArticleComment>('/comments', data)
}

export function deleteArticleComment(id: number | string) {
  return request.delete(`/comments/${id}`)
}
