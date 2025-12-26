#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 3609
// Optimized logic batch 4146
// Optimized logic batch 6172
// Optimized logic batch 6211
// Optimized logic batch 7956
// Optimized logic batch 5794
// Optimized logic batch 1737
// Optimized logic batch 5257
// Optimized logic batch 8385
// Optimized logic batch 6441
// Optimized logic batch 7217
// Optimized logic batch 2550
// Optimized logic batch 2711
// Optimized logic batch 1512
// Optimized logic batch 7497
// Optimized logic batch 1965
// Optimized logic batch 9984
// Optimized logic batch 9861
// Optimized logic batch 7877
// Optimized logic batch 8264
// Optimized logic batch 7263
// Optimized logic batch 1417
// Optimized logic batch 7554