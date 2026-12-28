import EasyMock
@testable import EasyPostHogAnalytics
import Testing

@Suite("EasyPostHogAnalytics")
struct EasyPostHogAnalyticsTests {
    @Test
    func `should capture the original event name and parameters once`() {
        let capture = Mock<Event, Void>()
        let sut: any Analytics = EasyPostHogAnalytics { name, parameters in
            capture.synchronize(Event(name: name, parameters: parameters))
        }

        sut.trackEvent(Event(name: "opened", parameters: ["screen": "home"]))

        #expect(capture.spies == [Event(name: "opened", parameters: ["screen": "home"])])
    }
}
