<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框没有自动聚焦" />
    <br><br>
    <input v-focus-once type="text" placeholder="这个输入框只在首次渲染时聚焦" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 基础聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 只在元素首次插入时聚焦的指令
    'focus-once': {
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px 12px;
  margin: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>