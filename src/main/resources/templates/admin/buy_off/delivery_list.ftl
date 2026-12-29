<!DOCTYPE html>
<html lang="zh">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no"/>
    <title>${siteName!""}|快递管理-${title!""}</title>
    <#include "../common/header.ftl"/>
    <style>
        td {
            vertical-align: middle;
        }
    </style>
    <link rel="stylesheet" href="/admin/bootstrap-select/dist/css/bootstrap-select.min.css">
</head>

<body>
<div class="lyear-layout-web">
    <div class="lyear-layout-container">
        <!--左侧导航-->
        <aside class="lyear-layout-sidebar">

            <!-- logo -->
            <div id="logo" class="sidebar-header">
                <a href="/system/index"><img src="/admin/images/logo-sidebar.png" title="${siteName!""}"
                                             alt="${siteName!""}"/></a>
            </div>
            <div class="lyear-layout-sidebar-scroll">
                <#include "../common/left-menu.ftl"/>
            </div>

        </aside>
        <!--End 左侧导航-->

        <#include "../common/header-menu.ftl"/>

        <!--页面主要内容-->
        <main class="lyear-layout-content">

            <div class="container-fluid">

                <div class="row">
                    <div class="col-lg-12">
                        <div class="card">
                            <div class="card-toolbar clearfix">
                                <form class="pull-right search-bar" method="get" action="deliveryList" role="form">
                                    <div class="input-group">
                                        <div class="input-group-btn">
                                            <button class="btn btn-default dropdown-toggle" id="search-btn"
                                                    data-toggle="dropdown" type="button" aria-haspopup="true"
                                                    aria-expanded="false">
                                                订单编号 <span class="caret"></span>
                                            </button>
                                            <ul class="dropdown-menu">
                                                <li><a tabindex="-1" href="javascript:void(0)"
                                                       data-field="title">订单编号</a></li>
                                            </ul>
                                        </div>
                                        <input type="text" style="" class="form-control" value="${waybillNumber!""}"
                                               name="waybillNumber"
                                               placeholder="请输入订单编号">
                                        <span class="input-group-btn">
                                            <button class="btn btn-primary" type="submit">搜索</button>
                                        </span>
                                    </div>
                                </form>
                                <#include "../common/third-menu.ftl"/>
                            </div>
                            <div class="card-body">

                                <div class="table-responsive">
                                    <table class="table table-bordered">
                                        <thead>
                                        <tr>
                                            <th>订单编号</th>
                                            <th>寄件人联系方式</th>
                                            <th>寄件人地址</th>
                                            <th>付款方式</th>
                                            <th>下单时间</th>
                                            <th>操作</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <#if pageBean.content?size gt 0>
                                            <#list pageBean.content as buyOff>
                                                <tr>
                                                    <td style="vertical-align:middle;">${buyOff.buyOffExpressMailOrder.waybillNumber}</td>
                                                    <td style="vertical-align:middle;">
                                                        <#if buyOff.buyOffExpressMailOrder.senderMobile??>
                                                            手机:${buyOff.buyOffExpressMailOrder.senderMobile}
                                                        </#if>
                                                        <#if buyOff.buyOffExpressMailOrder.senderLandlineNumber??>
                                                            <#if buyOff.buyOffExpressMailOrder.senderLandlineNumber?length  gt 0>
                                                            座机:${buyOff.buyOffExpressMailOrder.senderLandlineNumber}
                                                            </#if>
                                                        </#if>
                                                    </td>
                                                    <td style="vertical-align:middle;">
                                                        ${buyOff.buyOffExpressMailOrder.sendFullAddress}
                                                        ${buyOff.buyOffExpressMailOrder.sendAddress}
                                                    </td>
                                                    <td style="vertical-align:middle;">
                                                        ${buyOff.buyOffExpressMailOrder.paymentMethod.getName()}
                                                    </td>
                                                    <td style="vertical-align:middle;" style="vertical-align:middle;">
                                                        <font
                                                                class="text-success">${buyOff.buyOffExpressMailOrder.createTime}</font>
                                                    </td>
                                                    <td style="vertical-align:middle;">
                                                        <button class="btn btn-w-md btn-round btn-primary"
                                                                onclick="specifyTheDelivery(this)"
                                                                data-id="${buyOff.id}">指定派送
                                                        </button>
                                                    </td>
                                                </tr>
                                            </#list>
                                        <#else>
                                            <tr align="center">
                                                <td colspan="9">这里空空如也！</td>
                                            </tr>
                                        </#if>
                                        </tbody>
                                    </table>
                                </div>
                                <#if pageBean.total gt 0>
                                    <ul class="pagination ">
                                        <#if pageBean.currentPage == 1>
                                            <li class="disabled"><span>«</span></li>
                                        <#else>
                                            <li><a href="deliveryList?waybillNumber=${waybillNumber!""}&currentPage=1">«</a>
                                            </li>
                                        </#if>
                                        <#list pageBean.currentShowPage as showPage>
                                            <#if pageBean.currentPage == showPage>
                                                <li class="active"><span>${showPage}</span></li>
                                            <#else>
                                                <li>
                                                    <a href="deliveryList?waybillNumber=${waybillNumber!""}&currentPage=${showPage}">${showPage}</a>
                                                </li>
                                            </#if>
                                        </#list>
                                        <#if pageBean.currentPage == pageBean.totalPage>
                                            <li class="disabled"><span>»</span></li>
                                        <#else>
                                            <li>
                                                <a href="deliveryList?waybillNumber=${waybillNumber!""}&currentPage=${pageBean.totalPage}">»</a>
                                            </li>
                                        </#if>
                                        <li><span>共${pageBean.totalPage}页,${pageBean.total}条数据</span></li>
                                    </ul>
                                </#if>
                            </div>
                        </div>
                    </div>

                </div>

            </div>

        </main>
        <!--End 页面主要内容-->
    </div>
