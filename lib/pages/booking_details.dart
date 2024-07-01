class BookingDetails {
  String? itemType;
  DateTime? selectedDate;
  String? startTime;
  String? endTime;
  String? selectedBuildingId;

  BookingDetails({
    this.itemType,
    this.selectedDate,
    this.startTime,
    this.endTime,
    this.selectedBuildingId,
  });

  @override
  String toString() {
    return 'BookingDetails(itemType: $itemType, selectedDate: $selectedDate, startTime: $startTime, endTime: $endTime, selectedBuildingId: $selectedBuildingId)';
  }
}
