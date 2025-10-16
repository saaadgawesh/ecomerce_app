// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:ecommerce_app/core/di/servicelocator/servicelocator.dart'
    as _i921;
import 'package:ecommerce_app/feature/Data/cart/datasource/cart_api_remote_data_source.dart'
    as _i779;
import 'package:ecommerce_app/feature/Data/cart/datasource/cart_remote_data_source.dart'
    as _i575;
import 'package:ecommerce_app/feature/Data/cart/domain/usecases/Add_to_cart.dart'
    as _i400;
import 'package:ecommerce_app/feature/Data/cart/domain/usecases/Delete_From_Cart.dart'
    as _i924;
import 'package:ecommerce_app/feature/Data/cart/domain/usecases/Get_Cart.dart'
    as _i663;
import 'package:ecommerce_app/feature/Data/cart/domain/usecases/Update_Cart.dart'
    as _i66;
import 'package:ecommerce_app/feature/Data/cart/repository/cart_repository.dart'
    as _i1031;
import 'package:ecommerce_app/feature/Data/cart/repository/cart_repository_impl.dart'
    as _i267;
import 'package:ecommerce_app/feature/Data/category/dataSource/remote/category_api_remote_data_source.dart'
    as _i205;
import 'package:ecommerce_app/feature/Data/category/dataSource/remote/category_remote_data_source.dart'
    as _i624;
import 'package:ecommerce_app/feature/Data/category/domain/useCases/get_categories.dart'
    as _i463;
import 'package:ecommerce_app/feature/Data/category/repository/category_implem.dart'
    as _i958;
import 'package:ecommerce_app/feature/Data/category/repository/category_repository.dart'
    as _i122;
import 'package:ecommerce_app/feature/Data/product/dataSource/product_api_remote_data_source.dart'
    as _i569;
import 'package:ecommerce_app/feature/Data/product/dataSource/product_remote_data_source.dart'
    as _i503;
import 'package:ecommerce_app/feature/Data/product/domain/usecases/get_product.dart'
    as _i725;
import 'package:ecommerce_app/feature/Data/product/repository/product_impl_repository.dart'
    as _i236;
import 'package:ecommerce_app/feature/Data/product/repository/product_repository.dart'
    as _i553;
import 'package:ecommerce_app/feature/view_model/cart_cubit/cart_cubit.dart'
    as _i461;
import 'package:ecommerce_app/feature/view_model/category_cubit/category_cubit.dart'
    as _i553;
import 'package:ecommerce_app/feature/view_model/product_cubit/product_cubit.dart'
    as _i144;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.singleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i503.ProductRemoteDataSource>(
      () => _i569.ProductApiRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i575.CartRemoteDataSource>(
      () => _i779.CartApiRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i725.GetProduct>(
      () => _i725.GetProduct(gh<_i553.ProductRepository>()),
    );
    gh.lazySingleton<_i624.CategoryRemoteDataSource>(
      () => _i205.CategoryApiRemoteDataSource(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i122.CategoryRepository>(
      () => _i958.CategoryRepoImpl(gh<_i624.CategoryRemoteDataSource>()),
    );
    gh.lazySingleton<_i1031.CartRepository>(
      () => _i267.CartRepositoryImpl(gh<_i575.CartRemoteDataSource>()),
    );
    gh.lazySingleton<_i463.GetCategories>(
      () => _i463.GetCategories(gh<_i122.CategoryRepository>()),
    );
    gh.lazySingleton<_i236.ProductImplRepository>(
      () => _i236.ProductImplRepository(gh<_i503.ProductRemoteDataSource>()),
    );
    gh.factory<_i144.ProductCubit>(
      () => _i144.ProductCubit(gh<_i236.ProductImplRepository>()),
    );
    gh.lazySingleton<_i400.AddToCart>(
      () => _i400.AddToCart(gh<_i1031.CartRepository>()),
    );
    gh.lazySingleton<_i663.GetCart>(
      () => _i663.GetCart(gh<_i1031.CartRepository>()),
    );
    gh.lazySingleton<_i66.UpdateCart>(
      () => _i66.UpdateCart(gh<_i1031.CartRepository>()),
    );
    gh.lazySingleton<_i924.DeleteFromCart>(
      () => _i924.DeleteFromCart(gh<_i1031.CartRepository>()),
    );
    gh.factory<_i461.CartCubit>(
      () => _i461.CartCubit(
        gh<_i400.AddToCart>(),
        gh<_i924.DeleteFromCart>(),
        gh<_i663.GetCart>(),
        gh<_i66.UpdateCart>(),
      ),
    );
    gh.lazySingleton<_i553.CategoryCubit>(
      () => _i553.CategoryCubit(gh<_i463.GetCategories>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i921.RegisterModule {}
