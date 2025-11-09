<?php
error_reporting(E_ALL & ~E_DEPRECATED & ~E_NOTICE);

require 'vendor/autoload.php';
use PhpAmqpLib\Connection\AMQPStreamConnection;
use PhpAmqpLib\Message\AMQPMessage;

echo "<h1>Mini microservices PHP Frontend</h1>";
echo "
<form method='POST' action=''>
  <input type='text' name='task' placeholder='Entrer une tâche'>
  <button type='submit'>Envoyer</button>
</form>
";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $task = $_POST['task'] ?? '';

    try {
        $connection = new AMQPStreamConnection(
            getenv('RABBIT_HOST') ?: 'rabbitmq-service',
            5672,
            'guest',
            'guest'
        );

        $channel = $connection->channel();
        // ✅ Queue durable (cohérente avec Node.js)
        $channel->queue_declare('tasks', false, true, false, false);

        $msg = new AMQPMessage($task);
        $channel->basic_publish($msg, '', 'tasks');

        echo "<p>✅ Tâche envoyée : $task</p>";

        $channel->close();
        $connection->close();
    } catch (Exception $e) {
        echo "<p style='color:red;'>Erreur : " . $e->getMessage() . "</p>";
    }
}
