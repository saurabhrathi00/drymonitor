enum RoomSize {
  small('Small Bedroom', '< 150 sq ft'),
  medium('Medium Room', '150 – 250 sq ft'),
  large('Large Hall', '250+ sq ft');

  final String label;
  final String description;
  const RoomSize(this.label, this.description);
}

enum AcType {
  split('Split AC'),
  window('Window AC'),
  portable('Portable AC');

  final String label;
  const AcType(this.label);
}

enum AcCapacity {
  oneTon('1 Ton'),
  onePointFive('1.5 Ton'),
  twoPlus('2+ Ton');

  final String label;
  const AcCapacity(this.label);
}

enum WindowStatus {
  mostlyClosed('Mostly Closed'),
  partiallyOpen('Partially Open'),
  open('Open');

  final String label;
  const WindowStatus(this.label);
}

class RoomInput {
  final RoomSize roomSize;
  final AcType acType;
  final AcCapacity acCapacity;
  final int runtimeHours;
  final WindowStatus windowStatus;

  const RoomInput({
    this.roomSize = RoomSize.medium,
    this.acType = AcType.split,
    this.acCapacity = AcCapacity.onePointFive,
    this.runtimeHours = 8,
    this.windowStatus = WindowStatus.mostlyClosed,
  });

  RoomInput copyWith({
    RoomSize? roomSize,
    AcType? acType,
    AcCapacity? acCapacity,
    int? runtimeHours,
    WindowStatus? windowStatus,
  }) {
    return RoomInput(
      roomSize: roomSize ?? this.roomSize,
      acType: acType ?? this.acType,
      acCapacity: acCapacity ?? this.acCapacity,
      runtimeHours: runtimeHours ?? this.runtimeHours,
      windowStatus: windowStatus ?? this.windowStatus,
    );
  }
}
