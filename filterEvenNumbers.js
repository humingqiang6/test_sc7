const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [outputDir='./'] - 输出目录，默认为当前目录
 * @returns {string} - 生成的文件路径
 */
function filterEvenNumbersAndSave(array, outputDir = './') {
  // 过滤偶数
  const evenNumbers = array.filter(num => num % 2 === 0);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(outputDir, randomFileName);
  
  // 将偶数数组转换为JSON并保存到文件
  const jsonData = JSON.stringify(evenNumbers, null, 2);
  fs.writeFileSync(filePath, jsonData);
  
  console.log(`偶数过滤完成，结果已保存到: ${filePath}`);
  console.log(`原始数组: [${array.join(', ')}]`);
  console.log(`偶数数组: [${evenNumbers.join(', ')}]`);
  
  return filePath;
}

// 示例使用
if (require.main === module) {
  // 示例数组
  const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
  
  // 调用函数并保存结果
  const savedFilePath = filterEvenNumbersAndSave(sampleArray);
  
  console.log(`文件已保存: ${savedFilePath}`);
}

module.exports = { filterEvenNumbersAndSave };