import 'package:dartz/dartz.dart';

import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/dio_helper.dart';
import '../../../gold/data/model/gold_model.dart';

class SilverRepo{

  Future<Either<String, Model>> getSilver() async {
    try {
      final res = await DioHelper.getData(endPoint: ApiConstants.silverEndPoint);
      return right(Model.fromJson(res.data));
    } catch (e) {
      return left(e.toString());
    }
  }
}