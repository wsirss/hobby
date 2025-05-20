import {login} from '../api/LoginApi'
import router from '@ohos.router';
import { showText } from '../utils/ShowUtil';
import { User } from '../viewmodel/User';

@Entry
@Component
struct LoginPage{
  @State username:string = ''
  @State password:string = ''
  //  登录的异步方法
  async clickLogin(){
    //发送登录请求
    let result=await login(this.username,this.password);
    //登录成功
    if(result.success){
      try{
        //解析响应数据
        let data=result.obj as User
        let user = new User(data.id,data.username,data.name,data.headImg,data.addr,data.gender,data.lon,data.lat)
        // let userData=JSON.parse(json) as User
        //写入到APPStorage中
        AppStorage.setOrCreate("user",user)
        AppStorage.setOrCreate("isLogin",true)
        //跳转至主页面
        showText('登录成功',()=>{
          router.replaceUrl({url:'pages/Index'})
        })
      } catch (e) {
        console.log(e.message)
      }
    }else{
      //登录失败处理
      showText(result.info)
    }
  }
  build(){
    Column() {
      Row(){
        Blank()
        Text('随便看看')
          .fontSize(16)
          .fontColor("#999999")
          .onClick(e=>{
            router.pushUrl({url:'pages/Index'})
          })
      }
      .height('10%')
      .width('90%')
      .margin({top:10})
      Text("欢迎来到兴趣小队")
        .width("80%")
        .fontSize(22)
        .fontWeight(FontWeight.Medium)
        .padding(10)
      Column(){
        TextInput({placeholder:'用户名',text:''})
          .onChange((value:string)=>{
            this.username=value
          })
          .shadow(ShadowStyle.OUTER_DEFAULT_SM)
          .backgroundColor("#FFFFFF")
          .height(45)
        Blank()
        TextInput({placeholder:'密码',text:''})
          .type(InputType.Password)
          .onChange((value:string)=>{
            this.password=value
          })
          .shadow(ShadowStyle.OUTER_DEFAULT_SM)
          .backgroundColor("#FFFFFF")
          .height(45)
      }
      .height('18%')
      .width('90%')
      .padding(10)
      .borderRadius(10)
      Button('登录')
        .width('75%')
        .height(40)
        .margin({top:12})
        .borderRadius(25)
        .backgroundColor("#FF3551")
        .type(ButtonType.Normal)
        .onClick(()=>{if (this.username!=''&&this.password!=null) {
          this.clickLogin()
        }else{
          showText('用户名或密码不能为空')
        }

        })
      Row(){
        Text('去注册→')
          .height('100%')
          .fontColor("#666666")
          .onClick(()=>{
            router.pushUrl({url:"pages/RegisterPage"})
          })
        Blank()
        Text('忘记密码')
          .height('100%')
          .fontColor("#666666")
      }
      .height('6%')
      .width('80%')
      .margin({top:10})

    }
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.ic_bg_login'))
    .backgroundImageSize({
      height:'20%',
      width:'100%'
    })
  }
}