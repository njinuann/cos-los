import '../constants/Constants.dart';

/// Model for images returned by the FCI (Fetch Customer WF Images) endpoint.
/// Contains base64-encoded ID front, ID back, passport/photo, and signature.
class CustomerWFImages {
  final String idImageFront;
  final String idImageBack;
  final String photo;
  final String signature;

  CustomerWFImages({
    required this.idImageFront,
    required this.idImageBack,
    required this.photo,
    required this.signature,
  });

  factory CustomerWFImages.fromJson(Map<String, dynamic> json) {
    return CustomerWFImages(
      idImageFront: json[Constants.ID_IMAGE_FRONT] ?? "",
      idImageBack: json[Constants.ID_IMAGE_BACK] ?? "",
      photo: json[Constants.PHOTO] ?? "",
      signature: json[Constants.SIGNATURE] ?? "",
    );
  }
}
