#if Git
    import Calendar_Gregorian
    public import IETF_RFC_3339
    public import Time

    extension IETF.RFC.`3339`.DateTime {
        public init(_ instant: Time.Instant) {
            let moment: Calendar.Gregorian.Moment
            do throws(Calendar.Gregorian.Moment.Error) {
                moment = try Calendar.Gregorian.Moment(secondsSinceEpoch: instant.seconds, nanoseconds: instant.nanoseconds)
            } catch {
                moment = Calendar.Gregorian.Moment(secondsSinceEpoch: instant.seconds)
            }
            self.init(time: moment, offset: .utc)
        }
    }
#endif
