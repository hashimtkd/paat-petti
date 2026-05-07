import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';
import 'package:paat_petti/presentation/home/bloc/home_bloc.dart';
import 'package:paat_petti/presentation/home/bloc/home_state.dart';
import 'package:paat_petti/presentation/player/bloc/player_bloc.dart';
import 'package:paat_petti/presentation/player/bloc/player_event.dart';

class RecommendedSection extends StatelessWidget {
  const RecommendedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.recommendForYou,
              style: TextStyle(
                color: AppColors.secondaryTextColor,
              ).medium.size(18),
            ),
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          child: BlocConsumer<HomeBloc, HomeState>(
            builder: (BuildContext context, HomeState state) {
              if (state is HomeLoadingState) {
                return Center(child: CircularProgressIndicator());
              }

              if (state is HomeErrorState) {
                return Center(child: Text(state.errorMessage));
              }

              if (state is HomeSuccessState) {
                print("Recommended songs: ${state.songModelList.length}");
                return ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  itemCount: state.songModelList.length > 10
                      ? 10
                      : state.songModelList.length,
                  itemBuilder: (context, index) {
                    final song = state.songModelList[index];
                    return _buildRecommendedItems(
                      context: context,
                      title: song.title.isNotEmpty
                          ? song.title
                          : "Unknown Title",
                      artist: song.artist.isNotEmpty
                          ? song.artist
                          : "Unknown Artist",
                      audio: song.audio,
                      image: song.image.isNotEmpty
                          ? song.image
                          : "https://via.placeholder.com/150",
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 5),
                );
              }
              return SizedBox();
            },
            listener: (BuildContext context, HomeState state) {},
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendedItems({
    required BuildContext context,
    required String title,
    required String artist,
    required String audio,
    required String image,
  }) {
    return InkWell(
      onTap: () => context.read<PlayerBloc>().add(
        PlaySongEvent(
          songUrl: audio,
          title: title,
          albumImage: image,
          artist: artist,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: AppColors.textColor).size(14),
                ),
                SizedBox(height: 5),
                Text(
                  artist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.secondaryTextColor,
                  ).size(12),
                ),
                SizedBox(height: 5),
                Text(
                  "4k views",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.secondaryTextColor.withOpacity(0.7),
                  ).size(10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
