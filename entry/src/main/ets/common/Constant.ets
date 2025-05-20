/*~~~~~~~~~~~后端接口定义~~~~~~~~~~~~~~~*/
export const BaseUrl="http://192.168.69.94:8081" //通过ipconfig命令查询，改为自己电脑的内网地址

export const ServerPath:Record<string,string>={
  'login':'/user/login',   //登录接口
  'eventList':'/event/list',  //活动列表接口
  'register':'/user/reg',  //注册接口
  'isJoin':'/event/isJoin',  // 判断是否加入活动接口
  'teamList':'/eventMember/teamList',  //获取小队信息接口
  'getComment':'/eventComment/listByEventId',  //获取评论信息接口
  'addComment':'/eventComment/insert',  //添加评论接口
  'join':'/eventMember/join',  //加入活动接口
  'eventMemberList':'/eventMember/list',  //活动成员列表接口
  'sendApply':'/friend/sendApply',  //添加好友申请接口
  'applyList':'/friend/applyList', //获取好友申请列表接口
  'friendList':'/friend/getFriendList', //获取好友列表接口
  'processApply':'/friend/processApply', //处理好友申请接口
  'friendStatus':'/friend/status',//获取好友状态
  'userInfo':'/user/info', //获取用户信息
  'updatePassword':'/user/updatePassword',//修改密码
  'RecommendEvent':'/event/recommend',  //获取推荐活动
  'UpdateUserInfo':'/user/update', //更新用户信息（不修改头像）
  'searchList':'/event/searchEventInfoList',
  'addEvent':'/event/insert',//新增活动
  'editEvent':'/event/edit',//修改活动信息
  'myEventList':'/event/myEventList',//获取我创建的活动
  'deleteEvent':'/event/delete',//删除活动
  'uploadImg':'/upload/uploadFile', //文件上传接口
  'eventInfo':'/event/info',//获取活动详情
  'chatList':'/chat/byUserIdFromAndTo',//获取聊天信息
  'chatAdd':'/chat/insert' //新增聊天信息
}
/*~~~~~~~~~~~~~~数据库名~~~~~~~~~~~~ */
export const PREFERENCES_NAME='hobby.db'
/*~~~~~~~~~~~~~~成功响应码~~~~~~~~~~~~ */
export const HTTP_CODE_200: number = 200;
/*~~~~~~~~~~~~~~超时时间~~~~~~~~~~~~~~*/
export const HTTP_READ_TIMEOUT: number = 10000;