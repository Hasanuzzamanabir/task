class UploadResponseModel{
  final String message;
  UploadResponseModel({required this.message});
  factory UploadResponseModel.fromJson(Map<String,dynamic>json){
    return UploadResponseModel(
      message: json['message'] as String? ?? 'File uploaded successfully',
    );
  }
}
