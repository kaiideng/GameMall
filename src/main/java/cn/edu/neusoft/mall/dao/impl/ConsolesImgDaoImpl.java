package cn.edu.neusoft.mall.dao.impl;

import cn.edu.neusoft.framework.db.JDBCTemplate;
import cn.edu.neusoft.framework.db.RowMapper;
import cn.edu.neusoft.mall.dao.ConsolesImgDao;
import cn.edu.neusoft.mall.entity.ConsolesImg;
import cn.edu.neusoft.mall.entity.GameConsoles;

import java.sql.ResultSet;
import java.sql.SQLException;

public class ConsolesImgDaoImpl implements ConsolesImgDao {
    private final RowMapper<ConsolesImg> rowMapper = new RowMapper<ConsolesImg>() {
        @Override
        public ConsolesImg mapRow(ResultSet rs, int rowNum) throws SQLException {
            ConsolesImg games = new ConsolesImg();
            games.setId(rs.getString("id"));
            games.setConsoles(rs.getString("consoles"));
            games.setImg(rs.getString("img"));
            games.setImg2(rs.getString("img2"));
            games.setImg3(rs.getString("img3"));
            return games;
        }
    };
    @Override
    public ConsolesImg getConsolesImgById(String Id) throws Exception {
        return JDBCTemplate.queryForObject("select * from consoles_img where id = ?", rowMapper, Id);
    }
}
