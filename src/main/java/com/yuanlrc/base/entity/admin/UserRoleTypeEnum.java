package com.yuanlrc.base.entity.admin;

/**
 * 后台用户角色类型枚举
 * @date : 2021/1/15 18:15
 */
public enum UserRoleTypeEnum {

    ADMIN(0,"管理员"),
    BRANCHES(1,"网点"),
    TRANSPORT(2,"运输点"),
    COURIER(3,"快递员");

    private Integer code;
    private String name;

    public Integer getCode() {
        return code;
    }

    public void setCode(Integer code) {
        this.code = code;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    UserRoleTypeEnum(Integer code, String name) {
        this.code = code;
        this.name = name;
    }


}
