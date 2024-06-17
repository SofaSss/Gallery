import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:core/di/di_part.dart';
import 'package:domain/domain.dart';
import 'package:domain/usecases/usecases_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gallery/presentation/enums/enum_part.dart';
import 'package:gallery/presentation/extensions/extensions_part.dart';
import 'package:gallery/presentation/resources/theme_resources/app_constants.dart';
import 'package:gallery/presentation/resources/theme_resources/theme_resources_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';
import 'package:gallery/presentation/screens/output_images_widget/output_images_part.dart';

import '../../widgets/base_widgets_part.dart';

part 'profile_screen.dart';

part 'bloc/profile_bloc.dart';

part 'bloc/profile_state.dart';

part 'bloc/profile_event.dart';

part 'profile_part.freezed.dart';
