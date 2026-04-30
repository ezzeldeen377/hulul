// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/data/datasources/auth_remote_data_source.dart'
    as _i107;
import '../../features/auth/data/repositories/auth_repository.dart' as _i573;
import '../../features/auth/presentation/cubit/active_account/active_account_cubit.dart'
    as _i215;
import '../../features/auth/presentation/cubit/create_password/create_password_cubit.dart'
    as _i104;
import '../../features/auth/presentation/cubit/edit_profile/edit_profile_cubit.dart'
    as _i687;
import '../../features/auth/presentation/cubit/login/login_cubit.dart' as _i264;
import '../../features/auth/presentation/cubit/reset_password/reset_password_cubit.dart'
    as _i260;
import '../../features/auth/presentation/cubit/verify/verify_cubit.dart'
    as _i1054;
import '../../features/calender/data/data_source/calender_data_source.dart'
    as _i302;
import '../../features/calender/data/repository/calender_repository.dart'
    as _i693;
import '../../features/calender/domain/usecase/get_tasks_for_day_usecase.dart'
    as _i628;
import '../../features/calender/domain/usecase/get_tasks_for_month_usecase.dart'
    as _i1037;
import '../../features/calender/domain/usecase/get_tasks_for_week_usecase.dart'
    as _i833;
import '../../features/calender/domain/usecase/get_waiting_orders_usecase.dart'
    as _i1031;
import '../../features/calender/presentation/cubit/calender_cubit.dart'
    as _i359;
import '../../features/calender/presentation/cubit/tracking/tracking_cubit.dart'
    as _i969;
import '../../features/complaints/data/datasources/complaint_remote_data_source.dart'
    as _i377;
import '../../features/complaints/data/repositories/complaint_repository.dart'
    as _i8;
import '../../features/complaints/presentation/cubit/complaint_details_cubit.dart'
    as _i693;
import '../../features/complaints/presentation/cubit/complaints_cubit.dart'
    as _i626;
import '../../features/complaints/presentation/cubit/create_complaint_cubit.dart'
    as _i756;
import '../../features/main/data/datasources/main_data_source.dart' as _i594;
import '../../features/main/data/repositories/main_repository.dart' as _i1027;
import '../../features/main/data/repositories/offer_repository.dart' as _i421;
import '../../features/main/presentation/bloc/home/home_cubit.dart' as _i248;
import '../../features/main/presentation/bloc/main/main_cubit.dart' as _i847;
import '../../features/main/presentation/bloc/offer/offer_cubit.dart' as _i817;
import '../../features/main/presentation/bloc/request_service/request_service_cubit.dart'
    as _i290;
import '../../features/notifications/data/datasources/notifications_remote_data_source.dart'
    as _i951;
import '../../features/notifications/data/repository/notifications_repository.dart'
    as _i393;
import '../../features/notifications/presentation/cubit/notifications_cubit.dart'
    as _i405;
import '../../features/orders/data/data_source/orders_remote_data_source.dart'
    as _i1027;
import '../../features/orders/data/repository/orders_repository.dart' as _i1043;
import '../../features/orders/domain/usecase/get_complete_orders_usecase.dart'
    as _i64;
import '../../features/orders/domain/usecase/get_orders_usecase.dart' as _i207;
import '../../features/orders/domain/usecase/get_pending_orders_usecase.dart'
    as _i100;
import '../../features/orders/domain/usecase/get_waiting_orders_usecase.dart'
    as _i801;
import '../../features/orders/presentation/cubits/orders/orders_cubit.dart'
    as _i684;
import '../../features/settings/data/data_source/settings_data_source.dart'
    as _i393;
import '../../features/settings/data/repository/settings_repository.dart'
    as _i87;
import '../../features/settings/presentation/cubit/change_password/change_password_cubit.dart'
    as _i1039;
import '../../features/settings/presentation/cubit/contracts/contracts_cubit.dart'
    as _i60;
