
package cn.edu.neusoft.mall.service.impl;
import cn.edu.neusoft.framework.db.PageInfo;
import cn.edu.neusoft.mall.dao.AddressDao;
import cn.edu.neusoft.mall.dao.impl.AddressDaoImpl;
import cn.edu.neusoft.mall.entity.Address;
import cn.edu.neusoft.mall.service.AddressService;

import java.util.List;

public class AddressServiceImpl implements AddressService {
    AddressDao addressDao=new AddressDaoImpl();

    @Override
    public PageInfo<Address> getAddressList(Integer page, String user) {
        return addressDao.selectList(page, user);
    }
    @Override
    public List<Address> getAddressListById(String user) {
        return addressDao.selectListById(user);
    }

    @Override
    public int insertAddress(Address address) {
        // 可以在这里添加额外的业务逻辑验证
        if (address == null || address.getUserId() == null || address.getUserId().isEmpty()) {
            return 0; // 如果地址或用户ID为空，返回失败
        }
        return addressDao.insert(address);
    }

    @Override
    public int updateAddress(Address address) {
        // 验证地址信息是否完整
        if (address == null || address.getId() == null || address.getId().isEmpty()) {
            return 0; // 如果地址ID为空，返回失败
        }
        return addressDao.update(address);
    }

    @Override
    public int deleteAddress(String id) {
        // 验证地址ID是否为空
        if (id == null || id.isEmpty()) {
            return 0; // 如果地址ID为空，返回失败
        }
        return addressDao.delete(id);
    }
}
