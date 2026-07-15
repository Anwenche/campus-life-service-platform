import request from '@/utils/request'
import type { PageResult } from './types'

export interface Attendance {
  id?: number | string
  employeeId: number | string
  userId?: number | string
  employeeName?: string
  signerName?: string
  employeeUsername?: string
  account?: string
  departmentId?: number | string
  departmentName?: string
  organizationName?: string
  position?: string
  identity?: string
  signType?: string
  activityName?: string
  location?: string
  date: string
  checkIn?: string
  signInTime?: string
  checkOut?: string
  signOutTime?: string
  status: number
  statusName?: string
  remark?: string
  createdAt?: string
}

export interface AttendanceCreate {
  employeeId: number | string
  date?: string
  checkIn?: string
  checkOut?: string
  status?: number
  remark?: string
}

export function getAttendancePage(
  pageNum: number,
  pageSize: number,
  employeeId?: number | string,
  startDate?: string,
  endDate?: string
) {
  return request.get<PageResult<Attendance>>('/attendances', {
    params: { pageNum, pageSize, employeeId, startDate, endDate }
  })
}

export function getCurrentMonthRecords(employeeId: number | string) {
  return request.get<Attendance[]>(`/attendances/current-month/${employeeId}`)
}

export function checkIn(employeeId: number | string) {
  return request.post<Attendance>(`/attendances/check-in/${employeeId}`)
}

export function checkOut(employeeId: number | string) {
  return request.post<Attendance>(`/attendances/check-out/${employeeId}`)
}

export function addAttendance(data: AttendanceCreate) {
  return request.post<Attendance>('/attendances', data)
}

export function updateAttendance(id: number | string, data: AttendanceCreate) {
  return request.put<Attendance>(`/attendances/${id}`, data)
}

export function deleteAttendance(id: number | string) {
  return request.delete(`/attendances/${id}`)
}
