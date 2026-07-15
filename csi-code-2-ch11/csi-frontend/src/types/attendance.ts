import type { BaseEntity, StatusEntity } from './common'

export interface Attendance extends BaseEntity, StatusEntity {
  employeeId: number
  employeeName: string
  date: string
  checkIn: string
  checkOut: string
  remark: string
}

export interface AttendanceCreate {
  employeeId: number
  date?: string
  checkIn?: string
  checkOut?: string
  status?: number
  remark?: string
}