import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="points-bo"
export default class extends Controller {
  static targets = [
    "map",
    "data",
    "kind",
    "category",
    "rating",
    "count"
  ]

  connect() {
    this.currentPopup = null
    this.markers = new Map()
    this.visiblePointIds = new Set()

    this.initializeMap()
  }

  disconnect() {
    this.closeCurrentPopup()

    this.markers.forEach((marker) => marker.remove())
    this.markers.clear()

    if (this.resizeObserver) {
      this.resizeObserver.disconnect()
    }

    if (this.map) {
      this.map.remove()
      this.map = null
    }
  }

  // CATEGORY ICONS

  get categoryIcons() {
    return {
      "architecture": "fa-building",
      "history": "fa-landmark",
      "memory": "fa-brain",
      "industry": "fa-industry",
      "legend": "fa-dragon",
      "literature": "fa-book",
      "art": "fa-palette",
      "cinema": "fa-film",
      "music": "fa-music",
      "personality": "fa-user",
      "notable person": "fa-user",
      "passage & courtyard": "fa-door-open",
      "nature": "fa-leaf",
      "sport": "fa-futbol",
      "science": "fa-flask",
      "religion": "fa-place-of-worship",
      "politics": "fa-landmark",
      "food": "fa-utensils",
      "fun fact": "fa-lightbulb",
      "transport": "fa-train",
      "viewpoint": "fa-binoculars",
      "street art": "fa-spray-can",
      "culture": "fa-masks-theater",
      "monument": "fa-monument",
      "other": "fa-location-dot"
    }
  }

  iconForCategory(category) {
    const key = (category || "other").toLowerCase().trim()

    return this.categoryIcons[key] || "fa-location-dot"
  }

  // MAP INITIALIZATION

  initializeMap() {
    if (!this.hasMapTarget || !this.hasDataTarget) return
    if (!window.mapboxgl) {
      console.error("Mapbox GL JS is not loaded.")
      return
    }

    const tokenElement = document.querySelector(
      'meta[name="mapbox-token"]'
    )

    const mapboxToken = tokenElement?.content

    if (!mapboxToken) {
      console.error("Mapbox token not found.")
      return
    }

    let points

    try {
      points = JSON.parse(this.dataTarget.textContent)
    } catch (error) {
      console.error("Could not parse points data:", error)
      return
    }

    mapboxgl.accessToken = mapboxToken

    this.points = points

    this.validPoints = points.filter((point) => {
      return (
        point.latitude != null &&
        point.longitude != null &&
        Number.isFinite(Number(point.latitude)) &&
        Number.isFinite(Number(point.longitude))
      )
    })

    this.allFeatures = this.validPoints.map((point) => ({
      type: "Feature",
      geometry: {
        type: "Point",
        coordinates: [
          Number(point.longitude),
          Number(point.latitude)
        ]
      },
      properties: {
        id: point.id,
        name: point.name || "Untitled",
        kind: point.kind || "highlight",
        category: point.category || "Other",
        rating: Number(point.rating) || 0,
        admin_recommendation: point.admin_recommendation,
        address: point.address || "",
        description: point.description || "",
        image_url: point.image_url || "",
        url: point.url || ""
      }
    }))

    this.map = new mapboxgl.Map({
      container: this.mapTarget,
      style: "mapbox://styles/mapbox/streets-v12",
      center: [2.3522, 48.8566],
      zoom: 12
    })

    this.map.addControl(
      new mapboxgl.NavigationControl(),
      "top-right"
    )

    this.map.addControl(
      new mapboxgl.GeolocateControl({
        positionOptions: {
          enableHighAccuracy: true
        },
        trackUserLocation: true,
        showUserHeading: true
      }),
      "top-right"
    )

    this.map.on("load", () => {
      this.setupMap()
    })

    // Resize when the map container changes size.

    this.resizeObserver = new ResizeObserver(() => {
      this.map?.resize()
    })

    this.resizeObserver.observe(this.mapTarget)
  }

  // MAP SETUP

  setupMap() {
    this.map.resize()

    this.map.addSource("points", {
      type: "geojson",
      data: {
        type: "FeatureCollection",
        features: this.allFeatures
      },
      cluster: true,
      clusterMaxZoom: 14,
      clusterRadius: 50
    })

    this.addClusterLayers()
    this.addPointLayer()
    this.createMarkers()
    this.setupMapEvents()

    this.updateCategoryOptions("highlight")
    this.applyFilters(false)

    this.updateCustomMarkersVisibility()

    this.map.fitBounds(
      [
        [2.2241, 48.8156],
        [2.4699, 48.9022]
      ],
      {
        padding: 40,
        duration: 0
      }
    )
  }

  // CLUSTER LAYERS

