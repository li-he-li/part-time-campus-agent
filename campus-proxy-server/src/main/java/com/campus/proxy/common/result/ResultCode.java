package com.campus.proxy.common.result;

import lombok.Getter;
import lombok.AllArgsConstructor;

@Getter
@AllArgsConstructor
public enum ResultCode {

    SUCCESS(200, "操作成功"),
    ERROR(500, "服务器内部错误"),
    UNAUTHORIZED(401, "未登录或登录已过期"),
    FORBIDDEN(403, "没有操作权限"),
    NOT_FOUND(404, "资源不存在"),
    BAD_REQUEST(400, "请求参数错误"),

    // 用户相关 1xxx
    USER_NOT_FOUND(1001, "用户不存在"),
    USER_ALREADY_EXISTS(1002, "用户名已存在"),
    PASSWORD_ERROR(1003, "密码错误"),
    PHONE_ALREADY_EXISTS(1004, "手机号已注册"),

    // 订单相关 2xxx
    ORDER_NOT_FOUND(2001, "订单不存在"),
    ORDER_STATUS_ERROR(2002, "订单状态异常，无法执行此操作"),
    ORDER_NOT_YOURS(2003, "这不是你的订单"),

    // 服务相关 3xxx
    SERVICE_NOT_FOUND(3001, "服务不存在"),
    SERVICE_OFFLINE(3002, "该服务已下架");

    private final int code;
    private final String message;
}
