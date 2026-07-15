import request from '@/utils/request'
import type { PageParams, PageResult } from './types'

export interface Department {
  id?: number | string
  name: string
  parentId?: number | string
  sort?: number
  employeeCount?: number
  createdAt?: string
  updatedAt?: string
}

export type { PageParams, PageResult }

export function getDepartmentPage(params: PageParams) {
  return request.post<PageResult<Department>>('/departments/page', params)
}

export function getDepartmentList() {
  return request.get<Department[]>('/departments/list')
}

export function getDepartment(id: number | string) {
  return request.get<Department>(`/departments/${id}`)
}

export function addDepartment(data: Partial<Department>) {
  return request.post('/departments', data)
}

export function updateDepartment(id: number | string, data: Partial<Department>) {
  return request.put(`/departments/${id}`, data)
}

export function deleteDepartment(id: number | string) {
  return request.delete(`/departments/${id}`)
}

export function deleteDepartmentsByIds(ids: Array<number | string>) {
  return request.post('/departments/deleteByIds', ids)
}
