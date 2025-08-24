"use client";

import { Deck, User } from '@/app/generated/prisma';
import { RESTResponse } from '@/types/response';
import { useEffect, useState } from 'react';
import ApiButton from './buttons/ApiButton';

export default function Decks({ user }: { user: User }) {
    const [decks, setDecks] = useState<Deck[]>([])

    const fetchDecks = async () => {
        const res = await fetch("/me/decks", {
            method: "GET"
        });

        if (!res.ok) {
            console.error("Could not fetch decks", res.statusText)
        }

        const json = await res.json() as RESTResponse;
        console.log("/api/decks -> fetched: ", json)

        setDecks(json.data as Deck[]) 
    }

    useEffect(() => {fetchDecks()}, [user])

    return (
        <div>
            <h2>Your Decks</h2>
            {decks.length > 0 ? 
                <ul>
                    {decks.map((deck) => (
                        <li key={deck.id}>{deck.name}</li>
                    ))}
                </ul> : 
                <p>No decks found.</p>
            }
        </div>
    );
}