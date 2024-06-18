import 'package:auto_route/auto_route.dart';
import 'package:data/data.dart';
import 'package:domain/usecases/usecases_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gallery/presentation/enums/enum_part.dart';
import 'package:gallery/presentation/extensions/extensions_part.dart';
import 'package:gallery/presentation/resources/enums.dart';
import 'package:gallery/presentation/resources/theme_resources/app_constants.dart';
import 'package:gallery/presentation/resources/theme_resources/theme_resources_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';
import 'package:gallery/presentation/widgets/base_widgets_part.dart';
import 'package:core/di/di_part.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:gallery/presentation/helpers/helpers.dart';

part 'signup_screen.dart';

part 'bloc/sign_up_bloc.dart';

part 'bloc/sign_up_event.dart';

part 'bloc/sign_up_state.dart';

part 'signup_part.freezed.dart';
