[English](../README.md) · **Português (Brasil)** · [Español](README.es.md)

[![Swift Package Manager](https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package/actions/workflows/build_and_test_packages.yml/badge.svg)](https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package/actions/workflows/build_and_test_packages.yml)

# EasyAnalytics

Registre eventos de analytics em Swift sem acoplar suas features a um SDK de analytics.

Requer Swift 6.4+ e iOS 15+, macOS 12+, tvOS 15+, watchOS 10+ ou visionOS 1+.

| Produto | Finalidade |
| --- | --- |
| `EasyAnalytics` | Define o protocolo `Analytics` e o tipo `Event`. |
| `EasyPostHogAnalytics` | Envia eventos ao PostHog. |

## Instalação

### Xcode

1. Acesse **File → Add Package Dependencies…** e cole `https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package.git`.
2. Em **Dependency Rule**, selecione **Up to Next Major Version** e digite `0.1.0`.
3. Adicione `EasyPostHogAnalytics` ao target do app e `EasyAnalytics` aos módulos que só registram eventos.

### Swift Package Manager

No `Package.swift`, adicione o EasyAnalytics à lista `dependencies` do pacote.

```swift
.package(
    url: "https://github.com/PaoloProdossimoLopes/easy-analytics-swift-package.git",
    from: "0.1.0"
)
```

Adicione o produto à lista `dependencies` do target. Nos módulos que só registram eventos, troque `EasyPostHogAnalytics` por `EasyAnalytics`.

```swift
.product(name: "EasyPostHogAnalytics", package: "easy-analytics-swift-package")
```

### Agentes de código

Instale o [guia de integração](../skills/easy-analytics-swift-package-guide/SKILL.md) no seu projeto.

```sh
npx skills add PaoloProdossimoLopes/easy-analytics-swift-package --skill easy-analytics-swift-package-guide
```

## Uso

Adicione `PostHogProjectToken` ao `Info.plist` do app. Defina também `PostHogHost` se o seu projeto não usar o host padrão do SDK. Crie o `EasyPostHogAnalytics` uma vez ao iniciar o app, pois ele configura o `PostHogSDK.shared`. Ele desativa os eventos automáticos de ciclo de vida e de visualização de tela do PostHog. Registre os que você precisar.

```swift
import EasyPostHogAnalytics

let analytics = EasyPostHogAnalytics(bundle: .main)
analytics.trackEvent(Event(name: "home:screen_view", parameters: ["screen_name": "home"]))
```

Sem um token, o EasyPostHogAnalytics não configura o SDK. Os eventos só são enviados se o próprio app [configurar o PostHog](https://posthog.com/docs/libraries/ios).

## Desenvolvimento

Execute estes comandos na raiz do repositório.

```sh
swift build
swift test
xcodebuild -scheme EasyAnalytics-Package -destination 'platform=macOS' -testPlan EasyAnalytics test
```
