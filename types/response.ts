import { JsonValue } from "@/app/generated/prisma/runtime/library";

export interface RESTResponse {
    message: string,
    status: number,
    data?: JsonValue
}

export const RESTResponseStatus = {
    OK: {
        message: "ok",
        status: 200
    },
    CREATED: {
        message: "created",
        status: 201
    },
    BAD_REQUEST: {
        message: "bad request",
        status: 400
    },
    UNAUTHORIZED: {
        message: "unauthorized",
        status: 401
    },
    NOT_FOUND: {
        message: "not found",
        status: 404
    },
    INTERNAL_ERROR: {
        message: "internal server error",
        status: 500
    }
};