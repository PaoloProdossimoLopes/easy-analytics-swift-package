[English](../README.md) · [Português (Brasil)](README.pt-BR.md) · **Español**

[![Swift Package Manager](https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package/actions/workflows/build_and_test_packages.yml/badge.svg)](https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package/actions/workflows/build_and_test_packages.yml)

# EasyAnalytics

Registra eventos de analítica en Swift sin acoplar tus funcionalidades a un SDK de analítica.

Requiere Swift 6.4+ y iOS 15+, macOS 12+, tvOS 15+, watchOS 10+ o visionOS 1+.

| Producto | Finalidad |
| --- | --- |
| `EasyAnalytics` | Define el protocolo `Analytics` y el tipo `Event`. |
| `EasyPostHogAnalytics` | Envía eventos a PostHog. |

## Instalación

### Xcode

1. Ve a **File → Add Package Dependencies…** y pega `https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package.git`.
2. En **Dependency Rule**, selecciona **Up to Next Major Version** e introduce `0.1.0`.
3. Añade `EasyPostHogAnalytics` al target de la app y `EasyAnalytics` a los módulos que solo registran eventos.

### Swift Package Manager

En `Package.swift`, añade EasyAnalytics a la lista `dependencies` del paquete.

```swift
.package(
    url: "https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package.git",
    from: "0.1.0"
)
```

Añade el producto a la lista `dependencies` del target. En los módulos que solo registran eventos, sustituye `EasyPostHogAnalytics` por `EasyAnalytics`.

```swift
.product(name: "EasyPostHogAnalytics", package: "easy-analytics-swift-package")
```

### Agentes de código

Instala la [guía de integración](../skills/easy-analytics-swift-package-guide/SKILL.md) en tu proyecto.

```sh
npx skills add PaoloProdossimoLopes/easy-analytics-swift-package --skill easy-analytics-swift-package-guide
```

## Uso

Añade `PostHogProjectToken` al `Info.plist` de la app. Define también `PostHogHost` si tu proyecto no usa el host predeterminado del SDK. Crea `EasyPostHogAnalytics` una sola vez al iniciar la app, ya que configura `PostHogSDK.shared`. Desactiva los eventos automáticos de ciclo de vida y de vista de pantalla de PostHog. Registra los que necesites.

```swift
import EasyPostHogAnalytics

let analytics = EasyPostHogAnalytics(bundle: .main)
analytics.trackEvent(Event(name: "home:screen_view", parameters: ["screen_name": "home"]))
```

Sin un token, EasyPostHogAnalytics no configura el SDK. Los eventos solo se envían si la propia app [configura PostHog](https://posthog.com/docs/libraries/ios).

## Desarrollo

Ejecuta estos comandos en la raíz del repositorio.

```sh
swift build
swift test
xcodebuild -scheme EasyAnalytics-Package -destination 'platform=macOS' -testPlan EasyAnalytics test
```
