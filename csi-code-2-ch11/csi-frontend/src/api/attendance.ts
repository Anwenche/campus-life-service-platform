import request from '@/utils/request'
import type { Attendance, AttendanceCreate } from '@/types/attendance'
import type { PageResult } from '@/types/common'

export const attendanceApi = {
  page(
    pageNum: number,
    pageSize: number,
    employeeId?: number,
    startDate?: string,
    endDate?: string
  ): Promise<PageResult<Attendance>> {
    return request.get('/attendances', {
      params: { pageNum, pageSize, employeeId, startDate, endDate }
    })
  },

  getById(id: number): Promise<Attendance> {
    return request.get(`/attendances/${id}`)
  },

  create(data: AttendanceCreate): Promise<Attendance> {
    return request.post('/attendances', data)
  },

  update(id: number, data: AttendanceCreate): Promise<Attendance> {
    return request.put(`/attendances/${id}`, data)
  },

  delete(id: number): Promise<void> {
    return request.delete(`/attendances/${id}`)
  },

  getCurrentMonthRecords(employeeId: number): Promise<Attendance[]> {
    return request.get(`/attendances/current-month/${employeeId}`)
  },

  checkIn(employeeId: number): Promise<Attendance> {
    return request.post(`/attendances/check-in/${employeeId}`)
  },

  checkOut(employeeId: number): Promise<Attendance> {
    return request.post(`/attendances/check-out/${employeeId}`)
  }
}