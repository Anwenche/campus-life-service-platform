import request from '@/utils/request'
import type { Article } from './article'
import type { CampusService, CampusOrderStats } from './campusService'
import type { Notice } from './notice'

export interface HomeDashboard {
  services: CampusService[]
  notices: Notice[]
  articles?: Article[]
  categories: string[]
  statistics: {
    userCount: number
    serviceCount: number
    articleCount?: number
    noticeCount?: number
    orderTotal: number
    pendingOrders: number
    processingOrders: number
    finishedOrders: number
  }
}

export function getHomeDashboard() {
  return request.get<HomeDashboard>('/home/dashboard')
}

export function dashboardStatsToOrderStats(statistics: HomeDashboard['statistics']): CampusOrderStats {
  return {
    total: statistics.orderTotal || 0,
    pending: statistics.pendingOrders || 0,
    processing: statistics.processingOrders || 0,
    finished: statistics.finishedOrders || 0,
    canceled: 0
  }
}
