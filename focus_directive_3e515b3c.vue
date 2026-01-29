<template>
  <div>
    <h1>自动聚焦示例</h1>
    <div>
      <label>姓名: </label>
      <input type="text" v-focus />
    </div>
    <div>
      <label>邮箱: </label>
      <input type="email" v-focus />
    </div>
    <div>
      <label>网址: </label>
      <input type="url" v-focus />
    </div>
  </div>
</template>

<script>
// 定义自定义指令 - 聚焦
const focusDirective = {
  mounted(el) {
    // 元素被挂载后自动聚焦
    el.focus()
  }
}

export default {
  name: 'FocusDirectiveExample',
  directives: {
    focus: focusDirective
  }
}
</script>

<style scoped>
div {
  margin: 10px 0;
}

label {
  display: inline-block;
  width: 80px;
}

input {
  padding: 5px;
  width: 200px;
}
</style>
