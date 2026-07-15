import type { CampusService } from '@/api/campusService'

export type PublishFieldType = 'text' | 'textarea' | 'number' | 'select' | 'switch'

export interface PublishFieldOption {
  label: string
  value: string
}

export interface PublishField {
  key: string
  label: string
  type: PublishFieldType
  required?: boolean
  sensitive?: boolean
  placeholder?: string
  options?: PublishFieldOption[]
  min?: number
}

export interface TimeShortcut {
  label: string
  value: string
  minutes?: number
  days?: number
  needsCustom?: boolean
}

export interface ServicePublishSchema {
  scene: string
  titlePlaceholder: string
  pickupLabel: string
  deliveryLabel: string
  descriptionPlaceholder: string
  pickupHint: string
  deliveryHint: string
  timeLabel: string
  timeShortcuts: TimeShortcut[]
  fields: PublishField[]
}

const hasKeyword = (text: string, keywords: string[]) => keywords.some((keyword) => text.includes(keyword))

const commonShortcuts: TimeShortcut[] = [
  { label: '尽快', value: 'asap', minutes: 15 },
  { label: '30分钟内', value: '30m', minutes: 30 },
  { label: '今天', value: 'today', minutes: 120 },
  { label: '明天', value: 'tomorrow', days: 1 },
  { label: '自定义', value: 'custom', needsCustom: true }
]

