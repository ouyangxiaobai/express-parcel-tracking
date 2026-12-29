

$(function () {
})
function CheckBillCodeByObject() {

    var billCodes = $("#billCode").val();
    if (billCodes.length <= 0 || billCodes == "" || billCodes == undefined) {
        layer.msg("请输入运单号");
        return false;
    }
    return CheckBillCode(billCodes);
}

/*
检测运单号是否正确（传输入对象）
obj 输入对象（取对象的val）
*/
function CheckBillCode(billCodes) {
    var billCodeArray = billCodes.split("-");
    if (billCodeArray.length > 5) {
        layer.msg("单次最多查询5个运单号");
        return false;
    }

   for(var i = 0; i < billCodeArray.length; i++){
       if (billCodeArray[i].indexOf('-') != -1 ){
           layer.msg("第"+(i+1)+"个运单号输入格式错误");
           return false;
       }
   }

    return validateBillCode(billCodes);
}

function validateBillCode(billCodes) {
    var requestIp = $("#requestIp").val();
    var authCode = $("#authCode").val();
    selOrderState(1,1,billCodes);

}


