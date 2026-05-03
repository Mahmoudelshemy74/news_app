import 'package:flutter/widgets.dart';
import 'package:news_app/core/base/base_view_model.dart';

abstract class BaseView<S extends StatefulWidget, Vm extends BaseViewModel>
    extends State<S>
    implements BaseNavigator {
  late Vm viewModel;
  @override
  void initState() {
    super.initState();
    viewModel = createViewModel();
    viewModel.navigator = this;
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.navigator = null;
  }

  Vm createViewModel();
}
