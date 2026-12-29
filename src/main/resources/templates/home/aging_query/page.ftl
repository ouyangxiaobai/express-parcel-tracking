<!DOCTYPE html>
<!-- saved from url=(0028)http://my.sto.cn/Price/Index -->
<html>
<head>

    <title>报价时效查询</title>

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
    <link href="/home/css/WdatePicker.css" rel="stylesheet" type="text/css">
</head>
<body>

<#--引入头部和顶部导航栏-->
<#include "../common/header.ftl"/>
<#include "../common/top_nav.ftl"/>

<div class="box" style="min-height:800px;">

    <link href="/home/css/Price.css" rel="stylesheet">
    <script src="/home/js/WdatePicker.js"></script>
    <link href="/home/css/city-picker.css" rel="stylesheet">
    <script src="/home/js/city-picker.data.js"></script>
    <script src="/home/js/city-picker.js"></script>
    <script src="/home/js/price.js"></script>

    <div class="viewPrice">
        <div class="priceSearch">
            <img src="/home/images/search.png" alt="搜索">
            <span>报价时效查询</span>
        </div>
        <div class="priceInputBox">
            <div class="sendAddress">
                <label>始发地：</label>
                <input id="startCity" class="addressChoose city-picker-input" readonly="readonly" type="text"
                       data-toggle="city-picker"
                       placeholder="请选择省市区">
            </div>
            <div class="sendAddress">
                <label>目的地：</label>
                <input id="endCity" class="addressChoose city-picker-input" readonly="readonly" type="text"
                       data-toggle="city-picker"
                       placeholder="请选择省市区">
            </div>
            <div class="weightBox">
                <label>物品重量：</label>
                <input class="weight" id="Weight" type="text"
                       onkeyup="value=value.replace(/[^\d]/g,'').replace(/^0{1,}/g,'')"
                       maxlength="6">
                <span>公斤</span>
            </div>


            <div class="submitBox">
                <input type="button" alt="提交按钮" id="PriceBtn" class="submitBtn" value="查询">
            </div>

            <div class="pricemessage">
                <table cellspacing="0" cellpadding="0">
                    <thead>
                    <tr>
                        <td class="priceHead" style="text-align: center">预计到达时间</td>
                        <td class="priceHead" style="text-align: center">预估参考价格</td>
                    </tr>
                    </thead>
                    <tbody>

                    <tr id="replaceTr">
                        <td class="priceHead">
                            <input type="text"
                                   style="border:none;text-align:center;padding-top:10px;font-size:16px;font-weight:bold;"
                                   id="Time" value="">
                        </td>
                        <td class="priceHead">
                            <input type="text"
                                   style="border:none;text-align:center;padding-top:10px;font-size:16px;font-weight:bold;"
                                   id="Price" value="">
                        </td>
                    </tr>

                    </tbody>
                </table>
            </div>

        </div>
    </div>


</div>

<#--尾部-->
<#include "../common/footer.ftl"/>

<div lang="zh-cn" style="position: absolute; z-index: 100004; display: none; top: 433px; left: 590.656px;"></div>

</body>
</html>
