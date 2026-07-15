<template>
    <el-alert
        v-if="params.departmentId"
        :title="`当前查看：${currentDepartmentName} 组织用户`"
        type="info"
        show-icon
        :closable="false"
        style="margin-bottom: 10px;"
    >
        <template #default>
            <el-button type="primary" link @click="clearDepartmentFilter">查看全部校园用户</el-button>
        </template>
    </el-alert>

    <el-input
        v-model="params.keyword"
        @input="handleKeywordChange"
        :style="{ width: '280px' }"
        clearable
        placeholder="请输入姓名或者邮箱搜索"
    />
    <el-select
        v-model="params.departmentId"
        @change="handleDepartmentChange"
        :style="{ width: '200px', marginLeft: '5px' }"
        clearable
        placeholder="请选择学院/组织"
    >
        <el-option
            v-for="item in departmentOptions"
            :key="item.id"
            :label="item.name"
            :value="item.id"
        />
    </el-select>
    <el-button v-if="userStore.isAdmin" type="info" style="margin-left: 5px;" @click="addEmployee">新增用户</el-button>
    <el-button v-if="userStore.isAdmin && multipleSelection.length > 0" type="danger" style="margin-left: 5px;" @click="handleDeleteAll">
        批量删除
    </el-button>

    <el-table
        :data="tableData"
        style="width: 100%"
        :row-class-name="tableRowClassName"
        @selection-change="handleSelectionChange"
    >
        <el-table-column type="selection" width="55" />
        <el-table-column prop="id" label="用户ID" width="80" />
        <el-table-column prop="username" label="账号" />
        <el-table-column prop="realName" label="姓名" />
        <el-table-column label="头像" width="80">
            <template #default="scope">
                <img :src="scope.row.avatar" style="width: 20px; height: 20px; border-radius: 50%;" />
            </template>
        </el-table-column>
        <el-table-column prop="email" label="邮箱" />
        <el-table-column prop="position" label="身份/专业" />
        <el-table-column prop="departmentName" label="所属学院/组织" />
        <el-table-column label="状态">
            <template #default="scope">
                <el-tag
                    :type="scope.row.status === 1 ? 'success' : 'danger'"
                    @click="toggleStatus(scope.row)"
                    :style="{ cursor: userStore.isAdmin ? 'pointer' : 'default' }"
                >
                    {{ scope.row.status === 1 ? '启用' : '禁用' }}
                </el-tag>
            </template>
        </el-table-column>
        <el-table-column fixed="right" label="操作" width="200">
            <template #default="scope">
                <el-button v-if="userStore.isAdmin" type="primary" @click="editEmployee(scope.row)">编辑</el-button>
                <el-button v-if="userStore.isAdmin" type="danger" @click="deleteEmployeeById(scope.row.id)">删除</el-button>
            </template>
        </el-table-column>
    </el-table>

    <el-pagination
        v-model:current-page="params.pageNum"
        v-model:page-size="params.pageSize"
        :total="total"
        :page-sizes="[10, 20, 30, 50]"
        background
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
    />

    <el-dialog v-model="dialogFormVisible" :title="dialogType === 'add' ? '新增校园用户' : '编辑校园用户'" width="500">
        <el-form :model="employeeForm" label-width="100px">
            <el-form-item label="账号">
                <el-input v-model="employeeForm.username" autocomplete="off" />
            </el-form-item>
            <el-form-item label="密码" v-if="dialogType === 'add'">
                <el-input v-model="employeeForm.password" placeholder="密码" autocomplete="off" />
            </el-form-item>
            <el-form-item label="姓名">
                <el-input v-model="employeeForm.realName" placeholder="请输入姓名" autocomplete="off" />
            </el-form-item>
            <el-form-item label="邮箱">
                <el-input v-model="employeeForm.email" placeholder="请输入邮箱" autocomplete="off" />
            </el-form-item>
            <el-form-item label="电话">
                <el-input v-model="employeeForm.phone" placeholder="请输入电话" autocomplete="off" />
            </el-form-item>
            <el-form-item label="身份/专业">
                <el-input v-model="employeeForm.position" placeholder="请输入身份、专业或职责" autocomplete="off" />
            </el-form-item>
            <el-form-item label="学院/组织">
                <el-select
                    v-model="employeeForm.departmentId"
                    clearable
                    placeholder="请选择学院或组织"
                    style="width: 100%;"
                >
                    <el-option
                        v-for="item in departmentOptions"
                        :key="item.id"
                        :label="item.name"
                        :value="item.id"
                    />
                </el-select>
            </el-form-item>
        </el-form>
        <template #footer>
            <div class="dialog-footer">
                <el-button @click="dialogFormVisible = false">取消</el-button>
                <el-button type="primary" @click="saveEmployee">保存</el-button>
            </div>
        </template>
    </el-dialog>
</template>

