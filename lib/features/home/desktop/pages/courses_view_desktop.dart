import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/widgets/ray_button.dart';
import 'package:rayenglish/widgets/ray_textfield.dart';

class CoursesViewDesktop extends StatefulWidget {
  const CoursesViewDesktop({super.key});

  @override
  State<CoursesViewDesktop> createState() => _CoursesViewDesktopState();
}

class _CoursesViewDesktopState extends State<CoursesViewDesktop> {
  Widget _buildSearch() {
    return Column(
      children: [
        RayTextField(
          prefixIcon: HeroIcon(HeroIcons.magnifyingGlass),
          hintText: 'Поиск курсов',
        ),
      ],
    );
  }

  void _createNewCourseDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.background,
          title: Text(
            'Новый курс',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RayTextField(
                  hintText: 'Название курса',
                ),
                RayTextField(
                  hintText: 'Описание',
                ),
                RayButton(onPressed: () {}, text: 'Создать'),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _courseItem({
    required String thumbnailUrl,
    required String title,
  }) {
    return Container(
      height: 200,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.accent1,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          width: 1,
          color: AppTheme.borderColor,
        ),
      ),
      child: Row(
        children: [
          Container(
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
            child: Image.network(
              thumbnailUrl,
              width: 168,
              height: 168,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(
            width: 16,
          ),
          SizedBox(
            width: 250,
            child: Text(
              title,
              maxLines: 2,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.large(
        onPressed: () {
          _createNewCourseDialog();
        },
        backgroundColor: AppTheme.primaryColor,
        child: Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Все курсы',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 32,
              ),
            ),
            const SizedBox(
              height: 24,
            ),
            _buildSearch(),
            const SizedBox(
              height: 24,
            ),
            ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return _courseItem(
                  thumbnailUrl:
                      'https://yandex-images.clstorage.net/oq5uh2149/57e5d2chI4/j5_2Dk94H2c4pJAIgCrgh33OARsUZd_NEQyTrVijZ_MMzOK-U9qhSQlDBiw_W8pjJIWF1XFoitOh1g3b-C0HLdLU_BlTNF0_dfzPGpxwvNk30QFNEmHF2hkI3uMQ9yrsV93TjmL0imUtPCYGF3LWLX7W0ZtnNMOjz5UGz_RrJRuFh69bA2kBaiOCjDPbNPSSB_U1EhRVy40YBbTFXIplkBbB9IFK5qVLCCo1JixO1wV43OKhCDLWptL4MPzWdS8quLi1aChvPE02toQcxgDptjH-DDMWWumSERGlxUWLX4oR3_u9Yti-bDo9ABEyVeg9aN7Qti867orSwhrQ73ssJZCvi0kWXRlzHq64Fc8i_pMD0AkAPUnrsz0LkcdIqGmfNd_Gv2XXnlg2FjoEC3ThPnvC-IklE_OU2tkMzdZVEAq2oo1DAXwqYwGhqDzGI9OkCtwsIBlC4aUUJr_aULxevwrU_5Z3161qET4cNwZV6yVG-NCxCBX0seP-BfnlYBMCiIaBRjBeAkM2oLMJ6zH-mzDCBD4hedWyPgWL6XuleKsx6ta4a_iCbhseOTAXROo8adHOgTs72J_0xyLc_1MOJ5Grj2whSQ1DKaenKv4l9aMa4iEFEmfKsAwMlNVOv0uUHe_dvmTWrk40HhoUOXr-DlH59o4fNvGux-AH6v55MQqNmKZpFkEoVyqwjBDJF9etPt8oOz9uzKctBqbYTpBgjD_WwL9s5L9MIDgXKDdG2Ctb3eWLDC_pqv3ALMrsSTIru4--TS52C18Iorof6TP1hRvdCSY7YcySBwKR9H2QeKwV9OS5UtSiQygmIQA0bs0GSfrjqQUr4Z_0-xDT03kOJayGtWsXUTlsOounLtYCwpA6wQk5EnfdkxoIkvtJrnykI_H0tVnnrX0gIQQFKnP8CVLX5IEaLvCN_8wB4uprPxixvIVYOEoYVhuJoyvdBeKmHOYLBANBypUwKIPserA',
                  title: 'Introduction English C2',
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
