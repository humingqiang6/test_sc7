// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  println(s"创建的坐标点: $point")
  
  // 生成随机文件名
  import java.util.UUID
  val randomFileName = s"point_${UUID.randomUUID().toString.substring(0, 8)}.txt"
  val filePath = s"/workspace/$randomFileName"
  
  // 将坐标点信息写入随机命名的文件
  import java.io.PrintWriter
  val writer = new PrintWriter(filePath)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $filePath")
}