import 'package:go_router/go_router.dart';
import 'package:texora360/main.dart';
import 'package:texora360/model/new_product.dart/excel_download/product_excel_download.dart';
import 'package:texora360/page/buyer_info/buyer_details.dart';
import 'package:texora360/page/buyer_info/buyer_info.dart';
import 'package:texora360/page/buyer_info/buyer_list_page/buyer_list_page.dart';
import 'package:texora360/page/costsheet/multi_pi/details_pi.dart';
import 'package:texora360/page/costsheet/multi_pi/multi_pi.dart';
import 'package:texora360/page/costsheet/multi_pi/widgets/pop_edit_pi.dart';
import 'package:texora360/page/costsheet/widget/detailspopup/supplier_name_details.dart';
import 'package:texora360/page/dashboard/widget/pi/piapprove.dart';
import 'package:texora360/page/dashboard/widget/pi/pidetails.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/OrderClosingReport.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/cost_p_one.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/cost_p_two.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/mat_in_house.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/pending_pi.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/pi_app.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/price_app.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/price_app_pending.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/price_done/price_approvaldone.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/price_done/price_done_call.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/procurement.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/productioncut.dart';
import 'package:texora360/page/dashboard/widget/task_categories_section/waitforcost.dart';
import 'package:texora360/page/dashboard_design/allcspage/allcs.dart';
import 'package:texora360/page/dashboard_design/dashboard_design.dart';
import 'package:texora360/page/forget_pass/forget.dart';
import 'package:texora360/page/login/login.dart';
import 'package:texora360/page/new_costsheet/costsheet.dart';
import 'package:texora360/page/new_dashboard/new_dashboard.dart';
import 'package:texora360/page/price_quotation/price_quotation.dart';
import 'package:texora360/page/reset_pass.dart/reset_pass.dart';
import 'package:texora360/page/setting/setting.dart';
import 'package:texora360/page/signup/signup.dart';
import 'package:texora360/page/style_wise_profit_&_loss_page/feasibility.dart';
import 'package:texora360/page/target/select_target_page.dart';
import 'package:texora360/page/trim_card/trim_card.dart';
import 'package:texora360/page/vendor_creation_page/vendor_creation_page_main.dart';
import 'package:texora360/theme/dashboard_themes.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => LoginPage(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => SignupPage(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => NewDashboard(
        theme: DashboardThemes.mainTheme,
      ),
    ),
    GoRoute(
      path: '/excel_generate',
      builder: (context, state) => CostSheetExportPage(
        theme: DashboardThemes.mainTheme,
      ),
    ),

    GoRoute(
      path: '/pricequ',
      builder: (context, state) => PriceQuotation(),
    ),

    GoRoute(
      path: '/cost_details/:id/:from',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        final from = state.pathParameters['from']!;
        return NewCostsheet(
          id: id,
          theme: DashboardThemes.mainTheme,
          from: from,
        );
      },
    ),

    //MARK: Task Category Start
    GoRoute(
      path: '/costing_phaseone',
      builder: (context, state) =>
          CostPhaseOnePage(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/priceapproval',
      builder: (context, state) =>
          PriceApprovalPending(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/product_detail_target/:type/:item',
      builder: (context, state) {
        final type = state.pathParameters['type'];
        final item = state.pathParameters['item'];
        final extra = state.extra as Map<String, dynamic>?;
        return SelectedTargetOrderPage(type: type, item: item, extra: extra);
      },
    ),
    GoRoute(
      path: '/pi/:productId/:type/:index/pi/:piIndex',
      builder: (context, state) {
        final productId = state.pathParameters['productId']!;
        final type = state.pathParameters['type']!;
        final index = int.tryParse(state.pathParameters['index'] ?? '0') ?? 0;
        final PIindex =
            int.tryParse(state.pathParameters['piIndex'] ?? '0') ?? 0;

        return PIApprove(
          productId: int.tryParse(productId) ?? 0,
          type: type,
          index: index,
          piIndex: PIindex,
        );
      },
    ),
    GoRoute(
      path: '/cost_details/:id/:type/:index/pi/:piIndex',
      builder: (context, state) {
        final productId = int.parse(state.pathParameters['id']!);
        final type = state.pathParameters['type']!;
        final index = int.tryParse(state.pathParameters['index'] ?? '0') ?? 0;
        final piIndex =
            int.tryParse(state.pathParameters['piIndex'] ?? '0') ?? 0;

        return NewCostsheet(
          theme: DashboardThemes.mainTheme,
          id: productId,
          index: index,
          piIndex: piIndex,
          type: type,
          from: 'pi_pending',
        );
      },
    ),
    GoRoute(
      path: '/pi/:productId/:type/:index/piTable/:piIndex',
      builder: (context, state) {
        final productId = state.pathParameters['productId']!;
        final type = state.pathParameters['type']!;
        final index = int.tryParse(state.pathParameters['index'] ?? '0') ?? 0;
        final PIindex =
            int.tryParse(state.pathParameters['piIndex'] ?? '0') ?? 0;

        return PIDetailsTable(
          productId: productId,
          type: type,
          index: index,
          piIndex: PIindex,
        );
      },
    ),
    // GoRoute(
    //   path: '/targetpending',
    //   builder: (context, state) => CeoTargetDashboard(
    //     theme: DashboardThemes.sourceTheme,
    //   ),
    // ),
    GoRoute(
      path: '/priceapprovaldone',
      builder: (context, state) =>
          PriceApprovaldone(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/product_detail_done/:type/:item',
      builder: (context, state) {
        final type = state.pathParameters['type'];
        final item = state.pathParameters['item'];
        final extra = state.extra as Map<String, dynamic>?;
        return PriceDoneCall(type: type, item: item, extra: extra);
      },
    ),
    GoRoute(
      path: '/procurement',
      builder: (context, state) =>
          Procurement(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/pi_pending',
      builder: (context, state) => PendingPi(
        theme: DashboardThemes.sourceTheme,
      ),
    ),
    GoRoute(
      path: '/pi_approved_list',
      builder: (context, state) => ApprovePIPage(
        theme: DashboardThemes.sourceTheme,
      ),
    ),
    GoRoute(
      path: '/waitforcost',
      builder: (context, state) =>
          WaitforcostPage(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/priceapprove',
      builder: (context, state) =>
          PriceApprove(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/costptwo',
      builder: (context, state) => CostPTwo(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/matinhouse',
      builder: (context, state) => MatInHouse(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/productioncut',
      builder: (context, state) =>
          ProductionCut(theme: DashboardThemes.mainTheme),
    ),
    GoRoute(
      path: '/OrderClosingReport',
      builder: (context, state) =>
          Orderclosingreport(theme: DashboardThemes.mainTheme),
    ),
    //MARK: Task Category End
    GoRoute(
      path: '/trim_card/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return TrimCard(productId: id, theme: DashboardThemes.mainTheme);
      },
    ),
    GoRoute(
      path: '/setting',
      builder: (context, state) => SettingPage(
          // theme: DashboardThemes.mainTheme,
          ),
    ),
    GoRoute(
      path: '/activate',
      builder: (context, state) {
        final token = state.uri.queryParameters['token']!;
        return ResetPage(token: token);
      },
    ),
    GoRoute(
      path: '/forgot_password',
      builder: (context, state) => PassForgetPage(),
    ),
    // GoRoute(
    //     path: '/activate',
    //     builder: (context, state) {
    //       final token = state.uri.queryParameters['token'];
    //       return ResetPage(resetToken: token, token: '',);
    //     },
    //   ),
    GoRoute(
      path: '/profit_loss/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return Feasibility(productId: id);
      },
    ),
    // GoRoute(
    //   path: '/ceo_dashboard',
    //   builder: (context, state) => CeoDashboard(theme: DashboardThemes.sourceTheme),
    // ),

//<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  New CostSheet>?>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

    GoRoute(
      path: '/new_costsheet',
      builder: (context, state) {
        return NewDashboard(theme: DashboardThemes.mainTheme);
      },
    ),

    ///<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  New CostSheet>?>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

    // GoRoute(
    //   path: '/audit_dashboard',
    //   builder: (context, state) => AuditDashboard(theme: DashboardThemes.sourceTheme),
    // ),
    // GoRoute(
    //   path: '/cad_dashboard',
    //   builder: (context, state) =>
    //       CadDashboardPage(theme: DashboardThemes.cadTheme),
    // ),

    // GoRoute(
    //   path: '/trimcard',
    //   builder: (context, state) => TrimCard(theme: DashboardThemes.mainTheme),
    // ),
    GoRoute(
      path: '/buyer_info',
      builder: (context, state) => BuyerListPage(),
      routes: [
        GoRoute(
          path: 'buyer_details/:id', // no leading slash
          builder: (context, state) {
            final id = int.parse(state.pathParameters['id']!);
            return BuyerInfoDetailsPage(id: id);
          },
        ),
        GoRoute(
          path: 'add',
          builder: (context, state) => const BuyerInfoPage(),
        ),
      ],
    ),
    GoRoute(
      path: '/supplier_name_details/:name',
      builder: (context, state) {
        final name = state.pathParameters['name']!;
        return SupplierNameDetails(name: name);
      },
    ),

    GoRoute(
      path: '/vendor',
      builder: (context, state) => VendorCreationPageMain(),
    ),

    //  GoRoute(
    //   path: '/activity/:id',
    //   builder: (context, state) {
    //     final id = int.parse(state.pathParameters['id']!);
    //     return ActivityMain(activityId: id);
    //   },
    // ),

    GoRoute(
      path: '/dashboard_design',
      builder: (context, state) =>
          DashboardDesign(theme: DashboardThemes.sourceTheme),
    ),
    // GoRoute(
    //   path: '/shipment',
    //   builder: (context, state) =>
    //       ShipmentMain(theme: DashboardThemes.sourceTheme),
    // ),
    GoRoute(
      path: '/multiple_pi',
      builder: (context, state) =>
          MultiplePIPage(theme: DashboardThemes.sourceTheme),
    ),

    // GoRoute(
    //   path: '/multiple_pi',
    //   builder: (context, state) {
    //     final extra = state.extra as Map<String, dynamic>;
    //     return MultiplePIPage(
    //       index: extra['index'] ?? 0,
    //       product: extra['product'],
    //       itemType: extra['itemType'],
    //     );
    //   },
    // ),
    // GoRoute(
    //   path: '/multiple_pi',
    //   builder: (context, state) {
    //     final data = (state.extra ?? {}) as Map<String, dynamic>;

    //     return MultiplePIPage(
    //       product: data['product'],
    //       itemType: data['itemType'] ?? 'fabric',
    //       index: data['index'] ?? 0,
    //     );
    //   },
    // ),
    // GoRoute(
    //   path: '/details_pi',
    //   builder: (context, state) {
    //     // Extract extra data passed from Multiple PI page
    //     final extra = state.extra as Map<String, dynamic>?;

    //     return DetailsPIPage(
    //       theme: DashboardThemes.mainTheme,
    //       piData: extra?['piData'] as Map<String, dynamic>?,
    //       associatedItems:
    //           extra?['associatedItems'] as List<Map<String, dynamic>>?,
    //       tableRows: extra?['tableRows'] as List<List<String>>?,
    //     );
    //   },
    // ),
    GoRoute(
      path: '/details_pi/:piId', // ✅ Changed from piNumber to piId
      builder: (context, state) {
        final piId = state.pathParameters['piId']; // ✅ Changed parameter name
        return DetailsPIPage(
          theme: DashboardThemes.sourceTheme,
          piId: piId, // ✅ Pass piId
        );
      },
    ),

    GoRoute(
      path: '/pi_edit/:piId',
      builder: (context, state) {
        final piId = state.pathParameters['piId'];
        return MultipleEditPage(piId: piId!);
      },
    ),
    // GoRoute(
    //   path: '/pi_list',
    //   builder: (context, state) {
    //     return PIListPage(theme: DashboardThemes.sourceTheme);
    //   },
    // ),
    GoRoute(
      path: '/all_cs',
      builder: (context, state) {
        return AllProductPage();
      },
    ),

    // GoRoute(
    //   path: '/source_dashboard',
    //   builder: (context, state) => SourceDashboard(theme: DashboardThemes.sourceTheme),
    // ),
    // GoRoute(
    //   path: '/finance_dashboard',
    //   builder: (context, state) =>
    //       FinanceBackPage(theme: DashboardThemes.sourceTheme),
    // ),
  ],
  observers: [routeObserver],
);
