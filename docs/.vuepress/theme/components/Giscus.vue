<template>
  <div v-show="isShowComments" class="comments-wrapper giscus-comments">
    <div ref="box"></div>
  </div>
</template>

<script>
export default {
  name: 'Giscus',
  props: {
    isShowComments: {
      type: Boolean,
      default: true
    }
  },
  watch: {
    '$route.path' () {
      this.load()
    },
    isShowComments (show) {
      if (show) this.$nextTick(this.load)
    }
  },
  mounted () {
    this.load()
  },
  methods: {
    load () {
      if (!this.isShowComments) return
      const box = this.$refs.box
      if (!box) return

      const frame = box.querySelector('iframe.giscus-frame')
      if (frame && frame.contentWindow) {
        frame.contentWindow.postMessage({
          giscus: {
            setConfig: {
              term: location.pathname.length > 1
                ? location.pathname.substring(1).replace(/\.\w+$/, '')
                : 'index'
            }
          }
        }, 'https://giscus.app')
        return
      }

      const config = this.$themeConfig.giscusConfig || {}
      box.innerHTML = ''
      const script = document.createElement('script')
      script.src = 'https://giscus.app/client.js'
      script.async = true
      script.crossOrigin = 'anonymous'
      script.setAttribute('data-repo', config.repo)
      script.setAttribute('data-repo-id', config.repoId)
      script.setAttribute('data-category', config.category)
      script.setAttribute('data-category-id', config.categoryId || '')
      script.setAttribute('data-mapping', 'pathname')
      script.setAttribute('data-strict', '0')
      script.setAttribute('data-reactions-enabled', '1')
      script.setAttribute('data-emit-metadata', '0')
      script.setAttribute('data-input-position', 'bottom')
      script.setAttribute('data-theme', 'preferred_color_scheme')
      script.setAttribute('data-lang', 'zh-CN')
      box.appendChild(script)
    }
  }
}
</script>

<style lang="stylus">
.giscus-comments
  .giscus, .giscus-frame
    width 100%
</style>
