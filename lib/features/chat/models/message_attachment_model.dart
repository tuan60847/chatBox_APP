import '../../../../core/models/base_model.dart';
import '../../../../core/models/chat_enums.dart';

class MessageAttachmentModel extends BaseModel {
  final String id;
  final String messageId;
  final AttachmentType type;
  final String fileName;
  final String fileUrl;
  final String? publicId;
  final String? mimeType;
  final String? format;
  final String? fileSize;
  final String? thumbnailUrl;
  final int? width;
  final int? height;
  final int? durationSeconds;

  const MessageAttachmentModel({
    required this.id, required this.messageId, required this.type,
    required this.fileName, required this.fileUrl, this.publicId,
    this.mimeType, this.format, this.fileSize, this.thumbnailUrl,
    this.width, this.height, this.durationSeconds, super.createdAt,
  });

  factory MessageAttachmentModel.fromJson(Map<String, dynamic> json) =>
      MessageAttachmentModel(
        id: BaseModel.parseBigInt(json['id']) ?? '0',
        messageId: BaseModel.parseBigInt(json['messageId']) ?? '0',
        type: enumFromJson(AttachmentType.values, json['type']) ??
            AttachmentType.FILE,
        fileName: json['fileName']?.toString() ?? '',
        fileUrl: json['fileUrl']?.toString() ?? '',
        publicId: BaseModel.parseString(json['publicId']),
        mimeType: BaseModel.parseString(json['mimeType']),
        format: BaseModel.parseString(json['format']),
        fileSize: BaseModel.parseBigInt(json['fileSize']),
        thumbnailUrl: BaseModel.parseString(json['thumbnailUrl']),
        width: BaseModel.parseInt(json['width']),
        height: BaseModel.parseInt(json['height']),
        durationSeconds: BaseModel.parseInt(json['durationSeconds']),
        createdAt: BaseModel.parseDateTime(json['createdAt']),
      );

  @override
  Map<String, dynamic> toJson() => {
        'id': id, 'messageId': messageId, 'type': type.name,
        'fileName': fileName, 'fileUrl': fileUrl, 'publicId': publicId,
        'mimeType': mimeType, 'format': format, 'fileSize': fileSize,
        'thumbnailUrl': thumbnailUrl, 'width': width, 'height': height,
        'durationSeconds': durationSeconds,
        'createdAt': createdAt?.toIso8601String(),
      };
}
