//登录方法
import { ServerPath } from '../common/Constant'
import { httpRequest, ResultData } from '../utils/HttpRequest'
import { http } from '@kit.NetworkKit'

export function login(username:string,password:string): Promise<ResultData>{
  let url=`${ServerPath.login}`
  let param:http.HttpRequestOptions={
    method:http.RequestMethod.POST,
    header:{
      'Content-Type': 'application/json'
    },
    extraData:{
      username:username,
      password:password
    }
  }
  return httpRequest(url,param)
}