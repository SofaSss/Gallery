import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:core/di/di_part.dart';
import 'package:data/resources/api_constants.dart';
import 'package:domain/domain.dart';
import 'package:domain/usecases/usecases_part.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gallery/presentation/enums/enum_part.dart';
import 'package:gallery/presentation/extensions/extensions_part.dart';
import 'package:gallery/presentation/resources/theme_resources/app_constants.dart';
import 'package:gallery/presentation/resources/theme_resources/theme_resources_part.dart';
import 'package:gallery/presentation/widgets/base_widgets_part.dart';
import 'package:photo_view/photo_view.dart';

part 'widgets/image_viewer.dart';

part 'detailed_image_part.freezed.dart';

part 'detailed_image_screen.dart';

part 'bloc/detailed_image_bloc.dart';

part 'bloc/detailed_image_event.dart';

part 'bloc/detailed_image_state.dart';
