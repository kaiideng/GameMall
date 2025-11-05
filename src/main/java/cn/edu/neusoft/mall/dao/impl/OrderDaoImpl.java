package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.OrderDao;
import cn.edu.neusoft.mall.entity.Order;

import java.sql.ResultSet;
import java.sql.SQLException;

public class OrderDaoImpl implements OrderDao {
    private RowMapper<Order> rowMapper = new RowMapper<Order>() {
        @Override
        public Order mapRow(ResultSet rs, int rowNum) throws SQLException {
            Order row = new Order();
            row.setId(rs.getString("id"));
            row.setCreateAt(rs.getTimestamp("create_at"));
            row.setTotalPrice(rs.getBigDecimal("total_price").doubleValue());
            row.setUserId(rs.getString("user_id"));
            row.setTotalCount(rs.getInt("total_count"));
            row.setState(rs.getInt("state"));
            row.setAddress(rs.getString("address"));
            return row;
        }
    };

    @Override
    public PageInfo<Order> selectList(String userId, Integer page) {
        String sql="select * from `order` where user_id = ? order by create_at desc";
        try {
            return JDBCTemplate.getPage(sql, rowMapper, new Object[]{userId},page);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public int insert(Order order) {
        String sql="insert into `order` (id, create_at, user_id, total_price, total_count, state, address) values (?,?,?,?,?,?,?)";
        return JDBCTemplate.update(sql, order.getId(), order.getCreateAt(), order.getUserId(), order.getTotalPrice(), order.getTotalCount(), order.getState(), order.getAddress());
    }

    @Override
    public Order selectByPrimaryKey(String id) throws Exception {
        String sql="select id, create_at, user_id, total_price, total_count, state, address from `order` where id = ?";
        return JDBCTemplate.queryForObject(sql,rowMapper, id);
    }

    @Override
    public int updateById(Order row) {
        return 0;
    }
    @Override
    public int updateOrderStatus(String orderId, int status) {
        String sql = "UPDATE `order` SET state = ? WHERE id = ?";
        return JDBCTemplate.update(sql, status, orderId);
    }
}
