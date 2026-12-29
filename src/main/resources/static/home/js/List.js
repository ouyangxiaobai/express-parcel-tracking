/*
 * 项目名称：申通快递官网-会员中心
 * 创建人：mengzhufeng
 * 创建时间：2017-05-19
 * 项目说明：用于申通快递官网会员中心订单列表

 * 修改时间：
 * 修改内容：
 * 修改人：
 * */
var state = 1;
var cancel = "";
var orders = [];
var printindex = 0;
$(function () {

    //初始化页面
    IndexByPage(1);

    //点击查询按钮,根据订单状态、订单编号进行查询
    $(".orderSearchBtn").click(function () {

    })

    /* tab 标题切换 */
    $('.all').on('click', function () {
        $(".left ul li").removeClass("on");
        $(this).addClass("on");
        state = 1;  //查询寄出全部
        IndexByPage(1);
    });

    $('.cancel').on('click', function () {
        $(".left ul li").removeClass("on");
        $(this).addClass("on");
        state = 2;  //查询寄出已下单
        IndexByPage(1);
    });

    $('.hand').on('click', function () {
        $(".left ul li").removeClass("on");
        $(this).addClass("on");
        state = 3;  //查询寄出处理中
        IndexByPage(1);
    });

    $('.finish').on('click', function () {
        $(".left ul li").removeClass("on");
        $(this).addClass("on");
        state = 4;  //查询已完成
        IndexByPage(1);
    });

    $('.signForLi').on('click', function () {
        $(".left ul li").removeClass("on");
        $(this).addClass("on");
        state = 5;  //查询签收全部
        IndexByPage(1);
    });

    $('.toSignForItLi').on('click', function () {
        $(".left ul li").removeClass("on");
        $(this).addClass("on");
        state = 6;  //查询待签收
        IndexByPage(1);
    });

    $('.haveBeenSignedLi').on('click', function () {
        $(".left ul li").removeClass("on");
        $(this).addClass("on");
        state = 7;//查询已签收
        IndexByPage(1);
    });



    $(".orderSearchBtn").click(function () {
        var orderId = $("#orderId").val();
        if (orderId.length <= 0 || orderId == "" || orderId == undefined) {
            layer.msg("请输入运单号");
            return;
        }

        IndexByPage(1,orderId)
    })

})





//
function IndexByPage(currentPage,orderId) {
    $.ajax({
        url: '/home/expressMailOrder/selOrderState?currentPage=' + currentPage,
        type: 'POST',
        data: {
            rsolutionId: state,
            waybillNumberStr:orderId
        },
        dataType: 'html',
        async: false,
        success: function (data) {
            $("#news_list").html(data)
            $("#countNum").text($("#totalNum").val())
            $(".tablePerson").css({ "width": "260px" });
            if ($("#totalNum").val() <= 0 && $("#rsolutionIdInput").val() != 1){
                layer.msg('暂无该内容!', {
                    time: 1000,
                });
            }
        },
        error: function () {
            alert('网络错误')
        }
    })
}

var savePageIndex = 0;

$('.addresColor').click(function () {
    $('.popupHe2').css({ display: 'block' });
})
$('.btnairconfirm').click(function () {
    $('.popupHe2').css({ display: 'none' });
});

$('.btncancel').click(function () {
    $('.popupHe2').css({ display: 'none' });
});
var orderId;

function cancel() {
    $('.popupHe2').css({ display: 'none' });
    $("#Reamk").val("");

}
