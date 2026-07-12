import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ofuq/core/api/end_points.dart';
import 'package:ofuq/features/teacher/data/models/classes_model.dart';
import 'package:ofuq/features/teacher/data/models/my_homework.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_cubit.dart';
import 'package:ofuq/features/teacher/presentation/cubit/teacher_state.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/graded_homework.dart';
import '../../data/models/subclasses_model.dart';
import '../../data/models/submit_homework.dart';
import '../widgets/curve_background.dart';
import 'package:cross_file/cross_file.dart';

class HomeworkManagement extends StatefulWidget {
  const HomeworkManagement({super.key});

  @override
  State<HomeworkManagement> createState() => HomeworkManagementState();
}

class HomeworkManagementState extends State<HomeworkManagement> {
  XFile? selectedHomeworkFile;
  classes_model? selectedClass;
  subclasses_model? selectedSubclass;
  DateTime? selectedDeadline;
  final TextEditingController _notesController = TextEditingController();
  List<classes_model> teacherClasses = [];
  List<subclasses_model> teacherSubclasses = [];
  String currentSpecialization = '';
  List<my_homework> uploadedHomeworks = [];
  List<GradedHomeworkModel> gradedHomeworks = [];
  List<PendingSubmissionData> receivedHomeworks = [];
  String fileUploadStatus = 'none';
  String fileErrorMessage = '';
  final Color primaryColor = const Color(0xFF6A3258);
  final Color borderColorMediumGrey = Colors.grey[400]!;
  List<TextEditingController> _gradeControllers = [];
  List<TextEditingController> _fullMarkControllers = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<teacher_cubit>();
      cubit.get_classrooms_cub();
      cubit.get_profile_home_cub();
      cubit.get_homeworks_cub();
      cubit.get_graded_homeworks_cub();
      cubit.get_pending_submissions_cub();
    });
  }

  @override
  void dispose() {
    for (var controller in _fullMarkControllers) {
      controller.dispose();
    }
    for (var controller in _gradeControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: true,
          body: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 160,
                child: CustomPaint(
                  painter: CurvePainter(),
                  child: Container(),
                ),
              ),
              SafeArea(
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 12.0, bottom: 5),
                      child: Text(
                        "إدارة الواجبات والوظائف",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                    const SizedBox(height: 80),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF2F2F2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TabBar(
                          dividerColor: Colors.transparent,
                          isScrollable: true,
                          tabAlignment: TabAlignment.center,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicator: BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              )
                            ],
                          ),
                          labelColor: Colors.white,
                          unselectedLabelColor: primaryColor,
                          labelStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                          ),
                          unselectedLabelStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                          ),
                          tabs: const [
                            Tab(text: "رفع واجب جديد"),
                            Tab(text: "الواجبات المرفوعة"),
                            Tab(text: "الواجبات المستلمة"),
                            Tab(text: "الوظائف المصححة"),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Expanded(
                      child: BlocConsumer<teacher_cubit, teacher_state>(
                        listener: (context, state) {
                          if (state is success_classrooms) {
                            setState(() => teacherClasses = state.classromms);
                          }
                          if (state is success_subclasses) {
                            setState(
                                () => teacherSubclasses = state.subclass_list);
                          }
                          if (state is success_prof_home) {
                            setState(() => currentSpecialization =
                                state.home_prof_mod.specialization);
                          }
                          if (state is success_my_homework) {
                            setState(() => uploadedHomeworks =
                                state.homework_list_mod.data);
                          }
                          if (state is success_graded_homeworks) {
                            setState(() => gradedHomeworks =
                                state.graded_homework_mod.data);
                          }
                          if (state is success_pending_submissions) {
                            setState(() {
                              for (var c in _gradeControllers) {
                                c.dispose();
                              }
                              for (var c in _fullMarkControllers) {
                                c.dispose();
                              }
                              receivedHomeworks = state.pendingSubmissions.data;
                              _gradeControllers = List.generate(
                                  receivedHomeworks.length,
                                  (index) => TextEditingController());
                              _fullMarkControllers = List.generate(
                                  receivedHomeworks.length, (index) {
                                final initialValue =
                                    receivedHomeworks[index].max_grade ?? "";
                                return TextEditingController(
                                    text: initialValue);
                              });
                            });
                          }
                          if (state is success_upload_homework) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("تم رفع الواجب وتعميمه بنجاح!"),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            setState(() {
                              selectedHomeworkFile = null;
                              selectedDeadline = null;
                              selectedClass = null;
                              selectedSubclass = null;
                              teacherSubclasses = [];
                              fileUploadStatus = 'none';
                              fileErrorMessage = '';
                              _notesController.clear();
                            });
                            context.read<teacher_cubit>().get_homeworks_cub();
                          } else if (state is failure_upload_homework) {
                            _showErrorSnackBar(
                                "فشل رفع الواجب: ${state.message}");
                          }

                          if (state is success_grade_homework) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("تم تصحيح الواجب بنجاح"),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            context
                                .read<teacher_cubit>()
                                .get_pending_submissions_cub();
                            context
                                .read<teacher_cubit>()
                                .get_graded_homeworks_cub();
                          } else if (state is failure_grade_homework) {
                            _showErrorSnackBar(
                                "فشل إرسال العلامة: ${state.message}");
                          }
                        },
                        builder: (context, state) {
                          return TabBarView(
                            children: [
                              _buildUploadHomeworkTab(state),
                              _buildUploadedHomeworksTab(state),
                              _buildReceivedHomeworksTab(state),
                              _buildGradedHomeworksTab(state),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickHomeworkFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null && result.files.single.path != null) {
      final file = result.files.single;
      final double fileSizeInMB = file.size / (1024 * 1024);
      if (fileSizeInMB > 2.0) {
        setState(() {
          selectedHomeworkFile = null;
          fileUploadStatus = 'rejected';
          fileErrorMessage = "حجم الملف كبير جداً!";
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("حجم الملف كبير جداً!"),
              backgroundColor: Colors.orange,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
        return;
      }
      setState(() {
        selectedHomeworkFile = XFile(file.path!);
        fileUploadStatus = 'accepted';
        fileErrorMessage = '';
      });
    } else {
      setState(() {
        if (selectedHomeworkFile == null) {
          fileUploadStatus = 'none';
          fileErrorMessage = '';
        }
      });
    }
  }

  Future<void> _pickDeadline() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryColor,
              onPrimary: Colors.white,
              onSurface: const Color(0xFF333333),
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            child: child!,
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: primaryColor,
                onPrimary: Colors.white,
                onSurface: const Color(0xFF333333),
              ),
            ),
          );
        },
      );
      if (pickedTime != null) {
        setState(() {
          selectedDeadline = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showValidationSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildUploadHomeworkTab(teacher_state state) {
    return LayoutBuilder(
      builder: (context, constraints) {
        String deadlineDisplayText = "آخر موعد لتسليم الواجب";
        if (selectedDeadline != null) {
          deadlineDisplayText =
              intl.DateFormat('yyyy-MM-dd hh:mm a').format(selectedDeadline!);
        }
        final isUploading = state is loading_upload_homework;
        final isClassesLoading = state is loading_classrooms;
        final isSubclassesLoading = state is loading_subclasses;
        Color buttonBgColor = Colors.white;
        Color buttonBorderColor = borderColorMediumGrey;
        Color iconColor = primaryColor;
        if (fileUploadStatus == 'accepted') {
          buttonBgColor = Colors.green.withOpacity(0.08);
          buttonBorderColor = Colors.green;
          iconColor = Colors.green;
        } else if (fileUploadStatus == 'rejected') {
          buttonBgColor = Colors.red.withOpacity(0.08);
          buttonBorderColor = Colors.red;
          iconColor = Colors.red;
        }
        return SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: ConstrainedBox(
              constraints:
                  BoxConstraints(minHeight: constraints.maxHeight - 10),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    isClassesLoading
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                  color: primaryColor),
                            ),
                          )
                        : _buildClassDropdownField(
                            hint: "اختر الصف الدراسي",
                            value: selectedClass,
                            items: teacherClasses,
                            onChanged: (val) {
                              setState(() {
                                selectedClass = val;
                                selectedSubclass = null;
                                teacherSubclasses = [];
                              });
                              if (val != null) {
                                context
                                    .read<teacher_cubit>()
                                    .get_subclasses_cub(val.id);
                              }
                            },
                          ),
                    const SizedBox(height: 12),
                    isSubclassesLoading
                        ? Center(
                            child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircularProgressIndicator(
                                    color: primaryColor)),
                          )
                        : _buildSubclassDropdownField(
                            hint: "اختر الشعبة",
                            value: selectedSubclass,
                            items: teacherSubclasses,
                            onChanged: (val) {
                              setState(() => selectedSubclass = val);
                            },
                          ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                            color: borderColorMediumGrey, width: 1.2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.menu_book_outlined,
                              color: Colors.orange, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            "المادة العلمية: $currentSpecialization",
                            style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: _pickDeadline,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                              color: borderColorMediumGrey, width: 1.2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.update_rounded,
                              color: Colors.red,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                deadlineDisplayText,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: selectedDeadline != null
                                      ? Colors.black87
                                      : Colors.black45,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.calendar_month_outlined,
                              color: Colors.red,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: TextField(
                        controller: _notesController,
                        maxLines: 3,
                        minLines: 2,
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                          hintText: "أضف ملاحظات أو تعليمات حول الواجب للطلاب",
                          hintStyle: const TextStyle(
                              fontSize: 13,
                              color: Colors.black45,
                              fontWeight: FontWeight.normal),
                          prefixIcon: const Padding(
                            padding: EdgeInsets.only(bottom: 22.0),
                            child: Icon(
                              Icons.note_alt_outlined,
                              color: Colors.blue,
                              size: 20,
                            ),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 16,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: borderColorMediumGrey,
                              width: 1.2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: primaryColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                        style: const TextStyle(fontWeight: FontWeight.normal),
                      ),
                    ),
                    const SizedBox(height: 14),
                    GestureDetector(
                      onTap: _pickHomeworkFile,
                      child: Container(
                        height: 110,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: buttonBgColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: buttonBorderColor,
                            style: BorderStyle.solid,
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              fileUploadStatus == 'rejected'
                                  ? Icons.error_outline_rounded
                                  : Icons.picture_as_pdf_rounded,
                              color: iconColor,
                              size: 32,
                            ),
                            const SizedBox(height: 6),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                fileUploadStatus == 'accepted'
                                    ? "تمت إضافة: ${selectedHomeworkFile!.name}"
                                    : fileUploadStatus == 'rejected'
                                        ? fileErrorMessage
                                        : "اضغط لرفع ملف الواجب بصيغة PDF",
                                style: TextStyle(
                                  color: fileUploadStatus == 'accepted'
                                      ? Colors.green[800]
                                      : fileUploadStatus == 'rejected'
                                          ? Colors.red[800]
                                          : const Color(0xFF333333),
                                  fontSize: 13,
                                  fontWeight: FontWeight.normal,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: () {
                        if (selectedClass == null) {
                          _showValidationSnackBar(
                              "يرجى اختيار الصف الدراسي أولاً!");
                          return;
                        }
                        if (selectedSubclass == null) {
                          _showValidationSnackBar("يرجى اختيار الشعبة أولاً!");
                          return;
                        }
                        if (selectedDeadline == null) {
                          _showValidationSnackBar(
                              "يرجى تحديد آخر موعد لتسليم الواجب!");
                          return;
                        }
                        if (_notesController.text.trim().isEmpty) {
                          _showValidationSnackBar(
                              "يرجى إضافة ملاحظات أو تعليمات حول الواجب للطلاب!");
                          return;
                        }
                        if (selectedHomeworkFile == null) {
                          _showValidationSnackBar(
                              "يرجى اختيار ملف الواجب بصيغة PDF أولاً!");
                          return;
                        }
                        context.read<teacher_cubit>().upload_homework_cub(
                              subclass_id: selectedSubclass?.subclass_id ?? 0,
                              title: currentSpecialization,
                              due_date: intl.DateFormat('yyyy-MM-dd HH:mm:ss')
                                  .format(selectedDeadline!),
                              homework_file: selectedHomeworkFile!,
                              description: _notesController.text,
                            );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            isUploading ? Colors.grey : primaryColor,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                      ),
                      child: isUploading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2),
                            )
                          : const Text(
                              "نشر وتعميم الواجب",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildUploadedHomeworksTab(teacher_state state) {
    if (state is loading_my_homework && uploadedHomeworks.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: primaryColor),
      );
    }
    if (uploadedHomeworks.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => context.read<teacher_cubit>().get_homeworks_cub(),
        color: primaryColor,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            height: 300,
            alignment: Alignment.center,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.assignment_late_outlined,
                  size: 44,
                  color: Colors.black26,
                ),
                SizedBox(height: 10),
                Text(
                  "لا يوجد واجبات مرفوعة حالياً",
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: () => context.read<teacher_cubit>().get_homeworks_cub(),
      color: primaryColor,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: uploadedHomeworks.length,
        itemBuilder: (context, index) {
          final homework = uploadedHomeworks[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
              border: Border.all(
                color: borderColorMediumGrey,
                width: 1.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCardRow(label: "الصف :", value: homework.classroomName),
                const SizedBox(height: 6),
                _buildCardRow(label: "الشعبة :", value: homework.subclassName),
                const SizedBox(height: 6),
                _buildCardRow(label: "المادة :", value: currentSpecialization),
                const SizedBox(height: 6),
                _buildCardRow(label: "عنوان الواجب :", value: homework.title),
                const SizedBox(height: 6),
                _buildCardRow(label: "الوصف :", value: homework.description),
                const Divider(height: 20, thickness: 0.6),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.calendar_today_outlined,
                                  size: 14, color: Colors.green),
                              const SizedBox(width: 4),
                              Text(
                                "تاريخ الرفع: ${homework.createdAt}",
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.green,
                                    fontWeight: FontWeight.normal),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.timer_outlined,
                                  size: 14, color: Colors.orange),
                              const SizedBox(width: 4),
                              Text(
                                "تاريخ التسليم: ${homework.dueDate}",
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.orange,
                                    fontWeight: FontWeight.normal),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildReceivedHomeworksTab(teacher_state state) {
    if (state is loading_pending_submissions) {
      return Center(
        child: CircularProgressIndicator(color: primaryColor),
      );
    }

    if (receivedHomeworks.isEmpty) {
      return RefreshIndicator(
        onRefresh: () async {
          context.read<teacher_cubit>().get_pending_submissions_cub();
        },
        color: primaryColor,
        child: const SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: 300,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.assignment_outlined,
                      size: 44, color: Colors.black26),
                  SizedBox(height: 10),
                  Text("لا يوجد واجبات مستلمة حالياً",
                      style: TextStyle(color: Colors.black45, fontSize: 13)),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<teacher_cubit>().get_pending_submissions_cub();
      },
      color: primaryColor,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: receivedHomeworks.length,
        itemBuilder: (context, index) {
          final item = receivedHomeworks[index];
          final gradeController = _gradeControllers[index];
          final fullMarkController = _fullMarkControllers[index];
          final cleanSubmittedAt =
              (item.submitted_at).replaceAll('T', ' ').replaceAll('Z', '');

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2))
              ],
              border: Border.all(
                  color: borderColorMediumGrey.withOpacity(0.5), width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCardRow(label: "اسم الطالب:", value: item.student_name),
                const SizedBox(height: 6),
                _buildCardRow(label: "الصف:", value: item.student_class),
                const SizedBox(height: 6),
                _buildCardRow(label: "حالة التسليم:", value: item.status),
                const Divider(height: 20, thickness: 0.5),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final String fullPdfUrl =
                              EndPoint.baseUrl + item.submitted_file_url!;
                          final Uri url = Uri.parse(fullPdfUrl);
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url,
                                mode: LaunchMode.externalApplication);
                          }
                        },
                        icon: const Icon(Icons.picture_as_pdf,
                            size: 18, color: Colors.red),
                        label: const Text(
                          "عرض",
                          style: TextStyle(fontSize: 10),
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.red),
                          foregroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      flex: 1,
                      child: SizedBox(
                        height: 35,
                        child: TextField(
                          controller: gradeController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.green), // نص أخضر
                          decoration: InputDecoration(
                            hintText: "الدرجة",
                            hintStyle: const TextStyle(
                                fontSize: 10, color: Colors.green),
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 5),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                  color: Colors.green, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                  color: Colors.green, width: 1.5),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      flex: 1,
                      child: SizedBox(
                        height: 35,
                        child: TextField(
                          controller: fullMarkController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.green), // نص أخضر
                          decoration: InputDecoration(
                            hintText: "الدرجة العظمى",
                            hintStyle: const TextStyle(
                                fontSize: 10, color: Colors.green),
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 5),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                  color: Colors.green, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                  color: Colors.green, width: 1.5),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    IconButton(
                      onPressed: () {
                        if (gradeController.text.isEmpty ||
                            fullMarkController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("يرجى إدخال الدرجة والدرجة العظمى"),
                            ),
                          );
                          return;
                        }
                        context.read<teacher_cubit>().post_grade_homework_cub(
                              id: item.homework_id.toString(),
                              grade: gradeController.text,
                              full_mark: fullMarkController.text,
                            );
                      },
                      icon: const Icon(Icons.send_rounded,
                          color: Colors.green, size: 22),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGradedHomeworksTab(teacher_state state) {
    if (state is loading_graded_homeworks) {
      return Center(
        child: CircularProgressIndicator(color: primaryColor),
      );
    }
    if (gradedHomeworks.isEmpty) {
      return RefreshIndicator(
        onRefresh: () =>
            context.read<teacher_cubit>().get_graded_homeworks_cub(),
        color: primaryColor,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            height: 300,
            alignment: Alignment.center,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.assignment_turned_in_outlined,
                  size: 44,
                  color: Colors.black26,
                ),
                SizedBox(height: 10),
                Text(
                  "لا يوجد وظائف مصححة حالياً",
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 13,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: () => context.read<teacher_cubit>().get_graded_homeworks_cub(),
      color: primaryColor,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: gradedHomeworks.length,
        itemBuilder: (context, index) {
          final graded = gradedHomeworks[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
              border: Border.all(
                color: borderColorMediumGrey,
                width: 1.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      graded.studentName,
                      style: TextStyle(
                        fontSize: 14,
                        color: primaryColor,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "الدرجة: ${graded.grade} / ${graded.maxGrade}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.green,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 20, thickness: 0.6),
                _buildCardRow(label: "الصف :", value: graded.studentClass),
                const SizedBox(height: 6),
                _buildCardRow(label: "الشعبة :", value: graded.studentSubclass),
                const SizedBox(height: 6),
                _buildCardRow(label: "عنوان الواجب :", value: graded.title),
                const Divider(height: 20, thickness: 0.6),
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          const Icon(Icons.timer_outlined,
                              size: 14, color: Colors.orange),
                          const SizedBox(width: 4),
                          Text(
                            "وقت التسليم: ${graded.submittedAt.replaceAll('T', ' ').replaceAll('Z', '')}",
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.orange,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCardRow({required String label, required String value}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
              fontSize: 13, color: primaryColor, fontWeight: FontWeight.normal),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
                fontSize: 13,
                color: Colors.black87,
                fontWeight: FontWeight.normal),
          ),
        ),
      ],
    );
  }

  Widget _buildClassDropdownField({
    required String hint,
    required classes_model? value,
    required List<classes_model> items,
    required ValueChanged<classes_model?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: borderColorMediumGrey, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<classes_model>(
          value: value,
          hint: Text(hint,
              style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black45,
                  fontWeight: FontWeight.normal)),
          isExpanded: true,
          dropdownColor: Colors.white,
          icon: Icon(Icons.keyboard_arrow_down, color: primaryColor),
          items: items.map((classes_model item) {
            return DropdownMenuItem<classes_model>(
              value: item,
              child: Text(item.name,
                  style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.normal)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildSubclassDropdownField({
    required String hint,
    required subclasses_model? value,
    required List<subclasses_model> items,
    required ValueChanged<subclasses_model?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: borderColorMediumGrey, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<subclasses_model>(
          value: value,
          hint: Text(hint,
              style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black45,
                  fontWeight: FontWeight.normal)),
          isExpanded: true,
          dropdownColor: Colors.white,
          icon: Icon(Icons.keyboard_arrow_down, color: primaryColor),
          items: items.map((subclasses_model item) {
            return DropdownMenuItem<subclasses_model>(
              value: item,
              child: Text(item.subclass_name,
                  style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.normal)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
