import 'package:flutter/material.dart';

import 'package:flutter_student_data/data/subject_data.dart';
import 'package:flutter_student_data/favourite_widgets/custom_empty_subject.dart';
import 'package:flutter_student_data/favourite_widgets/custom_favourite_subject_header.dart';
import 'package:flutter_student_data/favourite_widgets/custom_subject_card.dart';

class FavouriteSubjectScreen extends StatefulWidget {
  const FavouriteSubjectScreen({super.key});

  @override
  State<FavouriteSubjectScreen> createState() => _FavouriteSubjectScreenState();
}

class _FavouriteSubjectScreenState extends State<FavouriteSubjectScreen> {
  final TextEditingController searchController = TextEditingController();

  List filteredSubjects = [];

  @override
  void initState() {
    super.initState();

    filterSubjects();
  }

  void filterSubjects() {
    final searchText = searchController.text.toLowerCase().trim();

    setState(() {
      filteredSubjects = subjectList.where((subject) {
        final isFavourite = subject.isFavourite;

        final matchesSearch = subject.subjectName.toLowerCase().contains(
          searchText,
        );

        return isFavourite && matchesSearch;
      }).toList();
    });
  }

  void searchSubject(String value) {
    filterSubjects();
  }

  @override
  void dispose() {
    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const FavouriteSubjectHeader(),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Column(
                  children: [
                    TextField(
                      controller: searchController,

                      onChanged: searchSubject,

                      decoration: InputDecoration(
                        hintText: "Search Subject",

                        prefixIcon: const Icon(Icons.search),

                        suffixIcon: searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  searchController.clear();

                                  filterSubjects();
                                },
                              )
                            : null,

                        filled: true,

                        fillColor: Colors.grey.shade100,

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Expanded(
                      child: filteredSubjects.isEmpty
                          ? const CustomEmptySubject()
                          : ListView.builder(
                              itemCount: filteredSubjects.length,

                              itemBuilder: (context, index) {
                                final subject = filteredSubjects[index];

                                return CustomSubjectCard(
                                  subject: subject,

                                  onFavouriteTap: () {
                                    setState(() {
                                      subject.isFavourite =
                                          !subject.isFavourite;
                                    });

                                    // Refresh list
                                    filterSubjects();
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
