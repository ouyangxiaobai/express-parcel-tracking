package com.yuanlrc.base.entity.home;

/**
 * 网点申请类型枚举
 * @author wangzihan
 * @date : 2021/1/15 17:52
 */
public enum BranchTypeEnum {

    INDEPENDENT(0,"独立网点"),
    CONTRACTED(1,"承包区网点");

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

    BranchTypeEnum(Integer code, String name) {
        this.code = code;
        this.name = name;
    }


}
