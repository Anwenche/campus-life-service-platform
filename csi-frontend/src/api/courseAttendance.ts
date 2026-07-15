import request from '@/utils/request'

export type AttendanceRole = 'STUDENT' | 'TEACHER' | 'ADMIN'
export type CourseAttendanceStatus = 'PRESENT' | 'LATE' | 'ABSENT' | 'LEAVE' | 'EXCUSED' | 'PENDING_REVIEW'
export type AttendanceSessionMode = 'LOCATION' | 'CODE' | 'QR_CODE' | 'LOCATION_AND_CODE'
export type AttendanceSessionStatus = 'DRAFT' | 'SCHEDULED' | 'OPEN' | 'PAUSED' | 'CLOSED' | 'CANCELLED'

export interface CourseAttendanceOverview {
  role: AttendanceRole
  courseTotal?: number
  activeCourseTotal?: number
  teacherTotal?: number
  studentTotal?: number
  sessionTotal?: number
  activeSessionTotal?: number
  recordTotal?: number
  pendingAppealTotal?: number
  averageAttendanceRate?: number
  abnormalCourseTotal?: number
}

export interface CourseAttendanceCourse {
  id: number | string
  courseName: string
  courseCode: string
  collegeName: string
  semester: string
  studentCount: number
  signCount: number
  averageAttendanceRate: number
  status: number
  statusName: string
  teachers?: Array<{ teacherId: number | string; teacherName: string; teacherRole: string }>
  createdAt?: string
}

export interface CourseAttendanceRecord {
  id: number | string
  courseId: number | string
  courseName: string
  courseCode: string
  sessionId: number | string
  sessionName: string
  location: string
  studentId: number | string
  studentName: string
  account: string
  collegeName: string
  identity: string
  status: CourseAttendanceStatus
  statusName: string
  signTime?: string
  signInTime?: string
  signOutTime?: string
  latitude?: number
  longitude?: number
  accuracy?: number
  distanceMeters?: number
  verificationMethod?: string
  remark?: string
}

export interface CourseAttendanceSession {
  id: number | string
  courseId: number | string
  courseName: string
  title?: string
  sessionName: string
  mode?: AttendanceSessionMode
  requiresLocation?: boolean
  requiresCode?: boolean
  location: string
  locationName?: string
  allowedRadiusMeters?: number
  requiredAccuracyMeters?: number
  startTime?: string
  normalDeadline?: string
  lateDeadline?: string
  endTime?: string
  status: AttendanceSessionStatus
  statusName?: string
  allowMakeup?: boolean
  currentCode?: string
  codeExpireTime?: string
  codeRefreshSeconds?: number
}

export interface CourseAttendanceAppeal {
  id: number | string
  recordId: number | string
  courseId: number | string
  courseName: string
  studentId: number | string
  studentName: string
  reason: string
  evidence?: string
  status: string
  reply?: string
  handledBy?: number | string
  handledAt?: string
  createdAt?: string
}

export interface CourseAttendancePage<T> {
  records: T[]
  total: number
  pageNum: number
  pageSize: number
}

export function getCourseAttendanceOverview() {
  return request.get<CourseAttendanceOverview>('/course-attendance/overview')
}

export function getCourseAttendanceCourses(params: {
  pageNum?: number
  pageSize?: number
  keyword?: string
}) {
  return request.get<CourseAttendancePage<CourseAttendanceCourse>>('/course-attendance/courses', { params })
}

export function getCourseAttendanceRecords(params: {
  pageNum?: number
  pageSize?: number
  courseId?: number | string
  studentId?: number | string
}) {
  return request.get<CourseAttendancePage<CourseAttendanceRecord>>('/course-attendance/records', { params })
}

export function getCourseAttendanceSessions(params: {
  pageNum?: number
  pageSize?: number
  courseId?: number | string
  activeOnly?: boolean
}) {
  return request.get<CourseAttendancePage<CourseAttendanceSession>>('/course-attendance/sessions', { params })
}

export function getCourseAttendanceAppeals(params: {
  pageNum?: number
  pageSize?: number
  courseId?: number | string
}) {
  return request.get<CourseAttendancePage<CourseAttendanceAppeal>>('/course-attendance/appeals', { params })
}

export function joinCourseByCode(courseCode: string) {
  return request.post<CourseAttendanceCourse>('/course-attendance/courses/join', { courseCode })
}

export function createAttendanceSession(data: {
  courseId: number | string
  title?: string
  sessionName?: string
  mode?: AttendanceSessionMode
  location?: string
  locationName?: string
  latitude?: number
  longitude?: number
  allowedRadiusMeters?: number
  requiredAccuracyMeters?: number
  startTime?: string
  normalDeadline?: string
  lateDeadline?: string
  endTime?: string
  codeRefreshSeconds?: number
  allowMakeup?: boolean
}) {
  return request.post('/course-attendance/sessions', data)
}

export function signAttendanceSession(
  sessionId: number | string,
  data?: {
    latitude?: number
    longitude?: number
    accuracy?: number
    dynamicCode?: string
    deviceFingerprint?: string
  }
) {
  return request.post<CourseAttendanceRecord>(`/course-attendance/sessions/${sessionId}/sign`, data || {})
}

export function submitAttendanceAppeal(recordId: number | string, data: { reason: string; evidence?: string }) {
  return request.post<CourseAttendanceAppeal>(`/course-attendance/records/${recordId}/appeals`, data)
}

export function updateCourseAttendanceRecord(
  recordId: number | string,
  data: { status: CourseAttendanceStatus; remark?: string; reason?: string }
) {
  return request.patch<CourseAttendanceRecord>(`/course-attendance/records/${recordId}`, data)
}
