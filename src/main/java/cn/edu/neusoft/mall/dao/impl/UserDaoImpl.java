package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.UserDao;
import cn.edu.neusoft.mall.entity.User;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

public class UserDaoImpl implements UserDao {
    private RowMapper<User> rowMapper=new RowMapper<User>(){
        @Override
        public User mapRow(ResultSet rs, int rowNum) throws SQLException {
            User user=new User();
            user.setId(rs.getString("id"));
            user.setCreateAt(rs.getDate("create_at"));
            user.setNumber(rs.getString("number"));
            user.setPasswordSecret(rs.getString("password_secret"));
            user.setEmail(rs.getNString("email"));
            user.setNickname(rs.getString("nickname"));
            user.setAvatar(rs.getString("avatar"));
            user.setPhone(rs.getString("phone"));
            user.setIsSuperAdmin(rs.getBoolean("is_super_admin"));
            user.setSex(rs.getInt("sex"));
            return user;
        }
    };
    @Override
    public User selectUserByName(String userName) {
        String sql = "select * from user where number=?";
        List<User> users = JDBCTemplate.query(sql, rowMapper, new Object[]{userName});
        if (users.size() > 0) {
            return users.get(0);
        } else {
            return null;
        }
    }
    @Override
    public int insert(User row) {
        String sql="INSERT INTO user(id, create_at, number, password_secret, email, nickname, avatar, phone, is_super_admin, sex) VALUES (?,?,?,?,?,?,?,?,?,?)";
        return JDBCTemplate.update(sql,row.getId(),new Date(),row.getNumber(),row.getPasswordSecret(),row.getEmail(),row.getNickname(),row.getAvatar(),row.getPhone(),row.getIsSuperAdmin(),row.getSex());
    }
}
