
class Time{
  int _day = 0;
  int _hour = 0;
  int _minutes = 0;
  int _seconds = 0;
  int _milliseconds = 0;

  Time(this._day, this._hour, this._minutes, this._seconds);
  Time.milliseconds(this._milliseconds){
    converter(this._milliseconds);
  }

  Time converter(int milliseconds){
    const int msecPerSec = 1000;
    const int msecPerMin = 60 * msecPerSec;
    const int msecPerHour = 60 * msecPerMin;
    const int msecPerDay = 24 * msecPerHour;

    _day = (milliseconds / msecPerDay).toInt();
    int leftoverMsec = milliseconds % msecPerDay;

    _hour = (leftoverMsec / msecPerHour).toInt();
    leftoverMsec = leftoverMsec % msecPerHour;

    _minutes = (leftoverMsec / msecPerMin).toInt();
    leftoverMsec = leftoverMsec % msecPerMin;

    _seconds = (leftoverMsec / msecPerSec).toInt();

    return Time(_day, _hour, _minutes, _seconds);
  }

  @override
  String toString() {
    return '${_day}day, ${_hour}hour, ${_minutes}min, ${_seconds}sec';
  }
  
}

class MyDuration {

  int _milliseconds;

  MyDuration(this._milliseconds);
  MyDuration.fromHours(int hours): _milliseconds = (hours >= 0 ? 3600000 * hours : 0);
  MyDuration.fromMinutes(int minutes) : _milliseconds = (minutes >= 0 ? 60000 * minutes : 0); 
  MyDuration.fromSeconds(int seconds) : _milliseconds = (seconds >=0 ? 1000 * seconds : 0);

  bool operator >(MyDuration duration){
    return this._milliseconds > duration._milliseconds;
  }

  Time operator +(MyDuration duration){
    return Time.milliseconds(this._milliseconds + duration._milliseconds);
  }

  Time operator -(MyDuration duration){
    if(this._milliseconds < duration._milliseconds){
      throw Exception('duration 1 is shorter than duration 2');
    }
    else{
      return Time.milliseconds(this._milliseconds - duration._milliseconds);
    }
  }


  // Display the duration in a readable format
  @override
  String toString() {
    int seconds = (_milliseconds / 1000).round();
    int minutes = (seconds / 60).floor();
    seconds = seconds % 60;
    int hours = (minutes / 60).floor();
    minutes = minutes % 60;
    return '$hours hours, $minutes minutes, $seconds seconds';
  }
}

void main() {
  MyDuration duration1 = MyDuration.fromHours(3); // 3 hours
  MyDuration duration2 = MyDuration.fromMinutes(45); // 45 minutes
  print(duration1 + duration2); // 3 hours, 45 minutes, 0 seconds
  print(duration1>duration2); //true

  try {
    print(duration2 - duration1); // This will throw an exception
  } catch (e) {
    print(e); 
  }
}


