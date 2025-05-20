// 定义返回的封装类型
import { http } from '@kit.NetworkKit';
import { HTTP_CODE_200 } from '../common/Constant';
import { BaseUrl } from '../common/Constant';
import { BusinessError } from '@kit.BasicServicesKit';
import { showText } from './ShowUtil';

export interface  ResultData{
  success:boolean
  obj: object
  info: string
}
export function httpRequest(url:string,option:http.HttpRequestOptions) {

  //    定义请求
  let httpRequest = http.createHttp();
  let responseResult = httpRequest.request(`${BaseUrl}${url}`, option);
  //    返回类型
  let serverData:ResultData= { success: false, obj: new Object(), info: '' };
  // Processes the data and returns.
  return responseResult.then((value) => {
    if (value.responseCode === HTTP_CODE_200) {
      // Obtains the returned data.
      let result = `${value.result}`;
      let resultJson = JSON.parse(result) as ResultData
      serverData.success = resultJson.success;
      serverData.obj = resultJson.obj;
      serverData.info = resultJson.info;
    }
    return serverData;
  }).catch((error:BusinessError) => {
    showText('系统错误')
    serverData.info = "faild";
    return serverData;
    httpRequest.destroy()
  })
}