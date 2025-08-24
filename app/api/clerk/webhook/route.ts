import { NextRequest } from "next/server";
import { WebhookEvent } from "@clerk/nextjs/server";

import { prisma } from "@/lib/prisma";

export async function POST(request: NextRequest) {
    const payload = await request.json();

    try {
        const event: WebhookEvent = payload;

        // Handle the event
        switch (event.type) {
            case "user.created":
                console.log("User created in clerk:", event.data);
                await prisma.user.create({
                    data: {
                        clerkId: event.data.id,
                    }
                })
                console.log("User created in db:", event.data);
                break;
            case "user.deleted":
                // Handle user deleted event
                console.log("User deleted:", event.data);
                // should probably also delete the user from our db
                break;
            default:
                console.log(`Unhandled event type: ${event.type}`);
        }

        return new Response(JSON.stringify({ received: true }), { status: 200 });
    } catch (error) {
        console.error("Error processing webhook:", error);
        return new Response(JSON.stringify({ error: "Invalid payload" }), { status: 400 });
    }

}