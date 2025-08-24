"use server";

import Decks from '@/components/Decks';
import { prisma } from '@/lib/prisma';
import { auth } from '@clerk/nextjs/server';

export default async function Home() {
  const { userId } = await auth();  
  if (!userId) {
    return (
      <main>  
        <h1 className='text-center'>Please sign in to continue</h1>
      </main>
    )
  }

  const user = await prisma.user.findUnique({
    where: { clerkId: userId },
  });
  if (!user) {
    return (
      <main>  
        <h1 className='text-center'>Please sign in to continue</h1>
      </main>
    )
  }

  return (
    <main>  
      <h1 className='text-center'>Welcome, {user.id}!</h1>
      <Decks user={user} />
    </main>
  );
}
