package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.OrderItemDao;
import cn.edu.neusoft.mall.entity.OrderItem;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class OrderItemDaoImpl implements OrderItemDao {
    private RowMapper<OrderItem> rowMapper = new RowMapper<OrderItem>() {
        @Override
        public OrderItem mapRow(ResultSet rs, int rowNum) throws SQLException {
            OrderItem row = new OrderItem();
            row.setId(rs.getString("id"));
            row.setOrderId(rs.getString("order_id"));
            row.setGameId(rs.getString("game_id"));
            row.setCount(rs.getInt("count"));
            return row;
        }
    };
    @Override
    public List<OrderItem> selectList(String orderId) {
        String sql="SELECT id,order_id,game_id,count FROM order_item WHERE (order_id = ?)";
        try {
            return JDBCTemplate.query(sql, rowMapper, new Object[]{orderId});
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public int insert(OrderItem orderItem) {
        String sql = "INSERT INTO order_item ( id, order_id, game_id, count ) VALUES ( ?, ?, ?, ? )";
        return JDBCTemplate.update(sql, orderItem.getId(), orderItem.getOrderId(), orderItem.getGameId(), orderItem.getCount());
    }
}
