package cn.edu.neusoft.mall.dao;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.mall.entity.Address;

import java.util.List;


public interface AddressDao {
    PageInfo<Address> selectList(Integer page, String user);
    public List<Address> selectListById(String user);
    int insert(Address address);
    public int update(Address address);
    public int delete(String id);

}
