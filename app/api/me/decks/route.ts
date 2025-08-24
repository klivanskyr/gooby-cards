import { prisma } from "@/lib/prisma";
import { RESTResponse, RESTResponseStatus } from "@/types/response";
import { auth } from "@clerk/nextjs/server";
import { NextRequest, NextResponse } from "next/server";

export async function GET(request: NextRequest): Promise<NextResponse> {
    try {
        const { userId } = await auth(); // get the signed in users clerkID
        if (!userId) {
            const json: RESTResponse = {
                message: RESTResponseStatus.UNAUTHORIZED.message,
                status: RESTResponseStatus.UNAUTHORIZED.status
            }
            return NextResponse.json(json)
        }

        const user = await prisma.user.findUnique({
            where: { clerkId: userId }
        })
        if (!user) {
            const json: RESTResponse = {
                message: RESTResponseStatus.NOT_FOUND.message,
                status: RESTResponseStatus.NOT_FOUND.status
            }
            return NextResponse.json(json)
        }

        const decks = await prisma.deck.findMany({
            where: { user: user }
        })
        
        const json: RESTResponse = {
            message: RESTResponseStatus.OK.message,
            status: RESTResponseStatus.OK.status,
            data: decks
        }
        return NextResponse.json(json)
    } catch (error)  {
        console.error("500: me/decks ", error)
        const json: RESTResponse = {
            message: RESTResponseStatus.INTERNAL_ERROR.message,
            status: RESTResponseStatus.INTERNAL_ERROR.status
        }
        return NextResponse.json(json)
    }
}