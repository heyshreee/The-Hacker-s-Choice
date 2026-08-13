For the **apartment exit**, I would make the door interaction the **end of the tutorial and the beginning of the real mystery**.

### 🚪 Exit Door Story Flow

The player has already:

**Wake up → Check phone → Investigate laptop → Discover suspicious connection**

Then they return to the apartment door.

When the player approaches:

> **[E] Leave Apartment**

Player presses **E**.

Instead of immediately loading the city, trigger a short story sequence.

### Scene 1 — Door opens

```text
Aiden reaches for the door.

*CLICK*

The lock releases.

Aiden:
"That was strange..."
```

The door opens.

### Scene 2 — Phone notification

Just as Aiden is about to leave:

```text
📱 BZZZT
```

Phone notification:

```text
UNKNOWN NUMBER

Don't go to the university.

They know you're coming.
```

Aiden:

> "Who the hell is this?"

Then another message arrives.

```text
UNKNOWN NUMBER

If you want to know who I am,
check the network logs.

Room 304.
```

### Scene 3 — Apartment suddenly changes

Before Aiden can respond:

```text
💻 LAPTOP

Connection detected...
```

The laptop screen turns on **by itself**.

```text
REMOTE CONNECTION ESTABLISHED

DEVICE: UNKNOWN

ACCESSING SYSTEM...
```

Aiden:

> "I didn't even touch it."

Then:

```text
ACCESS DENIED

TRACE INITIATED...
```

The screen shuts off.

### Scene 4 — Final apartment clue

Aiden looks toward the window.

Outside, there's a **black car** parked near the apartment.

The headlights turn on.

Then the car drives away.

No explanation.

### Scene 5 — Leave

Aiden:

> "Okay... I'm definitely being followed."

He steps outside.

Fade to black.

```text
CHAPTER 01
THE CONNECTION
```

Then:

```text
OBJECTIVE

Go to the university.
Find Room 304.
```

### Complete flow

```text
                🏠 APARTMENT
                     │
                     ▼
                🚪 DOOR
                     │
                   [E]
                     │
                     ▼
              Door opens
                     │
                     ▼
                📱 MESSAGE
                     │
          "Don't go to university."
                     │
                     ▼
                💻 LAPTOP
              activates itself
                     │
                     ▼
          "REMOTE CONNECTION"
                     │
                     ▼
               🪟 WINDOW
                     │
              Black car leaves
                     │
                     ▼
              Aiden leaves
                     │
                     ▼
                 FADE OUT
                     │
                     ▼
             CHAPTER 01
            THE CONNECTION
                     │
                     ▼
        GO TO UNIVERSITY
        FIND ROOM 304
```

The key is **don't reveal the hacker yet**. The apartment should leave the player with **questions**, not answers. The university and Room 304 become the first real investigation location.