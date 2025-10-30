namespace py chat

struct ChatMessage {
  1: i64 id,
  2: string sender,
  3: string content,
  4: i64 timestamp,
  5: optional string room
}