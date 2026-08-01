import { Controller } from "@hotwired/stimulus"
import gsap from "gsap"
import { ScrollTrigger } from "gsap/ScrollTrigger"

export default class PortfolioController extends Controller {
  static targets = ["heroLine", "heroMeta", "heroPhoto", "heroAccent", "section", "card", "navLink"]

  connect() {
    gsap.registerPlugin(ScrollTrigger)

    const prefersReduced = globalThis.matchMedia("(prefers-reduced-motion: reduce)").matches
    if (prefersReduced) {
      gsap.set([this.heroLineTargets, this.heroMetaTargets, this.heroPhotoTargets, this.heroAccentTargets, this.sectionTargets, this.cardTargets], {
        clearProps: "all",
        opacity: 1,
        y: 0,
        x: 0,
        scaleX: 1,
        scale: 1
      })
      return
    }

    this.ctx = gsap.context(() => {
      const tl = gsap.timeline({ defaults: { ease: "power3.out" } })
      tl.from(this.heroLineTargets, {
        yPercent: 110,
        opacity: 0,
        duration: 0.85,
        stagger: 0.1
      })
        .from(
          this.heroMetaTargets,
          { opacity: 0, y: 28, duration: 0.65, stagger: 0.08 },
          "-=0.45"
        )
        .from(
          this.heroAccentTargets,
          { scaleX: 0, transformOrigin: "left center", duration: 0.85, ease: "power2.inOut" },
          "-=0.5"
        )

      if (this.heroPhotoTargets.length > 0) {
        tl.from(
          this.heroPhotoTargets,
          { opacity: 0, scale: 0.94, y: 40, duration: 1, ease: "power3.out" },
          "-=0.85"
        )
      }

      this.sectionTargets.forEach((el) => {
        const animated = el.querySelectorAll("[data-portfolio-animate]")
        if (animated.length === 0) return
        gsap.from(animated, {
          scrollTrigger: {
            trigger: el,
            start: "top 82%",
            toggleActions: "play none none none"
          },
          y: 48,
          opacity: 0,
          duration: 0.75,
          stagger: 0.06,
          ease: "power2.out"
        })
      })

      this.cardTargets.forEach((card) => {
        gsap.from(card, {
          scrollTrigger: {
            trigger: card,
            start: "top 88%",
            toggleActions: "play none none none"
          },
          y: 36,
          opacity: 0,
          duration: 0.65,
          ease: "power2.out"
        })
      })

      this.navLinkTargets.forEach((link) => {
        link.addEventListener("mouseenter", () => {
          gsap.to(link, { x: 6, duration: 0.25, ease: "power2.out" })
        })
        link.addEventListener("mouseleave", () => {
          gsap.to(link, { x: 0, duration: 0.25, ease: "power2.out" })
        })
      })
    }, this.element)
  }

  disconnect() {
    this.ctx?.revert()
  }
}
