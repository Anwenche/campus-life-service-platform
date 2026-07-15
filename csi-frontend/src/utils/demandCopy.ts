import type { CampusService } from '@/api/campusService'

export interface DemandCopy {
  title: string
  description: string
  pickupLabel: string
  pickup: string
  deliveryLabel: string
  delivery: string
}

const hasKeyword = (text: string, keywords: string[]) => keywords.some((keyword) => text.includes(keyword))

export const getDemandCopy = (service?: Pick<CampusService, 'name' | 'category'> | null): DemandCopy => {
  const text = `${service?.name || ''} ${service?.category || ''}`

  if (hasKeyword(text, ['食堂', '代买', '餐', '饮品', '饭', '奶茶'])) {
    return {
      title: '例如：帮买二食堂晚餐套餐',
      description: '写清楚餐品名称、窗口、口味和送达时间',
      pickupLabel: '购买地点',
      pickup: '例如：二食堂一楼 6 号窗口',
      deliveryLabel: '送达地点',
      delivery: '例如：3 号宿舍楼大厅'
    }
  }

  if (hasKeyword(text, ['报修', '维修', '水电', '网络', '门锁'])) {
    return {
      title: '例如：宿舍网络断连需要维修',
      description: '写清楚故障现象、所在位置和方便处理的时间',
      pickupLabel: '问题位置',
      pickup: '例如：3 号宿舍 502',
      deliveryLabel: '处理地点',
      delivery: '例如：3 号宿舍 502'
    }
  }

  if (hasKeyword(text, ['快递', '代取', '取件', '包裹'])) {
    return {
      title: '例如：帮取快递送到宿舍楼下',
      description: '写清楚取件码、包裹大小和送达时间',
      pickupLabel: '取件地点',
      pickup: '例如：校园快递服务点',
      deliveryLabel: '送达地点',
      delivery: '例如：3 号宿舍楼大厅'
    }
  }

  if (hasKeyword(text, ['打印', '装订', '复印', '文印'])) {
    return {
      title: '例如：打印课程资料并装订',
      description: '写清楚文件页数、份数、单双面和装订要求',
      pickupLabel: '文件来源',
      pickup: '例如：已发送到文印店邮箱',
      deliveryLabel: '领取地点',
      delivery: '例如：教学楼 A 区大厅'
    }
  }

  if (hasKeyword(text, ['二手', '闲置', '交易', '教材'])) {
    return {
      title: '例如：二手教材校内转让',
      description: '写清楚物品成色、价格和交易时间',
      pickupLabel: '物品位置',
      pickup: '例如：图书馆门口',
      deliveryLabel: '交易地点',
      delivery: '例如：教学楼 A 区大厅'
    }
  }

  if (hasKeyword(text, ['学习', '资料', '辅导', '课堂', '签到'])) {
    return {
      title: '例如：约软件工程作业辅导',
      description: '写清楚课程名称、问题范围和希望沟通的时间',
      pickupLabel: '学习地点',
      pickup: '例如：图书馆三楼自习区',
      deliveryLabel: '补充方式',
      delivery: '例如：线下讲解或线上会议'
    }
  }

  if (hasKeyword(text, ['失物', '招领', '遗失', '捡到'])) {
    return {
      title: '例如：寻找遗失的校园卡',
      description: '写清楚遗失物品特征、时间和可能地点',
      pickupLabel: '遗失地点',
      pickup: '例如：图书馆二楼自习区',
      deliveryLabel: '联系地点',
      delivery: '例如：学生服务中心或宿舍楼下'
    }
  }

  if (hasKeyword(text, ['代办', '事务', '报名', '证明', '材料'])) {
    return {
      title: '例如：帮忙代交社团报名材料',
      description: '写清楚办理事项、材料清单和截止时间',
      pickupLabel: '材料地点',
      pickup: '例如：教学楼 B 区 203',
      deliveryLabel: '办理地点',
      delivery: '例如：学生事务中心窗口'
    }
  }

  if (hasKeyword(text, ['跑腿', '配送', '帮送'])) {
    return {
      title: '例如：帮送资料到教学楼',
      description: '写清楚物品内容、取送地点和送达时间',
      pickupLabel: '取物地点',
      pickup: '例如：3 号宿舍楼大厅',
      deliveryLabel: '送达地点',
      delivery: '例如：明德楼 A203'
    }
  }

  return {
    title: '例如：说明你需要什么帮助',
    description: '写清楚地点、时间和注意事项',
    pickupLabel: '服务地点',
    pickup: '例如：教学楼 A 区',
    deliveryLabel: '完成地点',
    delivery: '例如：宿舍楼下或教室'
  }
}
