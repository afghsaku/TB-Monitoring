import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tb_monitoring/core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/stock_entry_dto.dart';

final stockRemoteDataSourceProvider = Provider<StockRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return StockRemoteDataSourceImpl(dioClient);
});

abstract class StockRemoteDataSource {
  Future<SyncStockResponseDto> syncStockEntries(SyncStockRequestDto request);
}

class StockRemoteDataSourceImpl implements StockRemoteDataSource {
  final DioClient _dioClient;

  StockRemoteDataSourceImpl(this._dioClient);

  @override
  Future<SyncStockResponseDto> syncStockEntries(SyncStockRequestDto request) async {
    final response = await _dioClient.post(
      ApiEndpoints.addStock,
      data: request.toJson(),
    );

    final data = response.data;
    if (data is Map<String, dynamic>) {
      final dto = SyncStockResponseDto.fromJson(data);
      if (dto.status == 0 || dto.statusCode != 200) {
        throw Exception(dto.message.isNotEmpty ? dto.message : 'Failed to sync stock entries.');
      }
      return dto;
    } else {
      throw Exception('Invalid server response format.');
    }
  }
}
