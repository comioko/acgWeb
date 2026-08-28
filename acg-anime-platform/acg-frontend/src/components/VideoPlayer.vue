<template>
  <div class="video-player">
    <div ref="playerRef" class="player-container"></div>
  </div>
</template>

<script setup>
import DPlayer from 'dplayer'

const props = defineProps({
  src: String,
  danmaku: Array
})

const emit = defineEmits(['send-danmaku'])

const playerRef = ref()
let player = null

onMounted(() => {
  player = new DPlayer({
    container: playerRef.value,
    video: {
      url: props.src,
      type: 'auto'
    },
    danmaku: {
      id: 'video-danmaku',
      api: '/api/danmaku/',
      user: 'user'
    }
  })

  player.on('danmaku_send', (danmaku) => {
    emit('send-danmaku', {
      content: danmaku.text,
      timePoint: Math.floor(player.video.currentTime),
      color: danmaku.color,
      type: danmaku.type
    })
  })
})

onUnmounted(() => {
  if (player) {
    player.destroy()
  }
})
</script>

<style scoped lang="scss">
.player-container {
  width: 100%;
  height: 600px;
}
</style>
