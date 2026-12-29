import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    lat: Number,
    lng: Number,
    title: String
  }

  connect() {
    this.loadAndRenderMap()
  }

  async loadAndRenderMap() {
    // Google Maps APIスクリプトの読み込み完了を待機
    if (!window.google || !window.google.maps || !window.google.maps.importLibrary) {
      setTimeout(() => this.loadAndRenderMap(), 100)
      return
    }

    const { Map } = await google.maps.importLibrary("maps")
    const { AdvancedMarkerElement } = await google.maps.importLibrary("marker")

    const position = { lat: this.latValue, lng: this.lngValue }

    const map = new Map(this.element, {
      zoom: 6, // 世界遺産の場所が分かりやすい引きの倍率（好みで 4〜10 に調整）
      center: position,
      mapId: "DEMO_MAP_ID",
      streetViewControl: false,
      mapTypeControl: true,
      fullscreenControl: true
    })

    new AdvancedMarkerElement({
      map: map,
      position: position,
      title: this.titleValue
    })
  }
}