import '../../features/settings/presentation/cubit/payments/payments_cubit.dart'
    as _i1030;
import '../../features/settings/presentation/cubit/peronal_info/personal_info_cubit.dart'
    as _i633;
import '../config/global_cubit/general_cubit.dart' as _i333;
import '../services/network_services.dart' as _i642;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i642.NetworkServices>(() => _i642.NetworkServices());
    gh.factory<_i302.CalenderDataSource>(
      () => _i302.CalenderDataSourceImpl(gh<_i642.NetworkServices>()),
    );
    gh.factory<_i693.CalenderRepository>(
      () => _i693.CalenderRepositoryImpl(gh<_i302.CalenderDataSource>()),
    );
    gh.factory<_i1027.OrdersRemoteDataSource>(
      () => _i1027.OrdersRemoteDataSourceImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.factory<_i107.AuthRemoteDataSource>(
      () => _i107.AuthRemoteDataSourceImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.factory<_i393.SettingsDataSource>(
      () => _i393.SettingsDataSourceImpl(gh<_i642.NetworkServices>()),
    );
    gh.factory<_i377.ComplaintRemoteDataSource>(
      () => _i377.ComplaintRemoteDataSourceImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.factory<_i594.MainDataSource>(
      () => _i594.MainDataSourceImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.factory<_i628.GetTasksForDayUsecase>(
      () => _i628.GetTasksForDayUsecase(
        ordersRepository: gh<_i693.CalenderRepository>(),
      ),
    );
    gh.factory<_i833.GetTasksForWeekUsecase>(
      () => _i833.GetTasksForWeekUsecase(
        ordersRepository: gh<_i693.CalenderRepository>(),
      ),
    );
    gh.factory<_i1037.GetTasksForMonthUsecase>(
      () => _i1037.GetTasksForMonthUsecase(
        ordersRepository: gh<_i693.CalenderRepository>(),
      ),
    );
    gh.factory<_i951.NotificationsRemoteDataSource>(
      () => _i951.NotificationsRemoteDataSourceImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.factory<_i87.SettingsRepository>(
      () => _i87.SettingsRepositoryImpl(gh<_i393.SettingsDataSource>()),
    );
    gh.factory<_i1027.MainRepository>(
      () =>
          _i1027.MainRepositoryImpl(mainDataSource: gh<_i594.MainDataSource>()),
    );
    gh.factory<_i421.OfferRepository>(
      () => _i421.OfferRepositoryImpl(
        networkServices: gh<_i642.NetworkServices>(),
      ),
    );
    gh.factory<_i573.AuthRepository>(
      () => _i573.AuthRepositoryImpl(
        dataSource: gh<_i107.AuthRemoteDataSource>(),
      ),
    );
    gh.factory<_i633.PersonalInfoCubit>(
      () => _i633.PersonalInfoCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i1039.ChangePasswordCubit>(
      () => _i1039.ChangePasswordCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i260.ResetPasswordCubit>(
      () => _i260.ResetPasswordCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i1054.VerifyCubit>(
      () => _i1054.VerifyCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i687.EditProfileCubit>(
      () => _i687.EditProfileCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i104.CreatePasswordCubit>(
      () => _i104.CreatePasswordCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i215.ActiveAccountCubit>(
      () => _i215.ActiveAccountCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i264.LoginCubit>(
      () => _i264.LoginCubit(gh<_i573.AuthRepository>()),
    );
    gh.factory<_i847.MainCubit>(
      () => _i847.MainCubit(gh<_i1027.MainRepository>()),
    );
    gh.factory<_i1030.PaymentsCubit>(
      () => _i1030.PaymentsCubit(gh<_i87.SettingsRepository>()),
    );
    gh.factory<_i60.ContractsCubit>(
      () => _i60.ContractsCubit(gh<_i87.SettingsRepository>()),
    );
    gh.factory<_i359.CalenderCubit>(
      () => _i359.CalenderCubit(
        gh<_i628.GetTasksForDayUsecase>(),
        gh<_i833.GetTasksForWeekUsecase>(),
        gh<_i1037.GetTasksForMonthUsecase>(),
      ),
    );
    gh.factory<_i1043.OrdersRepository>(
      () => _i1043.OrdersRepositoryImpl(
        remoteDataSource: gh<_i1027.OrdersRemoteDataSource>(),
      ),
    );
    gh.factory<_i8.ComplaintRepository>(
      () => _i8.ComplaintRepositoryImpl(
        dataSource: gh<_i377.ComplaintRemoteDataSource>(),
      ),
    );
    gh.factory<_i248.HomeCubit>(
      () => _i248.HomeCubit(
        gh<_i1043.OrdersRepository>(),
        gh<_i1027.MainRepository>(),
      ),
    );
    gh.factory<_i817.OfferCubit>(
      () => _i817.OfferCubit(offerRepository: gh<_i421.OfferRepository>()),
    );
    gh.factory<_i969.TrackingCubit>(
      () => _i969.TrackingCubit(gh<_i1043.OrdersRepository>()),
    );
    gh.factory<_i393.NotificationsRepository>(
      () => _i393.NotificationsRepositoryImpl(
        remoteDataSource: gh<_i951.NotificationsRemoteDataSource>(),
      ),
    );
    gh.factory<_i405.NotificationsCubit>(
      () => _i405.NotificationsCubit(gh<_i393.NotificationsRepository>()),
    );
    gh.factory<_i290.RequestServiceCubit>(
      () => _i290.RequestServiceCubit(gh<_i1043.OrdersRepository>()),
    );
    gh.factory<_i1031.GetWaitingOrdersUsecase>(
      () => _i1031.GetWaitingOrdersUsecase(
        ordersRepository: gh<_i1043.OrdersRepository>(),
      ),
    );
    gh.factory<_i207.GetOrdersUsecase>(
      () => _i207.GetOrdersUsecase(
        ordersRepository: gh<_i1043.OrdersRepository>(),
      ),
    );
    gh.factory<_i100.GetPendingOrdersUsecase>(
      () => _i100.GetPendingOrdersUsecase(
        ordersRepository: gh<_i1043.OrdersRepository>(),
      ),
    );
    gh.factory<_i64.GetCompleteOrdersUsecase>(
      () => _i64.GetCompleteOrdersUsecase(
        ordersRepository: gh<_i1043.OrdersRepository>(),
      ),
    );
    gh.factory<_i801.GetWaitingOrdersUsecase>(
      () => _i801.GetWaitingOrdersUsecase(
        ordersRepository: gh<_i1043.OrdersRepository>(),
      ),
    );
    gh.factory<_i693.ComplaintDetailsCubit>(
      () => _i693.ComplaintDetailsCubit(gh<_i8.ComplaintRepository>()),
    );
    gh.factory<_i626.ComplaintsCubit>(
      () => _i626.ComplaintsCubit(gh<_i8.ComplaintRepository>()),
    );
    gh.factory<_i756.CreateComplaintCubit>(
      () => _i756.CreateComplaintCubit(gh<_i8.ComplaintRepository>()),
    );
    gh.factory<_i684.OrdersCubit>(
      () => _i684.OrdersCubit(
        gh<_i801.GetWaitingOrdersUsecase>(),
        gh<_i207.GetOrdersUsecase>(),
        gh<_i100.GetPendingOrdersUsecase>(),
        gh<_i64.GetCompleteOrdersUsecase>(),
        gh<_i1043.OrdersRepository>(),
      ),
    );
    gh.factory<_i333.GeneralCubit>(
      () => _i333.GeneralCubit(
        gh<_i573.AuthRepository>(),
        gh<_i207.GetOrdersUsecase>(),
      ),
    );
    return this;
  }
}
