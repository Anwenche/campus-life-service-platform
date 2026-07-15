export interface PageResult<T> {
  records: T[]
  total: number
  pageNum: number
  pageSize: number
}

export interface BaseEntity {
  id: number
  createdAt: string
  updatedAt?: string
}

export interface StatusEntity {
  status: number
  statusName: string
}
