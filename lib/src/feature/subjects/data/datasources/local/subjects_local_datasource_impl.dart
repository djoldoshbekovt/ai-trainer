part of 'subjects_local_datasource.dart';

class SubjectsLocalDatasourceImpl implements SubjectsLocalDatasource {
  SubjectsLocalDatasourceImpl({required Box<SubjectHiveModel> box})
    : _cache = EntityCacheService<SubjectHiveModel, Subject>(
        box: box,
        keyBuilder: (item) => item.id,
        toCache: (item) => SubjectHiveModel(id: item.id, title: item.title, icon: item.icon),
        fromCache: (cache) => Subject(id: cache.id, title: cache.title, icon: cache.icon),
      );

  final EntityCacheService<SubjectHiveModel, Subject> _cache;

  @override
  Future<void> saveSubjects(List<Subject> subjects) => _cache.saveAll(subjects);

  @override
  Future<List<Subject>> loadSubjects() async => _cache.loadAll();
}