</div>

<#--发出货物模态框-->
<div class="modal fade" id="specifyTheDeliveryModel" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="exampleModalLabel">派送</h4>
            </div>
            <div class="modal-body">
                <form>
                    <div class="form-group">
                        <label for="message-text" class="control-label">指定快递员</label>
                        <select name="users" id="users" class="form-control selectpicker" data-live-search="true"
                                id="otherServicesIemsSelect">
                            <#list users as user>
                                <option value="${user.id}">
                                    ${user.userType.getName()}|${user.username}
                                </option>
                            </#list>
                        </select>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" data-dismiss="modal">关闭</button>
                <button type="button" id="specifyTheDeliveryBtn" class="btn btn-primary">发出货物</button>
            </div>
        </div>
    </div>
</div>

<#include "../common/footer.ftl"/>
<script type="text/javascript" src="/admin/bootstrap-select/js/bootstrap-select.js"></script>
<script type="text/javascript" src="/admin/bootstrap-select/js/i18n/defaults-zh_CN.js"></script>
<script type="text/javascript" src="/admin/js/perfect-scrollbar.min.js"></script>
<script type="text/javascript" src="/admin/js/main.min.js"></script>
<script type="text/javascript">


    function specifyTheDelivery(t) {
        $("#specifyTheDeliveryModel").modal("show");
        $("#specifyTheDeliveryBtn").attr("data-key", $(t).attr("data-id"));
    }

    $("#specifyTheDeliveryBtn").click(function () {
        let id = $(this).attr("data-key");
        let userId = $("#users").val();
        if (userId == null){
            showErrorMsg("请选择快递员");
            return
        }
        $.ajax({
            url: '/admin/buyOff/specifyTheDelivery',
            type: 'POST',
            data: {
                id: id,
                userId: userId
            },
            dataType: 'json',
            success: function (data) {
                if (data.code == 0) {
                    showSuccessMsg("快递订单指定快递员完成!", function () {
                        $("#specifyTheDeliveryModel").modal("hide");
                        $("[data-id = " + id + "]").parents("tr").remove();
                    })
                } else {
                    showErrorMsg(data.msg);
                }
            },
            error: function (data) {
                alert('网络错误!');
            }
        });
    })




</script>
</body>
</html>