import 'package:dartz/dartz.dart';
import 'package:goldy/core/networking/api_constants.dart';
import 'package:goldy/core/networking/dio_helper.dart';
import 'package:goldy/features/gold/data/model/gold_model.dart';

class Repo {
  Future<Either<String, Model>> getGold() async {
    try {
      final res = await DioHelper.getData(endPoint: ApiConstants.goldEndPoint);
      return right(Model.fromJson(res.data));
    } catch (e) {
      return left(e.toString());
    }
  }

}
