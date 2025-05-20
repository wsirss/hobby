//text为显示的内容 action为点击确定后执行的操作
export function showText(text:string,action:()=>void=()=>{}){
  AlertDialog.show({
    message:text,
    alignment:DialogAlignment.Center,
    primaryButton:{
      value:"确定",
      action:action
    }
  })
}