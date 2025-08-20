import 'package:uichallenge/core/constants/app_padding.dart';
import 'package:uichallenge/core/constants/test_keys.dart';
import 'package:uichallenge/core/dependencies_injection/dependencies_injection.dart';
import 'package:uichallenge/features/booking_detail/presentation/cubit/booking_detail_cubit.dart';
import 'package:uichallenge/features/booking_detail/presentation/widgets/booking_detail_card.dart';
import 'package:uichallenge/features/booking_detail/presentation/widgets/booking_detail_form.dart';
import 'package:uichallenge/shared/widgets/gap.dart';
import 'package:uichallenge/shared/widgets/responsive_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingDetailPage extends StatelessWidget {
  const BookingDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<BookingDetailCubit>()..load(),
      child: BlocConsumer<BookingDetailCubit, BookingDetailState>(
        listener: (context, state) {
          // only show snackbar when it is in small screen and for updates (not initial load)
          if (state is BookingDetailUpdated && context.isMobile) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                key: TestKeys.savedSnackbar,
                content: Text('Booking details saved'),
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            key: TestKeys.bookingDetailScaffold,
            appBar: AppBar(title: const Text('Booking Details')),
            body: buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget buildBody(BuildContext context, BookingDetailState state) {
    if (state is BookingDetailLoading) {
      return const Center(
        child: CircularProgressIndicator(
          key: TestKeys.loadingIndicator,
        ),
      );
    } else if (state is BookingDetailError) {
      return Center(
        child: Text(
          state.message,
          key: TestKeys.errorMessage,
        ),
      );
    } else if (state is BookingDetailLoaded || state is BookingDetailUpdated) {
      final detail = state is BookingDetailLoaded 
          ? state.bookingDetail 
          : (state as BookingDetailUpdated).bookingDetail;

      return ResponsiveLayout(
        mobile: SingleChildScrollView(
          padding: AppPadding.page,
          child: Column(
            children: [
              BookingDetailCard(bookingDetail: detail),
              const Gap.large(),
              BookingDetailForm(
                initialDetail: detail,
                onChanged: (updated) {
                  context.read<BookingDetailCubit>().update(updated);
                },
              ),
            ],
          ),
        ),
        tablet: Container(
          padding: AppPadding.pageLarge,
          child: Row(
            children: [
              Expanded(child: BookingDetailCard(bookingDetail: detail)),
              const GapH.xl(),
              Expanded(
                child: BookingDetailForm(
                  initialDetail: detail,
                  onChanged: (updated) {
                    context.read<BookingDetailCubit>().update(updated);
                  },
                ),
              ),
            ],
          ),
        ),
        desktop: Container(
          padding: AppPadding.pageExtraLarge,
          child: Row(
            children: [
              Expanded(child: BookingDetailCard(bookingDetail: detail)),
              const GapH.xl(),
              Expanded(
                child: BookingDetailForm(
                  initialDetail: detail,
                  onChanged: (updated) {
                    context.read<BookingDetailCubit>().update(updated);
                  },
                ),
              ),
            ],
          ),
        ),
      );
    }

    return const SizedBox();
  }
}
