import 'package:metaposkds/provide/HoldAndReleaseItemProvider.dart';
import 'package:metaposkds/provide/RemoveRestoreItemProvider.dart';
import 'package:provider/provider.dart';


final List<ChangeNotifierProvider> appProviders = [
  ChangeNotifierProvider(create: (_) => RemoveRestoreItemProvider()),
  ChangeNotifierProvider(create: (_) => HoldAndReleaseItemProvider()),
];
