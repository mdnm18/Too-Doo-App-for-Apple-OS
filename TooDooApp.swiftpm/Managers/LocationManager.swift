import Foundation
import CoreLocation
import UserNotifications

@Observable
class LocationManager: NSObject, CLLocationManagerDelegate {
    static let shared = LocationManager()
    private let manager = CLLocationManager()
    
    var isAuthorized = false
    
    override private init() {
        super.init()
        manager.delegate = self
    }
    
    func requestAuthorization() {
        manager.requestWhenInUseAuthorization()
    }
    
    func startMonitoring(for task: TaskItem) {
        guard let lat = task.latitude, let lon = task.longitude, task.hasLocationReminder, !task.isCompleted else { return }
        let center = CLLocationCoordinate2D(latitude: lat, longitude: lon)
        // 100 meters radius
        let region = CLCircularRegion(center: center, radius: 100, identifier: task.id.uuidString)
        region.notifyOnEntry = true
        region.notifyOnExit = false
        
        manager.startMonitoring(for: region)
    }
    
    func stopMonitoring(for taskID: UUID) {
        let regions = manager.monitoredRegions
        for region in regions {
            if region.identifier == taskID.uuidString {
                manager.stopMonitoring(for: region)
            }
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didEnterRegion region: CLRegion) {
        // Trigger a local notification when entering region
        let content = UNMutableNotificationContent()
        content.title = "Location Reminder"
        content.body = "You are near your task location!"
        content.sound = .default
        
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil)
        UNUserNotificationCenter.current().add(request)
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        isAuthorized = manager.authorizationStatus == .authorizedAlways || manager.authorizationStatus == .authorizedWhenInUse
    }
}
