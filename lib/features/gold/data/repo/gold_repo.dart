import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/dio_helper.dart';
import '../models/gold_model.dart';

class GoldRepo {
  Future<Either<String, GoldModel>> fetchGoldPrice() async {
    try {
      final response = await DioHelper.dio.get(ApiConstants.priceXau);
      final model = GoldModel.fromJson(response.data as Map<String, dynamic>);
      return Right(model);
    } on DioException catch (e) {
      return Left(e.message ?? 'Error');
    }
  }
}
