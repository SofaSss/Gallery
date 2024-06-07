import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:data/resources/api_constants.dart';
import 'package:domain/usecases/usecases_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:domain/domain.dart';
import 'package:gallery/presentation/enums/enum_part.dart';
import 'package:gallery/presentation/extensions/extensions_part.dart';
import 'package:gallery/presentation/resources/theme_resources/app_constants.dart';
import 'package:gallery/presentation/resources/theme_resources/theme_resources_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';
import 'package:gallery/presentation/widgets/base_widgets_part.dart';

part 'output_images_widget.dart';

part 'widgets/image_widget.dart';

part 'bloc/output_images_bloc.dart';

part 'bloc/output_images_event.dart';

part 'bloc/output_images_state.dart';

part 'output_images_part.freezed.dart';