<script lang="ts" setup>
import { computed, ref, reactive, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
//引入消息提示的对象
import { ElMessage } from 'element-plus'
import { useUserStore } from '@/stores/user'
import {
    addEmployee as addEmployeeApi,
    deleteEmployee,
    deleteEmployeesByIds,
    getEmployeePage,
    toggleEmployeeStatus,
    updateEmployee,
    type Employee,
    type EmployeeQueryParams
} from '@/api/employee'
import { getDepartmentList, type Department } from '@/api/department'

const userStore = useUserStore()
const route = useRoute()
const router = useRouter()

const createEmptyEmployee = (): Employee => ({
    username: '',
    password: '',
    realName: '',
    email: '',
    position: '',
    phone: '',
    status: 1
})

const tableRowClassName = ({
    row,
    rowIndex,
}: {
    row: Employee
    rowIndex: number
}) => {
    if (rowIndex % 4 === 1) {
        return 'warning-row'
    } else if (rowIndex % 4 === 3) {
        return 'success-row'
    }
    return ''
}

const tableData = ref<Employee[]>([])
const total = ref(0)
const params = reactive<EmployeeQueryParams>({
    pageNum: 1,
    pageSize: 10,
    keyword: '',
    departmentId: route.query.departmentId as string | undefined
})
const departmentOptions = ref<Department[]>([])
const dialogFormVisible = ref(false)
const dialogType = ref('add')
const employeeForm = ref<Employee>(createEmptyEmployee())
const multipleSelection = ref<Array<number | string>>([])

const currentDepartmentName = computed(() => {
    const departmentId = params.departmentId
    if (!departmentId) return ''
    return departmentOptions.value.find(item => String(item.id) === String(departmentId))?.name
        || route.query.departmentName
        || ''
})

const loadEmployees = async () => {
    const response = await getEmployeePage({
        pageNum: params.pageNum,
        pageSize: params.pageSize,
        keyword: params.keyword,
        departmentId: params.departmentId
    })
    tableData.value = response.data.records
    total.value = response.data.total
}

const loadDepartments = async () => {
    const response = await getDepartmentList()
    departmentOptions.value = response.data
}

//在组件已经挂载且 DOM 完全渲染后调用（此时可以安全操作 DOM）
onMounted(() => {
    loadEmployees()
    loadDepartments()
})

watch(
    () => route.query.departmentId,
    (departmentId) => {
        params.departmentId = departmentId as string | undefined
        params.pageNum = 1
        loadEmployees()
    }
)

//table的pageSize改变
const handleSizeChange = (val: number) => {
    params.pageSize = val
    params.pageNum = 1
    loadEmployees()
}

//table的pageNum改变
const handleCurrentChange = (val: number) => {
    params.pageNum = val
    loadEmployees()
}

const handleKeywordChange = () => {
    params.pageNum = 1
    loadEmployees()
}

const handleDepartmentChange = () => {
    params.pageNum = 1
    loadEmployees()
}

const clearDepartmentFilter = () => {
    params.departmentId = undefined
    router.push('/employee')
    loadEmployees()
}

//删除一条数据
const deleteEmployeeById = (id: number | string | undefined) => {
    if (!id) return
    deleteEmployee(id).then(function (response) {
        const index = tableData.value.findIndex(item => item.id === id)
        if (index !== -1) {
            tableData.value.splice(index, 1)
        }
        ElMessage.success(response.data)
        total.value = total.value - 1
    })
}

const handleSelectionChange = (val: Employee[]) => {
    multipleSelection.value = []
    val.forEach((item) => {
        if (item.id) {
            multipleSelection.value.push(item.id)
        }
    })
}

const handleDeleteAll = async () => {
    if (!userStore.isAdmin) return
    const response = await deleteEmployeesByIds(multipleSelection.value)
    ElMessage.success(response.data)
    multipleSelection.value = []
    loadEmployees()
}

//添加按钮
const addEmployee = () => {
    employeeForm.value = createEmptyEmployee()
    dialogType.value = 'add'
    dialogFormVisible.value = true
}

//编辑按钮
const editEmployee = (val: Employee) => {
    employeeForm.value = { ...val }
    dialogType.value = 'edit'
    dialogFormVisible.value = true
}

const toggleStatus = async (employee: Employee) => {
    if (!userStore.isAdmin) return
    if (!employee.id) return
    const response = await toggleEmployeeStatus(employee.id)
    ElMessage.success(response.data)
    loadEmployees()
}

//新增或者编辑后的保存确认按钮
const saveEmployee = () => {
    dialogFormVisible.value = false
    if (dialogType.value === 'add') {
        addEmployeeApi(employeeForm.value).then(function (response) {
            ElMessage.success(response.data)
            loadEmployees()
        })
    } else if (employeeForm.value.id) {
        updateEmployee(employeeForm.value.id, employeeForm.value).then(function (response) {
            ElMessage.success(response.data)
            loadEmployees()
        })
    }
}
</script>

<style>
.el-table .warning-row {
    --el-table-tr-bg-color: var(--el-color-warning-light-9);
}

.el-table .success-row {
    --el-table-tr-bg-color: var(--el-color-success-light-9);
}
</style>
