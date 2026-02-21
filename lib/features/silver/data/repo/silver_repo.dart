import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/dio_helper.dart';
import '../models/silver_model.dart';

class SilverRepo {
  Future<Either<String, SilverModel>> fetchSilverPrice() async {
    try {
      final response = await DioHelper.dio.get(ApiConstants.priceXag);
      final model = SilverModel.fromJson(response.data as Map<String, dynamic>);
      return Right(model);
    } on DioException catch (e) {
      return Left(e.message ?? 'Error');
    }
  }
}
