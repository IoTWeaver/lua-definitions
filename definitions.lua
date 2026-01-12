---@meta
if _G.__DEFINITIONS_LOADED then
	return
end
_G.__DEFINITIONS_LOADED = true

-- ============================================
-- EventBus
-- ============================================

---@class EventBus
EventBus = {}

---@class EventBus.ScalarEvent
---@field sourceId integer The source ID of the event
---@field value integer The current scalar value (int64_t)
---@field previousValue integer The previous scalar value
---@field timestamp integer The timestamp in microseconds

---@class EventBus.BytesEvent
---@field sourceId integer The source ID of the event
---@field value integer[] Array of byte values (1-indexed)
---@field length integer Number of bytes in value array
---@field previousValue integer[] Array of previous byte values (1-indexed)
---@field previousLength integer Number of bytes in previousValue array
---@field timestamp integer The timestamp in microseconds

---@class EventBus.TextEvent
---@field sourceId integer The source ID of the event
---@field value string The current text value
---@field length integer Length of the text value
---@field previousValue string The previous text value
---@field previousLength integer Length of the previous text value
---@field timestamp integer The timestamp in microseconds

---@class EventBus.StateEvent
---@field sourceId integer The source ID of the event
---@field value integer The current state value (int64_t)
---@field previousValue integer The previous state value
---@field timestamp integer The timestamp in microseconds

---Subscribe to scalar events (analog/digital sensors, int64 values)
---@param sourceId integer The source ID to subscribe to
---@param callback fun(event: EventBus.ScalarEvent) The callback function
function EventBus.subscribeScalar(sourceId, callback) end

---Subscribe to bytes events (SPI/I2C sensor data)
---@param sourceId integer The source ID to subscribe to
---@param callback fun(event: EventBus.BytesEvent) The callback function
function EventBus.subscribeBytes(sourceId, callback) end

---Subscribe to text events (MODBUS, NMEA, JSON strings)
---@param sourceId integer The source ID to subscribe to
---@param callback fun(event: EventBus.TextEvent) The callback function
function EventBus.subscribeText(sourceId, callback) end

---Subscribe to state events (internal state changes)
---@param sourceId integer The source ID to subscribe to
---@param callback fun(event: EventBus.StateEvent) The callback function
function EventBus.subscribeState(sourceId, callback) end

-- ============================================
-- Sensor
-- ============================================

---@class Sensor
Sensor = {}

---Get a sensor by ID
---@param id integer The sensor ID
---@return Sensor|nil The sensor object or nil if not found
function Sensor.get(id) end

---Get the total number of sensors
---@return integer The number of sensors
function Sensor.count() end

---Get the sensor name
---@return string The sensor name
function Sensor:getName() end

---Get the sensor ID
---@return integer The sensor ID
function Sensor:getId() end

---Check if the sensor is enabled
---@return boolean True if enabled
function Sensor:isEnabled() end

---Set the sensor enabled state
---@param enabled boolean Enable or disable the sensor
function Sensor:setEnabled(enabled) end

---Check if the sensor is running
---@return boolean True if running
function Sensor:isRunning() end

---Check if the sensor is paused
---@return boolean True if paused
function Sensor:isPaused() end

---Start the sensor
function Sensor:start() end

---Stop the sensor
function Sensor:stop() end

---Pause the sensor
function Sensor:pause() end

---Resume the sensor
function Sensor:resume() end

---Reset the sensor timer
function Sensor:resetTimer() end

-- ============================================
-- Device
-- ============================================

---@class Device
Device = {}

---Get a device by ID
---@param id integer The device ID
---@return Device|nil The device object or nil if not found
function Device.get(id) end

---Get the total number of devices
---@return integer The number of devices
function Device.count() end

---Get the device name
---@return string The device name
function Device:getName() end

---Get the device ID
---@return integer The device ID
function Device:getId() end

---Get the device state
---@return integer The current state
function Device:getState() end

---Set the device state
---@param state integer The new state value
function Device:setState(state) end

---Check if the device is enabled
---@return boolean True if enabled
function Device:isEnabled() end

---Toggle the device enable state
function Device:toggleEnable() end

---Start the device
function Device:start() end

-- ============================================
-- Utils
-- ============================================
---@class Utils
Utils = {}

---Get time since boot in microseconds
---@return integer time_us Time in microseconds since system boot
function Utils.getTimeSinceBoot() end

---Get current time in milliseconds since Unix epoch
---Returns nil and error message if time is not synchronized (sync is done automatically via SNTP in background)
---@return integer|nil timestamp Current time in milliseconds since Unix epoch, or nil on error
---@return string|nil error Error message if time retrieval failed
function Utils.getTime() end

---Sleep for specified milliseconds
---@param ms integer Duration to sleep in milliseconds (must be non-negative)
function Utils.sleep(ms) end

-- ============================================
-- Log
-- ============================================

---@class Log
Log = {}

---Log an info message (cyan color)
---@param message string The message to log
function Log.info(message) end

---Log a warning message (yellow color)
---@param message string The message to log
function Log.warn(message) end

---Log an error message (red color)
---@param message string The message to log
function Log.error(message) end

---Log a success message (bright green color)
---@param message string The message to log
function Log.success(message) end
