export interface QueryParams {
  pageNum: number
  pageSize: number
  keyword: string
}

export interface PageParams extends QueryParams {
}

export interface PageResult<T> {
  records: T[]
  total: number
}
