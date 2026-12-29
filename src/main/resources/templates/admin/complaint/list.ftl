<!DOCTYPE html>
<html lang="zh">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, branchApplyFor-scalable=no"/>
    <title>${siteName!""}|投诉管理-${title!""}</title>
<#include "../common/header.ftl"/>
    <style>
        td {
            vertical-align: middle;
        }
    </style>
</head>
<#setting datetime_format="yyyy-MM-dd"/>
<body>
<div class="lyear-layout-web">
    <div class="lyear-layout-container">
        <!--左侧导航-->
        <aside class="lyear-layout-sidebar">

            <!-- logo -->
            <div id="logo" class="sidebar-header">
                <a href="/system/index">
                    <img src="/admin/images/logo-sidebar.png" title="${siteName!""}" alt="${siteName!""}"/></a>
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
                                <form class="pull-right search-bar" method="get" action="list" role="form">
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
                                        <input type="text" class="form-control" value="${waybillNumber!""}"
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
                                            <th>姓名</th>
                                            <th>联系方式</th>
                                            <th>身份</th>
                                            <th>投诉内容</th>
                                            <th>投诉时间</th>
                                            <th>投诉状态</th>
                                            <th>操作</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <#if pageBean.content?size gt 0>
                                            <#list pageBean.content as complaint>
                                            <tr>
                                                <td style="vertical-align:middle;">${complaint.waybillNumber}</td>
                                                <td style="vertical-align:middle;">${complaint.name}</td>
                                                <td style="vertical-align:middle;">${complaint.mobile}</td>
                                                <td style="vertical-align:middle;">${complaint.getHomeUserType().getName()}</td>
                                                <td style="vertical-align:middle;">${complaint.content}</td>
                                                <td style="vertical-align:middle;">
                                                    <font class="text-success">${complaint.createTime}</font>
                                                </td>
                                                <td style="vertical-align:middle;">
                                                    <#if complaint.status == 0>
                                                        <font class="text-success">未受理</font>
                                                    <#elseif complaint.status == 1>
                                                        <font class="text-info">已处理</font>
                                                    </#if>
                                                </td>
                                                <td style="vertical-align:middle;width: 220px">
                                                    <button class="btn btn-label btn-primary" onclick="accepted(${complaint.id})"
                                                    <#if complaint.status == 1>disabled</#if>>
                                                        <label>
                                                            <i class="mdi mdi-checkbox-marked-circle-outline"></i>
                                                        </label> 受理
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
                                        <li><a href="list?waybillNumber=${waybillNumber!""}&currentPage=1">«</a></li>
                                    </#if>
                                    <#list pageBean.currentShowPage as showPage>
                                        <#if pageBean.currentPage == showPage>
                                            <li class="active"><span>${showPage}</span></li>
                                        <#else>
                                            <li>
                                                <a href="list?waybillNumber=${waybillNumber!""}&currentPage=${showPage}">${showPage}</a>
                                            </li>
                                        </#if>
                                    </#list>
                                    <#if pageBean.currentPage == pageBean.totalPage>
                                        <li class="disabled"><span>»</span></li>
                                    <#else>
                                        <li>
                                            <a href="list?waybillNumber=${waybillNumber!""}&currentPage=${pageBean.totalPage}">»</a>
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
<#include "../common/footer.ftl"/>
<script type="text/javascript" src="/admin/js/perfect-scrollbar.min.js"></script>
<script type="text/javascript" src="/admin/js/main.min.js"></script>
<script type="text/javascript">
    $(document).ready(function () {

    });


    //受理投诉
    function accepted(id) {
        $.ajax({
            url: "/admin/complaint/accepted",
            type: "POST",
            data: {id: id},
            dataType:"json",
            success: function (data) {
                if (data.code == 0) {
                    showSuccessMsg('受理成功!', function () {
                        window.location.reload()
                    })
                } else {
                    showErrorMsg(data.msg);
                }
            },
            error: function () {
                alert('网络错误!');
            }
        });
    }



</script>
</body>
</html>