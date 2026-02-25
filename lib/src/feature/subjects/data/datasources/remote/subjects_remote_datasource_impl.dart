part of 'subjects_remote_datasource.dart';

class SubjectsRemoteDatasourceImpl implements SubjectsRemoteDatasource {
  const SubjectsRemoteDatasourceImpl();

  @override
  Future<List<Subject>> fetchSubjects() async {
    await Future<void>.delayed(DurationConstants.mockNetworkDelaySubjects);

    const remote = [
      Subject(id: 'm1', title: 'Математика', icon: 'math_icon'),
      Subject(id: 'p2', title: 'Физика', icon: 'physics_icon'),
      Subject(id: 'h3', title: 'История', icon: 'history_icon'),
    ];

    return remote;
  }
}
