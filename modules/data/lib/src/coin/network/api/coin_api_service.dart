import 'package:data/src/coin/models/coin_balance/coin_balance_dto.dart';
import 'package:data/src/coin/models/coin_order/coin_order_dto.dart';
import 'package:data/src/coin/models/coin_order_page/coin_order_page_dto.dart';
import 'package:data/src/coin/models/coin_partner/coin_partner_dto.dart';
import 'package:data/src/coin/models/coin_product_detail/coin_product_detail_dto.dart';
import 'package:data/src/coin/models/coin_product_page/coin_product_page_dto.dart';
import 'package:data/src/coin/models/coin_purchase/coin_purchase_dto.dart';
import 'package:data/src/coin/models/coin_status/coin_status_dto.dart';
import 'package:data/src/coin/models/coin_transaction_page/coin_transaction_page_dto.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:shared/shared.dart';

part 'coin_api_service.g.dart';

@injectable
@RestApi()
abstract class CoinApiService {
  @factoryMethod
  factory CoinApiService(Dio dio) = _CoinApiService;

  @GET("rewards/status")
  Future<CoinStatusDto> status();

  @GET("rewards/balance")
  Future<CoinBalanceDto> balance();

  @GET("rewards/transactions")
  Future<CoinTransactionPageDto> transactions({
    @Query("page") required int page,
    @Query("pageSize") required int pageSize,
  });

  @GET("rewards/partners")
  Future<List<CoinPartnerDto>> partners();

  @GET("rewards/products")
  Future<CoinProductPageDto> products({
    @Query("page") required int page,
    @Query("pageSize") required int pageSize,
  });

  @GET("rewards/products/{productId}")
  Future<CoinProductDetailDto> product({
    @Path("productId") required int productId,
  });

  @POST("rewards/products/{productId}/purchase")
  Future<CoinPurchaseDto> purchase({
    @Path("productId") required int productId,
    @Header("Idempotency-Key") required String idempotencyKey,
  });

  @GET("rewards/orders")
  Future<CoinOrderPageDto> orders({
    @Query("page") required int page,
    @Query("pageSize") required int pageSize,
  });

  @GET("rewards/orders/{orderId}")
  Future<CoinOrderDto> order({@Path("orderId") required int orderId});
}
