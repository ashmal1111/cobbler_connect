import 'dart:collection';

class RateLimiter {
  final int maxRequests;
  final Duration timeWindow;
  final Map<String, Queue<DateTime>> _requests = {};
  
  RateLimiter({required this.maxRequests, required this.timeWindow});
  
  bool isAllowed(String key) {
    final now = DateTime.now();
    _requests.putIfAbsent(key, () => Queue<DateTime>());
    
    final queue = _requests[key]!;
    
    // Remove old requests outside time window
    while (queue.isNotEmpty && now.difference(queue.first) > timeWindow) {
      queue.removeFirst();
    }
    
    if (queue.length < maxRequests) {
      queue.add(now);
      return true;
    }
    
    return false;
  }
  
  void reset(String key) {
    _requests[key]?.clear();
  }
  
  int getRemainingRequests(String key) {
    final now = DateTime.now();
    final queue = _requests[key];
    if (queue == null) return maxRequests;
    
    while (queue.isNotEmpty && now.difference(queue.first) > timeWindow) {
      queue.removeFirst();
    }
    
    return maxRequests - queue.length;
  }
  
  Duration getWaitTime(String key) {
    final now = DateTime.now();
    final queue = _requests[key];
    if (queue == null || queue.length < maxRequests) {
      return Duration.zero;
    }
    
    final oldestRequest = queue.first;
    final waitTime = timeWindow - now.difference(oldestRequest);
    return waitTime > Duration.zero ? waitTime : Duration.zero;
  }
}

// Specific rate limiters for different actions
class LoginRateLimiter extends RateLimiter {
  LoginRateLimiter() : super(maxRequests: 5, timeWindow: const Duration(minutes: 15));
}

class OtpRateLimiter extends RateLimiter {
  OtpRateLimiter() : super(maxRequests: 3, timeWindow: const Duration(minutes: 5));
}

class PaymentRateLimiter extends RateLimiter {
  PaymentRateLimiter() : super(maxRequests: 10, timeWindow: const Duration(hours: 1));
}