  addClusterLayers() {
    this.map.addLayer({
      id: "clusters",
      type: "circle",
      source: "points",
      filter: ["has", "point_count"],
      paint: {
        "circle-color": [
          "step",
          ["get", "point_count"],
          "#9B85F5",
          20,
          "#7B5CE1",
          100,
          "#5B3FC4"
        ],
        "circle-radius": [
          "step",
          ["get", "point_count"],
          18,
          20,
          24,
          100,
          32
        ],
        "circle-stroke-width": 3,
        "circle-stroke-color": "#FFFFFF"
      }
    })

    this.map.addLayer({
      id: "cluster-count",
      type: "symbol",
      source: "points",
      filter: ["has", "point_count"],
      layout: {
        "text-field": ["get", "point_count_abbreviated"],
        "text-font": [
          "DIN Offc Pro Medium",
          "Arial Unicode MS Bold"
        ],
        "text-size": 13
      },
      paint: {
        "text-color": "#FFFFFF"
      }
    })
  }

  // INDIVIDUAL POINT LAYER

  addPointLayer() {
    this.map.addLayer({
      id: "unclustered-points",
      type: "circle",
      source: "points",
      filter: ["!", ["has", "point_count"]],
      paint: {
        "circle-radius": [
          "interpolate",
          ["linear"],
          ["zoom"],
          10, 5,
          14, 7,
          18, 9
        ],
        "circle-color": [
          "match",
          ["get", "kind"],
          "secret", "#F2C94C",
          "highlight", "#6C4CE4",
          "#6C4CE4"
        ],
        "circle-stroke-width": 0,
        "circle-stroke-color": "#FFFFFF",
        "circle-opacity": 0,
        "circle-stroke-opacity": 0
      }
    })
  }

  // CUSTOM MARKERS

  createMarkerElement(point) {
    const marker = document.createElement("div")
    marker.className = "point-map-marker"

    const pin = document.createElement("div")
    pin.className = "point-map-marker__pin"

    const icon = document.createElement("i")
    icon.classList.add("fa-solid")

    if (point.kind === "secret") {
      marker.classList.add("point-map-marker--secret")
      icon.classList.add("fa-gem")
    } else {
      marker.classList.add("point-map-marker--highlight")
      icon.classList.add(this.iconForCategory(point.category))
    }

    pin.appendChild(icon)
    marker.appendChild(pin)

    return marker
  }

  createMarkers() {
    this.validPoints.forEach((point) => {
      const pointId = String(point.id)

      const coordinates = [
        Number(point.longitude),
        Number(point.latitude)
      ]

      const markerElement = this.createMarkerElement(point)

      markerElement.style.display = "none"
      markerElement.setAttribute("role", "button")
      markerElement.setAttribute("tabindex", "0")
      markerElement.setAttribute(
        "aria-label",
        point.name || "Map point"
      )

      const marker = new mapboxgl.Marker({
        element: markerElement,
        anchor: "center"
      })
        .setLngLat(coordinates)
        .addTo(this.map)

      const openPopup = (event) => {
        event.stopPropagation()
        this.openPointPopup(point, coordinates)
      }

      markerElement.addEventListener("click", openPopup)

      markerElement.addEventListener("keydown", (event) => {
        if (event.key === "Enter" || event.key === " ") {
          event.preventDefault()
          openPopup(event)
        }
      })

      this.markers.set(pointId, {
        marker,
        element: markerElement
      })
    })
  }

  updateCustomMarkersVisibility() {
    const showMarkers = this.map.getZoom() > 14

    this.markers.forEach(({ element }, pointId) => {
      element.style.display =
        showMarkers && this.visiblePointIds.has(pointId)
          ? "flex"
          : "none"
    })
  }

  // POPUPS

  closeCurrentPopup() {
    if (this.currentPopup) {
      this.currentPopup.remove()
      this.currentPopup = null
    }
  }

  openPointPopup(point, coordinates) {
    this.closeCurrentPopup()

    const popup = new mapboxgl.Popup({
      offset: 12,
      maxWidth: "420px",
      closeButton: false,
      className: point.kind === "secret"
        ? "secret-popup"
        : "highlight-popup"
    })

    this.currentPopup = popup

    popup.on("close", () => {
      if (this.currentPopup === popup) {
        this.currentPopup = null
      }
    })

    popup
      .setLngLat(coordinates)
      .setDOMContent(this.createPopupContent(point))
      .addTo(this.map)
  }

