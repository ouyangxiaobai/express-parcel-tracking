<!DOCTYPE html>
<!-- saved from url=(0055)http://my.sto.cn/Order/Detail?OrderId=ST202101219056726 -->
<html>
<head>
    <title>订单详情</title>
    <script src="/home/js/jquery-1.11.2.js"></script>
    <script src="/home/js/jquery.page.js"></script>
    <script src="/home/js/jquery.cookie.js"></script>
    <script src="/home/js/idangerous.swiper.min.js"></script>
    <script src="/home/js/layer.js"></script>
    <link rel="stylesheet" href="/home/css/layer.css" id="layuicss-skinlayercss">
    <script src="/home/js/baseUtility.js"></script>
    <script src="/home/js/edit.js"></script>
    <link href="/home/css/pager.css" rel="stylesheet">
    <script type="text/javascript">
        // 将 layer 弹窗对象注入到相应的命名空间，以供使用
        addressEditNameSpace.setLayer(layer);
        (function (w) {
            if (!("WebSocket" in w && 2 === w.WebSocket.CLOSING)) {
                var d = document.createElement("div");
                d.className = "browsehappy";
                d.innerHTML =
                    '<div style="width:100%;height:100px;font-size:30px;line-height:100px;text-align:center;background-color:#ee6900;color:#fff;margin-bottom:40px;">\u60a8\u7684\u6d4f\u89c8\u5668\u7248\u672c\u5b9e\u5728\u662f<strong>\u592a\u65e7\u4e86<\strong><a target="_blank" href="https://www.baidu.com/link?url=Z-k_dgvBnkwwMefWJx8Oa3XDCX3vlYffDo9gXrgGdrjvbt5o2YlxK9fXCsBjMMvXptcPtPfScTviYuXj67uXQOGt-GDfyKRDfg0bxZ-p-mq&wd=&eqid=df5151c400006c2f000000055a56cfef" style="background-color:#31b0d5;border-color: #269abc;text-decoration: none;padding: 6px 12px;background-image: none;border: 2px solid transparent;border-radius: 4px;color:#FFEB3B;">\u7acb\u5373\u5347\u7ea7</a></div>';
                var f = function () {
                    var s = document.getElementsByTagName("body")[0];
                    if ("undefined" == typeof (s)) {
                        setTimeout(f, 10)
                    } else {
                        s.insertBefore(d, s.firstChild)
                    }
                };
                f()
            }
        }(window));
    </script>
    <link rel="stylesheet" type="text/css" href="/home/css/common.css">

    <script src="/home/js/html5.js"></script>
</head>
<body>

<#--引入头部和顶部导航栏-->
<#include "../common/header.ftl"/>
<#include "../common/top_nav.ftl"/>

