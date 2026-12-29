package com.yuanlrc.base.entity.home;

/**
 * 前台用户类型枚举
 * @author wangzihan
 * @date : 2021/1/15 18:29
 */
public enum HomeUserTypeEnum {


    SENDER(0,"寄件人"),
    RECIPIENT(1,"收件人");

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

    HomeUserTypeEnum(Integer code, String name) {
        this.code = code;
        this.name = name;
    }


}
