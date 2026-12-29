package com.yuanlrc.base.dao.home;

import com.yuanlrc.base.entity.home.HomeUser;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * 前台用户数据库处理层
 * @author wangzihan
 * @date : 2021/1/18 13:22
 */
@Repository
public interface HomeUserDao extends JpaRepository<HomeUser, Long> {

    /**
     * 通过用户名查找
     * @param name
     * @return
     */
    HomeUser findByName(String name);

    /**
     * 通过手机号查找
     * @param mobile
     * @return
     */
    HomeUser findByMobile(String mobile);

    /**
     * 通过id查找
     * @param id
     * @return
     */
    @Query("select hu from HomeUser hu where id = :id")
    HomeUser find(@Param("id")Long id);


}
