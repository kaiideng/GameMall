package cn.edu.neusoft.mall.service;

import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.mall.entity.Address;

import java.util.List;

public interface AddressService {
    public PageInfo<Address> getAddressList(Integer page, String user);
    public List<Address> getAddressListById(String user);
    public int insertAddress(Address address);
    public int updateAddress(Address address);
    public int deleteAddress(String id);
}
