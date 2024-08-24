class BookingDetails {
  String? itemType;
  DateTime? selectedDate;
  String? startTime;
  String? endTime;
  String? selectedBuildingId;
  String? selectedBuildingName;
  String? selectedBuildingAddress;

  BookingDetails({
    this.itemType,
    this.selectedDate,
    this.startTime,
    this.endTime,
    this.selectedBuildingId,
    this.selectedBuildingName,
    this.selectedBuildingAddress,
  });

  @override
  String toString() {
    return 'BookingDetails(itemType: $itemType, selectedDate: $selectedDate, startTime: $startTime, endTime: $endTime, selectedBuildingId: $selectedBuildingId) selectedBuildingName: $selectedBuildingName) selectedBuildingAddress: $selectedBuildingAddress)';
  }
}
