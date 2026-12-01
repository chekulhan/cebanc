1. The basic architecture
Imagine a student interacting with an AI chatbot.
User
"Explain what Big Data is"
Python application
Receives the prompt and manages the conversation
Redis
Stores prompts and conversation history
AI model
Processes the prompt and generates a response
The Python application coordinates both systems.
2. Store a prompt in Redis
Let's simulate a chatbot without actually connecting to an AI model yet.
Open Redis CLI:
docker exec -it redis-lab redis-cli
Create a prompt:
SET prompt:1 "Explain what Big Data is"
Retrieve it:
GET prompt:1
You can also store a system prompt:
SET system:1 "You are a helpful Big Data teacher. Explain concepts using simple examples."
Now you have two different types of prompts:
System prompt: defines how the AI should behave.
User prompt: contains the user's actual question.
3. Store an entire conversation as JSON
This is where it becomes more interesting.
Let's store a conversation:
SET conversation:1 '{
  "user": "Jon",
  "messages": [
    {
      "role": "user",
      "content": "What is Big Data?"
    },
    {
      "role": "assistant",
      "content": "Big Data refers to extremely large datasets."
    },
    {
      "role": "user",
      "content": "Give me an example."
    }
  ]
}'
Retrieve the conversation:
GET conversation:1
This simulates how a chatbot maintains conversational context.
Notice the role field:
Role
Meaning
system
Instructions for the AI
user
User's message
assistant
AI's response

These roles are commonly used in conversational AI APIs.
4. Connect Python to Redis
Now let's create a Python application that saves user prompts.
Create chatbot.py:
import redisimport json# Connect to Redisr = redis.Redis(    host="localhost",    port=6379,    decode_responses=True)# Simulate a user promptprompt = {    "role": "user",    "content": "Explain what Big Data is"}# Save prompt as JSONr.set("prompt:1", json.dumps(prompt))# Retrieve promptstored_prompt = r.get("prompt:1")# Convert JSON back into Pythondata = json.loads(stored_prompt)print("Stored prompt:")print("Role:", data["role"])print("Content:", data["content"])
Run:
python3 chatbot.py
5. Make it more realistic: store conversation history
Instead of replacing the previous prompt every time, Redis can maintain a conversation using a List.
This is particularly useful for demonstrating chatbot memory.
In Redis CLI:
LPUSH chat:jon "What is Big Data?"
LPUSH chat:jon "Explain Hadoop"
LPUSH chat:jon "What is MapReduce?"
Retrieve the conversation:
LRANGE chat:jon 0 -1
You can also limit the history to the last 10 messages:
LTRIM chat:jon 0 9
And count messages:
LLEN chat:jon
Note that this simple example stores only user messages. A real chatbot would also store assistant responses and role information, usually as JSON records.
