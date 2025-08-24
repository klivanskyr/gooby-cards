"use client";

import { JsonValue } from "@/app/generated/prisma/runtime/library";
import { Button } from "../ui/button";

type ApiButtonProps = {
    path: string,
    method: "POST" | "DELETE" | "PATCH" | "PUT",
    body: JsonValue
    children: React.ReactNode
}

// assumes path for post/delete/etc. is same as get according to REST rules
export default function ApiButton({ path, method, body, children }: ApiButtonProps) {
    const handleClick = async () => {
        const res = await fetch(path, {
            method: method,
            body: JSON.stringify(body),
        })

        if (!res.ok) {
            console.error("ApiButton -> Error: ", method, path, body)
            return
        }
    }

    return (
        <Button onClick={() => handleClick()}>
            {children}
        </Button>
    )
}