/*
 * 项目名称：申通快递官网-会员中心
 * 创建人：mengzhufeng
 * 创建时间：2017-06-19
 * 项目说明：用于申通快递官网会员中心订单详情确认收货

 * 修改时间：
 * 修改内容：
 * 修改人：
 * */
var printindex = 0;
$(function () {
 
  

    //点击确认收货
    $("#ConfirmReceipt").click(function () {
        //var blSign = $("#hiddenBlSign").val();
        var orderId = $("#hiddenOrderId").val();
        var blSign =0;
        //判断是否签收，默认0未签收，1是签收
        if(blSign==1)
        {
            layer.msg("您的订单已确认收货。");
            return false;
        }
        else
        {
            $.ajax({
                data: {
                    BlSign: blSign,
                    OrderId:orderId
                },
                url: '/Order/ConfirmReceipt',
                type: "POST",
                dataType: "json",
                success: function (result) {
                    if (result.Status)
                    {
                        layer.msg("确认收货成功。");
                        window.location.reload();
                    }
                    else
                    {
                        layer.msg(result.StatusMessage);
                    }
                },
                error: function (result) {
                    layer.msg("确认收货异常："+result.StatusMessage);
                }
            });
        }
    });
});
function close() {
    layer.close(printindex);
    var msgindex = layer.confirm('提交打印任务成功', {
        btn: ['确定'] //按钮
    }, function () {
        layer.close(msgindex);
    });
}
function AgainOrder(Id) {
    layer.confirm('您确定再来一单吗？', {
        btn: ['确定', '取消']
    }, function () {
        $.ajax({
            data: {
                orderId: Id
            },
            url: "/Order/AgainAddOrder",
            type: "POST",
            dataType: "json",
            success: function (result) {
                if (result.Status) {
                    layer.msg('下单成功');
                    //     $('.popupHe2').css({ display: 'none' });
                    // 刷新当前页面
                    setTimeout(function () {  //使用  setTimeout（）方法设定定时1000毫秒
                        window.location = "/Order/List";
                    }, 1000);

                } else {
                    layer.msg(result.StatusMessage);
                    //  $('#memo').val('');
                }
            },
        });   // end ajax

    })
}

function ordeeprint()
{
    var orderIds = $("#hiddenOrderId").val();
    if (orderIds == "") {
        layer.msg('订单号不能为空');
        return false;
    }
 
      printindex = layer.open({
          title: '打印预览',
          type: 2,
          area: ['600px', '520px'],
          skin: 'layui-layer-rim', //加上边框
          content: ['/Order/PrintView?orderIds=' + orderIds, 'yes']
      });
}