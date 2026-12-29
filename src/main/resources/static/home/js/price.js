/*
*
*项目名称：申通快递会员中心
*创建时间：2017-06-05
*项目说明：申通快递会员中心-运费查询
*创建人：mengzhufeng
*
*
*
*
*修改时间：
*修改内容
*修改人：
*
*
*/
$(function () {
    ////初始化地区选择器
    //var $citypicker3 = $('#city-picker');
    //初始化地区选择器
    var $citypicker1 = $('#startCity');
    var $citypicker2 = $('#endCity');

    //修改地区选择框样式
    if ($(".addressChoose").next().hasClass("city-picker-span")) {
        $(".addressChoose").next().css("width", "350px");
        $(".addressChoose").next().css("height", "38px");
        $(".addressChoose").next().css("line-height", "38px");
        $(".addressChoose").next().next().css("left", "130px");
    }

    //点击查询按钮
    $("#PriceBtn").click(function () {
        var senderProCityAres = $("#startCity").val()
        var acceptProCityArea = $("#endCity").val()
        var sendTime = $("#startDate").val();
        var articleweight = $("#Weight").val()
        var senderProCityAresStr = $("#startCity").val()
        var acceptProCityAreaStr = $("#endCity").val()
        if ($("#Weight").val() > 50){
            layer.msg("物品重量不能超过50公斤");
            return
        }

        if (senderProCityAres != "" && articleweight != "" && acceptProCityArea != "") {
            if (senderProCityAres.split('/').length - 1 == 2) {
                if (acceptProCityArea.split('/').length - 1 == 2) {
                    $.ajax({
                        url: "/home/aging/quotationTimeEnquiry",
                        type: "post",
                        data: {
                            origin: senderProCityAresStr,
                            destination: acceptProCityAreaStr,
                            weight:articleweight,
                        },
                        success: function (result) {
                            if(result.code == 0){

                                var html =
                                    '<td style="text-align: center" class="priceHead">\n' +
                                    '   <input type="text"\n' +
                                    '         style="border:none;text-align:center;padding-top:10px;font-size:16px;font-weight:bold;"\n' +
                                    '        id="Time" value="'+result.data[0]+"天" +'">\n' +
                                    '  </td>\n' +
                                    ' <td class="priceHead" style="text-align: center">\n' +
                                    '    <input type="text"\n' +
                                    '     style="border:none;text-align:center;padding-top:10px;font-size:16px;font-weight:bold;"\n' +
                                    '       id="Price" value="'+result.data[1]+"元" +'">\n' +
                                    '     </td>\n'

                               $("#replaceTr").html(html)
                            }else{
                                layer.msg(result.msg);
                            }
                        }
                    });
                } else {
                    layer.msg("抱歉,您的收件地址还没有选择完毕");
                }
            } else {
                layer.msg("抱歉,您的发件地还没有选择完毕");
            }
        } else {
            layer.msg("抱歉,发件区县,收件区县和物品重量不能为空");
        }
    });
})