export const getServicePublishSchema = (service?: Pick<CampusService, 'name' | 'category'> | null): ServicePublishSchema => {
  const text = `${service?.name || ''} ${service?.category || ''}`

  if (hasKeyword(text, ['食堂', '代买', '餐', '饮品', '饭', '奶茶'])) {
    return {
      scene: '食堂帮买',
      titlePlaceholder: '例如：帮买二食堂晚餐套餐',
      pickupLabel: '食堂或店铺',
      deliveryLabel: '送达地址',
      descriptionPlaceholder: '写清楚餐品、口味、窗口和忌口',
      pickupHint: '选择食堂、便利店或填写窗口位置',
      deliveryHint: '选择宿舍、教学楼或常用地址',
      timeLabel: '送达时间',
      timeShortcuts: [
        { label: '30分钟内', value: '30m', minutes: 30 },
        { label: '今天送达', value: 'today', minutes: 90 },
        { label: '自定义', value: 'custom', needsCustom: true }
      ],
      fields: [
        { key: 'items', label: '商品清单', type: 'textarea', required: true, placeholder: '例如：黄焖鸡米饭一份，少辣，不要香菜' },
        { key: 'quantity', label: '数量', type: 'number', required: true, min: 1 },
        { key: 'budget', label: '预算', type: 'number', placeholder: '预计餐费，单位元', min: 0 },
        { key: 'allowSubstitution', label: '缺货可替换', type: 'switch' }
      ]
    }
  }

  if (hasKeyword(text, ['报修', '维修', '水电', '网络', '门锁'])) {
    return {
      scene: '宿舍报修',
      titlePlaceholder: '例如：宿舍网络断连需要维修',
      pickupLabel: '报修地址',
      deliveryLabel: '处理地点',
      descriptionPlaceholder: '写清楚故障现象、出现时间和影响范围',
      pickupHint: '选择宿舍地址或填写具体位置',
      deliveryHint: '通常与报修地址一致',
      timeLabel: '上门时间',
      timeShortcuts: [
        { label: '今天', value: 'today', minutes: 120 },
        { label: '明天', value: 'tomorrow', days: 1 },
        { label: '自定义', value: 'custom', needsCustom: true }
      ],
      fields: [
        {
          key: 'issueType',
          label: '问题类型',
          type: 'select',
          required: true,
          options: [
            { label: '网络', value: '网络' },
            { label: '水电', value: '水电' },
            { label: '门锁', value: '门锁' },
            { label: '家具', value: '家具' },
            { label: '其他', value: '其他' }
          ]
        },
        { key: 'faultDescription', label: '故障描述', type: 'textarea', required: true, placeholder: '例如：网口无信号，重启路由器后仍不可用' },
        { key: 'imageNote', label: '图片说明', type: 'text', placeholder: '可填写图片已通过聊天发送或现场补充' }
      ]
    }
  }

  if (hasKeyword(text, ['二手', '闲置', '交易', '教材'])) {
    return {
      scene: '二手交易',
      titlePlaceholder: '例如：二手教材校内转让',
      pickupLabel: '物品位置',
      deliveryLabel: '交易地点',
      descriptionPlaceholder: '写清楚成色、配件、交易方式和注意事项',
      pickupHint: '选择物品所在位置',
      deliveryHint: '选择线下交易地点',
      timeLabel: '交易时间',
      timeShortcuts: commonShortcuts,
      fields: [
        { key: 'itemName', label: '商品名称', type: 'text', required: true, placeholder: '例如：高等数学教材上册' },
        {
          key: 'condition',
          label: '成色',
          type: 'select',
          required: true,
          options: [
            { label: '全新', value: '全新' },
            { label: '九成新', value: '九成新' },
            { label: '八成新', value: '八成新' },
            { label: '正常使用痕迹', value: '正常使用痕迹' }
          ]
        },
        { key: 'price', label: '期望价格', type: 'number', required: true, min: 0 },
        { key: 'imageNote', label: '图片说明', type: 'text', placeholder: '可说明图片已上传到聊天或稍后补充' }
      ]
    }
  }

  if (hasKeyword(text, ['学习', '资料', '辅导', '课堂', '作业'])) {
    return {
      scene: '学习互助',
      titlePlaceholder: '例如：约软件工程作业辅导',
      pickupLabel: '学习地点',
      deliveryLabel: '沟通方式',
      descriptionPlaceholder: '写清楚课程、章节、问题范围和希望的帮助方式',
      pickupHint: '选择图书馆、自习室或线上',
      deliveryHint: '选择线下地点或线上会议',
      timeLabel: '互助时间',
      timeShortcuts: [
        { label: '今天', value: 'today', minutes: 180 },
        { label: '明天', value: 'tomorrow', days: 1 },
        { label: '自定义', value: 'custom', needsCustom: true }
      ],
      fields: [
        { key: 'subject', label: '科目', type: 'text', required: true, placeholder: '例如：软件工程、英语写作' },
        {
          key: 'helpType',
          label: '需求类型',
          type: 'select',
          required: true,
          options: [
            { label: '作业答疑', value: '作业答疑' },
            { label: '资料整理', value: '资料整理' },
            { label: '考试复习', value: '考试复习' },
            { label: '项目指导', value: '项目指导' }
          ]
        },
        { key: 'budget', label: '预算', type: 'number', min: 0 },
        { key: 'question', label: '具体问题', type: 'textarea', required: true }
      ]
    }
  }

  if (hasKeyword(text, ['打印', '装订', '复印', '文印'])) {
    return {
      scene: '资料打印',
      titlePlaceholder: '例如：打印课程资料并装订',
      pickupLabel: '文件来源',
      deliveryLabel: '领取地点',
      descriptionPlaceholder: '写清楚页数、份数、单双面和装订要求',
      pickupHint: '填写文印店、邮箱或文件交付方式',
      deliveryHint: '选择领取或送达地点',
      timeLabel: '领取时间',
      timeShortcuts: commonShortcuts,
      fields: [
        { key: 'pages', label: '页数', type: 'number', required: true, min: 1 },
        { key: 'copies', label: '份数', type: 'number', required: true, min: 1 },
        {
          key: 'printMode',
          label: '打印方式',
          type: 'select',
          required: true,
          options: [
            { label: '黑白单面', value: '黑白单面' },
            { label: '黑白双面', value: '黑白双面' },
            { label: '彩色单面', value: '彩色单面' }
          ]
        },
        { key: 'binding', label: '装订要求', type: 'text', placeholder: '例如：左侧订书钉' }
      ]
    }
  }

  if (hasKeyword(text, ['快递', '代取', '取件', '包裹'])) {
    return {
      scene: '快递代取',
      titlePlaceholder: '例如：帮取快递送到宿舍楼下',
      pickupLabel: '快递点',
      deliveryLabel: '送达地址',
      descriptionPlaceholder: '写清楚包裹数量、大小和送达要求',
      pickupHint: '选择校园快递点',
      deliveryHint: '选择宿舍、教学楼或常用地址',
      timeLabel: '送达时间',
      timeShortcuts: [
        { label: '尽快', value: 'asap', minutes: 15 },
        { label: '今天送达', value: 'today', minutes: 90 },
        { label: '自定义', value: 'custom', needsCustom: true }
      ],
      fields: [
        { key: 'packageCount', label: '包裹数量', type: 'number', required: true, min: 1 },
        {
          key: 'packageSize',
          label: '包裹大小',
          type: 'select',
          required: true,
          options: [
            { label: '小件', value: '小件' },
            { label: '中件', value: '中件' },
            { label: '大件', value: '大件' }
          ]
        },
        { key: 'pickupCode', label: '取件码', type: 'text', required: true, sensitive: true, placeholder: '仅用于本次订单，不会保存为复用模板' }
      ]
    }
  }

  return {
    scene: '校园代办',
    titlePlaceholder: '例如：帮忙代交社团报名材料',
    pickupLabel: '办理材料位置',
    deliveryLabel: '办理或送达地点',
    descriptionPlaceholder: '写清楚事项、材料、截止时间和注意事项',
    pickupHint: '选择材料所在地点',
    deliveryHint: '选择办理窗口或送达地点',
    timeLabel: '预约时间',
    timeShortcuts: commonShortcuts,
    fields: [
      { key: 'taskName', label: '事项名称', type: 'text', required: true },
      { key: 'materials', label: '材料清单', type: 'textarea', required: true },
      { key: 'deadlineNote', label: '截止说明', type: 'text' }
    ]
  }
}
