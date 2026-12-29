package com.yuanlrc.base.entity.home;

/**
 * 网点申请状态枚举
 * @author wangzihan
 * @date : 2021/1/15 17:58
 */
public enum BranchApplyForStatusEnum {

    THROUGH(0,"已通过"),
    VERIFYTHE(1,"待验证"),
    NOTTHROUGH(2,"未通过");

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

    BranchApplyForStatusEnum(Integer code, String name) {
        this.code = code;
        this.name = name;
    }


}
