import request from '@/utils/request'
import type { Employee, EmployeeCreateRequest, EmployeeUpdateRequest } from '@/types/employee'
import type { PageResult } from '@/types/common'

export const employeeApi = {
  page(pageNum: number, pageSize: number, keyword?: string): Promise<PageResult<Employee>> {
    return request.get('/employees', {
      params: { pageNum, pageSize, keyword }
    })
  },

  getById(id: number): Promise<Employee> {
    return request.get(`/employees/${id}`)
  },

  create(data: EmployeeCreateRequest): Promise<Employee> {
    return request.post('/employees', data)
  },

  update(id: number, data: EmployeeUpdateRequest): Promise<Employee> {
    return request.put(`/employees/${id}`, data)
  },

  delete(id: number): Promise<void> {
    return request.delete(`/employees/${id}`)
  },

  listAll(): Promise<Employee[]> {
    return request.get('/employees/list')
  }
}