  createPopupContent(point) {
    const card = document.createElement("div")

    card.className = point.kind === "secret"
      ? "highlight-popup-card highlight-popup-card--secret"
      : "highlight-popup-card"

    // IMAGE

    if (point.image_url) {
      const image = document.createElement("img")

      image.className = "highlight-popup-card__image"
      image.alt = point.name ? `Photo of ${point.name}` : ""
      image.loading = "eager"

      const placeholder = document.createComment("image-placeholder")

      card.appendChild(placeholder)

      image.addEventListener("load", () => {
        if (placeholder.parentNode === card) {
          card.replaceChild(image, placeholder)
        }
      }, { once: true })

      image.addEventListener("error", () => {
        placeholder.remove()
      }, { once: true })

      image.src = point.image_url
    }

    // CATEGORY

    const category = document.createElement("div")
    category.className = "highlight-popup-card__category"

    const categoryIcon = document.createElement("i")
    categoryIcon.className =
      `fa-solid ${this.iconForCategory(point.category)}`

    const categoryName = document.createElement("span")
    categoryName.textContent = point.category || "Other"

    category.append(categoryIcon, categoryName)
    card.appendChild(category)

    // TITLE

    const titleRow = document.createElement("div")
    titleRow.className = "highlight-popup-card__title-row"

    const title = document.createElement("h3")
    title.textContent = point.name || "Untitled"

    titleRow.appendChild(title)

    // ADMIN RECOMMENDATION

    if (
      point.admin_recommendation === true ||
      point.admin_recommendation === "true"
    ) {
      const heart = document.createElement("i")

      heart.className =
        "fa-solid fa-heart highlight-popup-card__heart"

      heart.setAttribute("aria-label", "Admin recommended")

      titleRow.appendChild(heart)
    }

    card.appendChild(titleRow)

    // RATING

    if (
      point.kind === "highlight" &&
      point.rating != null &&
      point.rating !== ""
    ) {
      const rating = document.createElement("div")
      rating.className = "highlight-popup-card__rating"

      const star = document.createElement("i")
      star.className = "fa-solid fa-star"

      const ratingValue = document.createElement("span")
      ratingValue.textContent = `${point.rating} / 5`

      rating.append(star, ratingValue)
      card.appendChild(rating)
    }

    // DESCRIPTION

    const description = document.createElement("p")
    description.className = "highlight-popup-card__description"
    description.textContent = point.description || ""

    card.appendChild(description)

    // DETAILS LINK

    const detailsLink = document.createElement("a")

    detailsLink.className = "highlight-popup-card__edit"
    detailsLink.href = point.url || `/points/${point.id}`
    detailsLink.textContent = "See details"

    card.appendChild(detailsLink)

    return card
  }

  // MAP EVENTS

  setupMapEvents() {
    this.map.on("zoom", () => {
      this.updateCustomMarkersVisibility()
    })

    // Click cluster to zoom in.

    this.map.on("click", "clusters", (event) => {
      const features = this.map.queryRenderedFeatures(event.point, {
        layers: ["clusters"]
      })

      if (!features.length) return

      const clusterId = features[0].properties.cluster_id

      this.map.getSource("points").getClusterExpansionZoom(
        clusterId,
        (error, zoom) => {
          if (error) return

          this.map.easeTo({
            center: features[0].geometry.coordinates,
            zoom,
            duration: 500
          })
        }
      )
    })

    // Click individual point.

    this.map.on("click", "unclustered-points", (event) => {
      const feature = event.features?.[0]
      if (!feature) return

      const point = feature.properties

      this.openPointPopup(
        point,
        feature.geometry.coordinates
      )
    })

    // Cursor events.

    ;["clusters", "unclustered-points"].forEach((layer) => {
      this.map.on("mouseenter", layer, () => {
        this.map.getCanvas().style.cursor = "pointer"
      })

      this.map.on("mouseleave", layer, () => {
        this.map.getCanvas().style.cursor = ""
      })
    })
  }

  // FILTERS

  getSelectedKind() {
    return this.kindTargets.find((input) => input.checked)?.value || "highlight"
  }

  updateCategoryOptions(kind) {
    const categories = [
      ...new Set(
        this.allFeatures
          .filter((feature) => feature.properties.kind === kind)
          .map((feature) => feature.properties.category)
      )
    ].sort((a, b) => a.localeCompare(b))

    const previousCategory = this.categoryTarget.value

    this.categoryTarget.innerHTML = ""

    const allOption = document.createElement("option")
    allOption.value = "all"
    allOption.textContent = "All categories"

    this.categoryTarget.appendChild(allOption)

    categories.forEach((category) => {
      const option = document.createElement("option")

      option.value = category
      option.textContent = category

      this.categoryTarget.appendChild(option)
    })

    this.categoryTarget.value = categories.includes(previousCategory)
      ? previousCategory
      : "all"
  }

  applyFilters(shouldFitBounds = true) {
    const kind = this.getSelectedKind()
    const category = this.categoryTarget.value
    const minimumRating = Number(this.ratingTarget.value)

    const filteredFeatures = this.allFeatures.filter((feature) => {
      const properties = feature.properties

      return (
        properties.kind === kind &&
        (category === "all" || properties.category === category) &&
        properties.rating >= minimumRating
      )
    })

    this.map.getSource("points").setData({
      type: "FeatureCollection",
      features: filteredFeatures
    })

    this.visiblePointIds = new Set(
      filteredFeatures.map((feature) => String(feature.properties.id))
    )

    this.updateCustomMarkersVisibility()

    this.countTarget.textContent =
      `${filteredFeatures.length} points`

    if (!shouldFitBounds || filteredFeatures.length === 0) return

    const bounds = new mapboxgl.LngLatBounds()

    filteredFeatures.forEach((feature) => {
      bounds.extend(feature.geometry.coordinates)
    })

    this.map.fitBounds(bounds, {
      padding: 60,
      maxZoom: 14,
      duration: 700
    })
  }

  // STIMULUS ACTIONS

  kindChanged(event) {
    if (!event.target.checked) return

    this.updateCategoryOptions(event.target.value)
    this.applyFilters()
  }

  categoryChanged() {
    this.applyFilters()
  }

  ratingChanged() {
    this.applyFilters()
  }
}
