import 'package:arabian_peaks_app/features/employees/controller/employees_controller.dart';
import 'package:arabian_peaks_app/localization/language_constrants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:arabian_peaks_app/features/department/controller/department_controller.dart';
import 'package:arabian_peaks_app/features/department/widgets/update_department_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../shared/component/appbars/ custom_app_bar.dart';
import '../../../utils/colors.dart';
import '../../../utils/custom_themes.dart';
import '../../employees/widgets/add_new_employee.dart';
import '../../employees/widgets/employee_card_widget.dart';
import '../domain/models/get_departments_model.dart';

class DepartmentDetailsScreen extends StatefulWidget {
  final String departmentId;

  const DepartmentDetailsScreen({super.key, required this.departmentId});

  @override
  State<DepartmentDetailsScreen> createState() => _DepartmentDetailsScreenState();
}

class _DepartmentDetailsScreenState extends State<DepartmentDetailsScreen> {
  @override
  void initState() {
    Provider.of<DepartmentController>(context,listen: false).getDepartment(context, departmentID: widget.departmentId);
    Provider.of<EmployeesController>(context,listen: false).getEmployeeInDepartment(context, departmentID: widget.departmentId);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final load = context.watch<DepartmentController>().isLoading ;
    final loadEmployee = context.watch<EmployeesController>().isLoading ;
    return Scaffold(
      appBar: CustomAppBar(
        showIcon: true,
        logo: GestureDetector(
            onTap: (){
              final view = Provider.of<DepartmentController>(context,listen: false) ;
              final model = view.getDepartmentsModel?.data;
              Navigator.push(context,
              PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) {
                return UpdateDepartmentScreen(name: model?.name??'', description: model?.description??'', id: '${model?.id??''}',);
              })
              ) ;
            },
            child: SvgPicture.asset('assets/svg/EditIcon.svg',height: 30,width: 30,)),
        titleWidget: Text(
          "${getTranslated('department_details', context)}",
          style: TextStyles().getRegularStyle(),
        ),
      ),
      body: Consumer<DepartmentController>(builder: (BuildContext context, DepartmentController value, Widget? child) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
             value.getDepartmentsModel?.data!=null? Skeletonizer(
                 enabled: load,
                 child: _department(departments:value.getDepartmentsModel!.data! )) :const SizedBox() ,
              SizedBox(height: 12,),
              Consumer<EmployeesController>(builder: (BuildContext context, EmployeesController value, Widget? child) {
                final employees = value.employeeInDepartmentModel?.employees ;
                return EmployeeCardWidget(
                  employees: employees??[],
                  loadEmployee: loadEmployee,
                  departmentID: widget.departmentId,
                ) ;
              },)
            ],
          ),
        );
      },),
    );
  }

  Widget _department({required Departments departments}){
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            departments.name??'',
            style: TextStyles().getRegularStyle().copyWith(
                color: ColorResources.primaryColor2700
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            departments.description??'',
            style: TextStyles().getSupDescriptionStyle(),
          ),
          SizedBox(
            height: 8,
          ),
          Row(
            children: [
              Expanded(
                child: Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Text('${getTranslated('employees', context)}',
                          style: TextStyles().getSupTitleStyle(fontSize: 16),
                        ),
                        const Spacer(),
                        Text('${departments.employeesCount??'0'}',
                          style: TextStyles().getRegularStyle().copyWith(
                              color: ColorResources.primaryColor2700
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              GestureDetector(
              onTap: (){
                Navigator.push(context,

                PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) {
                  return AddNewEmployee(id: '${departments.id}');
                })
                ) ;
              },
                child: const Card(
                  color: Colors.white,
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.add),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    ) ;
  }
}

