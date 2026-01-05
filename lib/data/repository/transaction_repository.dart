import 'package:money_app/data/model/transaction.dart';
import 'package:money_app/data/service/httpservice.dart';

class TransactionRepository {
  final HttpService? httpService;

  TransactionRepository(this.httpService);
  Future<GetTransactionResponse> getTransactions() async {
    final response = await httpService.get('transactions');
    if (response.statusCode == 200) {
      final responseData = GetCategoryResponse.fromJson(response.body);
      return responseData;
    } else {
      final errorResponse = GetCategoryResponse.fromJson(response.body);
      return errorResponse;

    } 
  }
}