<div class="box" style="min-height:800px;">
    <script src="/home/js/jquery-1.11.2.js"></script>
    <script src="/home/js/layui.js"></script>
    <link href="/home/css/Detail.css" rel="stylesheet">
    <link href="/home/css/style.css" rel="stylesheet">
    <script src="/home/js/jquery-1.12.3.min.js"></script>
    <script src="/home/js/Deatail.js"></script>

    <div class="orderdetailTitle">订单详情&gt;订单编号：${expressMailOrder.waybillNumber}</div>
    <div class="orderdetailline"></div>
    <div class="viewOrderNum" style="min-height:600px">
        <div class="resultBox">
            <div class="resultBoxTop">
                <span class="titleOne">订单编号：${expressMailOrder.waybillNumber}</span>
            </div>
            <div class="resultBox">
                <div class="resultNo">
                    <div class="resultList">
                        <ul id="trackList">
                            <li>
                                <div class="order_bottom_title">物流信息</div>

                                <div class="listInfo" style="display: block;">

                                    <#if buyOffList?size gt 0>
                                        <#list buyOffList as buyOff>
                                            <#if buyOff.status == 0>
                                                <div>${buyOff.buyOffUser.username}
                                                    (${buyOff.buyOffUser.userType.getName()})已揽件
                                                </div>
                                            </#if>
                                        </#list>
                                    </#if>

                                    <#if processRecordsList?size gt 0>
                                        <#list processRecordsList as processRecords>
                                            <#if processRecords.travelPosition == 4>
                                                <div>由${processRecords.receivedBranch.username}
                                                    (${processRecords.receivedBranch.userType.getName()})
                                                    发往${processRecords.nextBranch.username}
                                                    (${processRecords.nextBranch.userType.getName()})
                                                </div>
                                            </#if>

                                            <#if processRecords.travelPosition == 3>
                                                <div>${processRecords.nextBranch.username}
                                                    (${processRecords.nextBranch.userType.getName()})收到快件
                                                </div>
                                            </#if>
                                        </#list>
                                    </#if>

                                    <#if buyOffList?size gt 0>
                                        <#list buyOffList as buyOff>
                                            <#if buyOff.status == 1>
                                                <div>${buyOff.buyOffUser.username}
                                                    (${buyOff.buyOffUser.userType.getName()})收到快件准备派送
                                                </div>
                                            </#if>
                                        </#list>
                                    </#if>

                                    <#if buyOffList?size gt 0>
                                        <#list buyOffList as buyOff>
                                            <#if buyOff.status == 2>
                                                <div>${buyOff.buyOffUser.username}
                                                    (${buyOff.buyOffUser.userType.getName()})进行派送
                                                    联系方式:${buyOff.buyOffUser.mobile!""}
                                                </div>
                                            </#if>
                                        </#list>
                                    </#if>

                                    <#if buyOffList?size gt 0>
                                        <#list buyOffList as buyOff>
                                            <#if buyOff.status == 3>
                                                <div>${buyOff.buyOffUser.username}
                                                    (${buyOff.buyOffUser.userType.getName()})派送完成
                                                    ${buyOff.buyOffExpressMailOrder.waybillNumber}订单已签收
                                                    联系方式:${buyOff.buyOffUser.mobile!""}
                                                </div>
                                            </#if>
                                        </#list>
                                    </#if>

                                    <#if buyOffList?? && processRecordsList??>
                                    <#else >
                                        <div class="listInfo" style="display: block;">
                                            <div>当前订单还没有物流信息</div>
                                        </div>
                                    </#if>

                                </div>
                            </li>
                        </ul>
                        <div class="orderdetail_bottom_messge" style="overflow: hidden;">
                            <div class="order_bottom_title">订单信息</div>
                            <div style="width:50%;float:left;">
                                <div class="order_bottom_contont">
                                    寄件人信息：
                                    <br>
                                    &nbsp;&nbsp;&nbsp;&nbsp;<span class="addresColor">
                                        寄件人地址：${expressMailOrder.sendFullAddress}
                                        ${expressMailOrder.sendAddress}
                                    </span>
                                    <br>
                                    &nbsp;&nbsp;&nbsp;&nbsp;<span
                                            class="addresColor">寄件人姓名：${expressMailOrder.senderName}</span>
                                    <br>
                                    &nbsp;&nbsp;&nbsp;&nbsp;<span
                                            class="addresColor">
                                        寄件人手机号：${expressMailOrder.senderMobile!""}
                                    </span>
                                    <br>
                                    &nbsp;&nbsp;&nbsp;&nbsp;<span
                                            class="addresColor">
                                    寄件人座机号：${expressMailOrder.senderLandlineNumber!""}
                                    </span>
                                </div>
                                <div class="order_bottom_contont">
                                    收件人信息：
                                    <br>
                                    &nbsp;&nbsp;&nbsp;&nbsp;<span class="addresColor">
                                        收件人地址：${expressMailOrder.recipientsFullAddress}
                                        ${expressMailOrder.recipientsAddress}
                                    </span>
                                    <br>
                                    &nbsp;&nbsp;&nbsp;&nbsp;<span
                                            class="addresColor">收件人姓名：${expressMailOrder.recipientsName}</span>
                                    <br>
                                    &nbsp;&nbsp;&nbsp;&nbsp;<span class="addresColor">
                                        收件人手机号：${expressMailOrder.recipientsMobile!""}
                                    </span>
                                    <br>
                                    &nbsp;&nbsp;&nbsp;&nbsp;<span class="addresColor">
                                    收件人座机号:${expressMailOrder.recipientsLandlineNumber!""}
                                    </span>

                                </div>
                            </div>
                            <div class="order_bottom_contont_right">
                                <div class="order_bottom_contont">下单时间：${expressMailOrder.createTime}</div>
                                <div class="order_bottom_contont">物品类型：${expressMailOrder.itemType}</div>
                                <div class="order_bottom_contont">备注：${expressMailOrder.remark!""}</div>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="content_buttom">

        </div>

    </div>
</div>


<#--尾部-->
<#include "../common/footer.ftl"/>
</body>
</html>
