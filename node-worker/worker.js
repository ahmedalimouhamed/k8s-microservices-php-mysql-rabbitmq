const amqp = require("amqplib");

async function start(){
    const RABBIT_HOST = process.env.RABBIT_HOST || "rabbitmq-service";
    const conn = await amqp.connect(`amqp://${RABBIT_HOST}`);
    const ch = await conn.createChannel();
    const queue = "tasks";

    await ch.assertQueue(queue);
    console.log("Worker waiting for messages...");

    ch.consume(queue, (msg) => {
        const task = msg.content.toString();
        console.log("Processing task: ", task);

        setTimeout(() => {
            console.log(`✅ Task completed ${task}`);
            ch.ack(msg);
        }, 3000);
    })
}

start().catch(console.error);