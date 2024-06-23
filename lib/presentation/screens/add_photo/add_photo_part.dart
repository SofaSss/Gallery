import 'dart:async';
import 'dart:io';

import 'package:core/di/di_part.dart';
import 'package:data/data.dart';
import 'package:domain/usecases/usecases_part.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gallery/presentation/enums/enum_part.dart';
import 'package:gallery/presentation/extensions/extensions_part.dart';
import 'package:gallery/presentation/helpers/helpers.dart';
import 'package:gallery/presentation/resources/theme_resources/theme_resources_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';
import 'package:gallery/presentation/widgets/base_widgets_part.dart';
import 'package:image_picker/image_picker.dart';

part 'add_photo_screen.dart';

part 'widgets/snackbar.dart';

part 'widgets/choose_image_widget.dart';

part 'bloc/add_photo_bloc.dart';

part 'bloc/add_photo_state.dart';

part 'bloc/add_photo_event.dart';

part 'widgets/confirmation.dart';

part 'add_photo_part.freezed.dart';
