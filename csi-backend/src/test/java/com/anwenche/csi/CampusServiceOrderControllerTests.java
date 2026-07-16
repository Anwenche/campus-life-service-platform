package com.anwenche.csi;

// 修正1：若Result包路径不对，替换为项目真实Result路径
import com.anwenche.csi.common.result.Result;
import com.anwenche.csi.entity.CampusServiceOrder;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

// 修正2：完整导入请求、匹配静态方法，解决content找不到
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
public class CampusServiceOrderControllerTests {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    private final CampusServiceOrder testOrder;

    public CampusServiceOrderControllerTests() {
        testOrder = new CampusServiceOrder();
        // 修正3：字符串转Long，匹配实体参数类型
        testOrder.setUserId(10001L);
        testOrder.setServiceId(30002L);
        testOrder.setOrderNo("TEST_ORDER_20260716");
        testOrder.setTotalAmount(36.50);
        testOrder.setOrderStatus(0);
    }

    /**
     * 根据ID查询订单测试
     */
    @Test
    void testQueryOrderById() throws Exception {
        mockMvc.perform(get("/order/info/1")
                        .contentType(MediaType.APPLICATION_JSON))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(200))
                .andExpect(jsonPath("$.msg").exists())
                .andExpect(jsonPath("$.data").exists())
                .andExpect(jsonPath("$.data.id").exists())
                .andExpect(jsonPath("$.data.userId").exists())
                .andExpect(jsonPath("$.data.orderNo").exists())
                .andExpect(jsonPath("$.data.totalAmount").exists())
                .andExpect(jsonPath("$.data.orderStatus").exists());
    }

    /**
     * 创建订单成功测试
     */
    @Test
    void testCreateOrderSuccess() throws Exception {
        String requestBody = objectMapper.writeValueAsString(testOrder);
        mockMvc.perform(post("/order/create")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(requestBody))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(200))
                .andExpect(jsonPath("$.msg").value("订单创建成功"))
                .andExpect(jsonPath("$.data.orderNo").value("TEST_ORDER_20260716"));
    }
}