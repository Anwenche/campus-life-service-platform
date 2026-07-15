import request from '@/utils/request'
import type { PageResult } from './types'

export interface CampusService {
  id?: number | string
  name: string
  category: string
  description?: string
  basePrice?: number
  coverImage?: string
  sort?: number
  status?: number
  orderCount?: number
  reviewCount?: number
  avgRating?: number
  createdAt?: string
  updatedAt?: string
}

export interface CampusServiceOrder {
  id?: number | string
  orderNo?: string
  serviceId?: number | string
  serviceName?: string
  serviceCategory?: string
  userId?: number | string
  userName?: string
  assigneeId?: number | string
  assigneeName?: string
  title: string
  description?: string
  pickupAddressId?: number | string
  deliveryAddressId?: number | string
  pickupAddress?: string
  deliveryAddress?: string
  contactPhone?: string
  appointmentTime?: string
  timePreference?: string
  servicePayload?: string
  fee?: number
  status?: number
  statusName?: string
  reviewed?: boolean
  rating?: number
  reviewContent?: string
  remark?: string
  createdAt?: string
  updatedAt?: string
}

export interface CampusAddress {
  id?: number | string
  userId?: number | string
  contactName: string
  contactPhone: string
  campusName?: string
  building?: string
  roomNo?: string
  detailAddress: string
  addressTag?: string
  isDefault?: number
  usageCount?: number
  lastUsedAt?: string
  status?: number
  createdAt?: string
  updatedAt?: string
}

export interface CampusServiceReview {
  id?: number | string
  orderId?: number | string
  serviceId?: number | string
  userId?: number | string
  assigneeId?: number | string
  serviceName?: string
  orderTitle?: string
  userName?: string
  assigneeName?: string
  rating: number
  content: string
  status?: number
  createdAt?: string
  updatedAt?: string
}

export interface CampusOrderStats {
  total: number
  pending: number
  processing: number
  finished: number
  canceled: number
}

export interface CampusPublicLocation {
  id: string
  addressName: string
  campusName: string
  building: string
  detailAddress: string
  contactName?: string
  contactPhone?: string
  addressTag?: string
  isDefault?: number
}

export interface CampusPublishPhoneOption {
  phone: string
  maskedPhone: string
  source: string
}

export interface CampusPublishContext {
  addresses: CampusAddress[]
  defaultAddress?: CampusAddress | null
  publicLocations: CampusPublicLocation[]
  phoneOptions: CampusPublishPhoneOption[]
  recentOrders: CampusServiceOrder[]
}

export function getCampusServicePage(params: {
  pageNum: number
  pageSize: number
  keyword?: string
  category?: string
  status?: number
}) {
  return request.get<PageResult<CampusService>>('/campus-services', { params })
}

export function getCampusService(id: number | string) {
  return request.get<CampusService>(`/campus-services/${id}`)
}

export function addCampusService(data: Partial<CampusService>) {
  return request.post<CampusService>('/campus-services', data)
}

export function updateCampusService(id: number | string, data: Partial<CampusService>) {
  return request.put<CampusService>(`/campus-services/${id}`, data)
}

export function toggleCampusServiceStatus(id: number | string) {
  return request.put(`/campus-services/${id}/status`)
}

export function deleteCampusService(id: number | string) {
  return request.delete(`/campus-services/${id}`)
}

export function getCampusOrderPage(data: {
  pageNum: number
  pageSize: number
  keyword?: string
  serviceId?: number | string
  status?: number
}) {
  return request.post<PageResult<CampusServiceOrder>>('/campus-service-orders/page', data)
}

export function getCampusOrder(id: number | string) {
  return request.get<CampusServiceOrder>(`/campus-service-orders/${id}`)
}

export function getCampusPublishContext(serviceId: number | string) {
  return request.get<CampusPublishContext>('/campus-service-orders/publish-context', {
    params: { serviceId }
  })
}

export function addCampusOrder(data: Partial<CampusServiceOrder>) {
  return request.post<CampusServiceOrder>('/campus-service-orders', data)
}

export function updateCampusOrderStatus(id: number | string, data: { status: number, remark?: string }) {
  return request.put<CampusServiceOrder>(`/campus-service-orders/${id}/status`, data)
}

export function getCampusOrderStats() {
  return request.get<CampusOrderStats>('/campus-service-orders/stats')
}

export function getCampusAddresses() {
  return request.get<CampusAddress[]>('/campus-addresses')
}

export function addCampusAddress(data: Partial<CampusAddress>) {
  return request.post<CampusAddress>('/campus-addresses', data)
}

export function updateCampusAddress(id: number | string, data: Partial<CampusAddress>) {
  return request.put<CampusAddress>(`/campus-addresses/${id}`, data)
}

export function setDefaultCampusAddress(id: number | string) {
  return request.put(`/campus-addresses/${id}/default`)
}

export function deleteCampusAddress(id: number | string) {
  return request.delete(`/campus-addresses/${id}`)
}

export function addCampusReview(data: Partial<CampusServiceReview>) {
  return request.post<CampusServiceReview>('/campus-service-reviews', data)
}

export function getCampusReviewPage(data: {
  pageNum: number
  pageSize: number
  serviceId?: number | string
  orderId?: number | string
}) {
  return request.post<PageResult<CampusServiceReview>>('/campus-service-reviews/page', data)
}
