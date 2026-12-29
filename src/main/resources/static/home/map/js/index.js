~function(){
    function isIE89(){
        var browser=navigator.appName
        var b_version=navigator.appVersion
        var version=b_version.split(";");
        if(!version[1]){
            return false;
        } else {
            var trim_Version=version[1].replace(/[ ]/g,"");
            if(browser=="Microsoft Internet Explorer" && trim_Version=="MSIE8.0")
            {
                return true;
            }
            if(browser=="Microsoft Internet Explorer" && trim_Version=="MSIE9.0")
            {
                return true;
            }
        }

    }

}()
