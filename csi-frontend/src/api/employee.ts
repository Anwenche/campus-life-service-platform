import request from '@/utils/request'
import type { PageResult, QueryParams } from './types'

export interface Employee {
  id?: number | string
  username: string
  password?: string
  realName: string
  email: string
  avatar?: string
  status?: number
  departmentId?: number | string
  departmentName?: string
  position: string
  phone: string
}

export interface EmployeeQueryParams extends QueryParams {
  departmentId?: number | string
}

export type { PageResult }

export function getEmployeePage(params: EmployeeQueryParams) {
  return request.post<PageResult<Employee>>('/employees/page', params)
}

export function getEmployeeList() {
  return request.get<Employee[]>('/employees/list')
}

export function getEmployeeCount() {
  return request.get<number>('/employees/count')
}

export function deleteEmployee(id: number | string) {
  return request.delete(`/employees/${id}`)
}

export function addEmployee(data: Partial<Employee>) {
  return request.post('/employees', data)
}

export function updateEmployee(id: number | string, data: Partial<Employee>) {
  return request.put(`/employees/${id}`, data)
}

export function deleteEmployeesByIds(ids: Array<number | string>) {
  return request.post('/employees/deleteByIds', ids)
}

export function toggleEmployeeStatus(id: number | string) {
  return request.put(`/employees/status/${id}`)
}
