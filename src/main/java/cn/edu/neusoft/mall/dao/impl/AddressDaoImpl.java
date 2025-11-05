package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.AddressDao;
import cn.edu.neusoft.mall.entity.Address;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.UUID;

public class AddressDaoImpl implements AddressDao {
    private RowMapper<Address> rowMapper = new RowMapper<Address>() {
        @Override
        public Address mapRow(ResultSet rs, int rowNum) throws SQLException {
            Address row = new Address();
            row.setId(rs.getString("id"));
            row.setUserId(rs.getString("user_id"));
            row.setProvince(rs.getString("province"));
            row.setCity(rs.getString("city"));
            row.setDistrict(rs.getString("district"));
            row.setDetailAddress(rs.getString("detail_address"));
            return row;
        }
    };


    @Override
    public PageInfo<Address> selectList(Integer page, String user) {
        try {
            String sql = "select id,user_id,province,city,district,detail_address from address where user_id = ?";
            return JDBCTemplate.getPage(sql, rowMapper, new Object[]{user}, page);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new PageInfo<Address>();
    }
    @Override
    public List<Address> selectListById(String user) {
        String sql = "select id,user_id,province,city,district,detail_address from address where user_id = ?";
        return JDBCTemplate.query(sql, rowMapper,user);
    }
    @Override
    public int insert(Address address) {
        String sql = "INSERT INTO address (id, user_id, province, " +
                "city, district, detail_address ) VALUES ( ?, ?, ?, ?, ?, ? )";
        try {
            return JDBCTemplate.update(sql, UUID.randomUUID().toString(), address.getUserId(),
                    address.getProvince(), address.getCity(), address.getDistrict(),
                    address.getDetailAddress());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int update(Address address) {
        String sql = "UPDATE address SET " +
                "user_id = ?, " +
                "province = ?, " +
                "city = ?, " +
                "district = ?, " +
                "detail_address = ? " +
                "WHERE id = ?";
        try {
            return JDBCTemplate.update(sql,
                    address.getUserId(),
                    address.getProvince(),
                    address.getCity(),
                    address.getDistrict(),
                    address.getDetailAddress(),
                    address.getId()); // 使用ID作为更新条件
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int delete(String id) {
        String sql = "DELETE FROM address WHERE id = ?";
        try {
            return JDBCTemplate.update(sql, id);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }
}
