package com.yuanlrc.base.entity.common;

/**
 * 订单流程记录状态静态变量
 */
public  class ExpressMailOrderStatus {

    public static final int HAVEORDER = 0;  //已下单
    public static final int TO_COMPLETE_THE_GOODS = 1;  //网点完成收货
    public static final int THEGOODS = 2;   //运输中
    public static final int INTRANSIT = 3;  //运输已完成
    public static final int COMPLETED = 4;  //运输未完成
    public static final int INTHEDELIVERY = 5;  //送货中
    public static final int SIGNFOR = 6;    //签收


}
