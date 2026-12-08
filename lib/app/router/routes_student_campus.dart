part of 'routes.dart';

// --- around college: discipline, library, gallery; editing one's details ----

/// Me → Discipline.
class StudentDisciplineRoute extends GoRouteData with $StudentDisciplineRoute {
  /// Const.
  const StudentDisciplineRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => DisciplineBloc(
        getIt<DisciplineRepository>(),
        getIt<StudentRepository>(),
        userId: _uid(context),
      )..add(const DisciplineEvent.started()),
      child: Builder(
        builder: (context) => DisciplinePage(
          onOpen: (r) => StudentDisciplineRecordRoute(
            id: r.id,
            $extra: r,
          ).push<void>(context),
        ),
      ),
    ),
  );
}

/// Me → Discipline → a record (from the list).
class StudentDisciplineRecordRoute extends GoRouteData
    with $StudentDisciplineRecordRoute {
  /// Creates the route.
  const StudentDisciplineRecordRoute({required this.id, required this.$extra});

  /// The record's id.
  final String id;

  /// The record.
  final DisciplineRecord $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _slide(state, DisciplineDetailPage(record: $extra));
}

/// Me → Library.
class StudentLibraryRoute extends GoRouteData with $StudentLibraryRoute {
  /// Const.
  const StudentLibraryRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final repo = getIt<LibraryRepository>();
    return _slide(
      state,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => LoansBloc(
              repo,
              getIt<StudentRepository>(),
              userId: _uid(context),
            )..add(const LoansEvent.started()),
          ),
          BlocProvider(
            create: (_) =>
                CatalogBloc(repo, userId: _uid(context))
                  ..add(const CatalogEvent.started()),
          ),
        ],
        child: const LibraryPage(),
      ),
    );
  }
}

/// Me → Gallery.
class StudentGalleryRoute extends GoRouteData with $StudentGalleryRoute {
  /// Const.
  const StudentGalleryRoute();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => AlbumsBloc(
        getIt<GalleryRepository>(),
        getIt<StudentRepository>(),
        userId: _uid(context),
      )..add(const AlbumsEvent.started()),
      child: Builder(
        builder: (context) => GalleryPage(
          onOpen: (a) => StudentGalleryAlbumRoute(
            id: a.id,
            title: a.title,
            $extra: a,
          ).push<void>(context),
        ),
      ),
    ),
  );
}

/// Me → Gallery → an album.
class StudentGalleryAlbumRoute extends GoRouteData
    with $StudentGalleryAlbumRoute {
  /// Creates the route; [$extra] is the list's copy, shown while loading.
  const StudentGalleryAlbumRoute({
    required this.id,
    this.title = '',
    this.$extra,
  });

  /// The album id.
  final int id;

  /// Its title.
  final String title;

  /// The list's copy.
  final GalleryAlbum? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _slide(
    state,
    BlocProvider(
      create: (_) => AlbumBloc(
        getIt<GalleryRepository>(),
        id: id,
        userId: _uid(context),
        summary: $extra,
      )..add(const AlbumEvent.started()),
      child: Builder(
        builder: (context) => AlbumPage(
          title: title,
          onPhoto: (album, i) => StudentPhotoViewerRoute(
            id: album.id,
            index: i,
            $extra: album,
          ).push<void>(context),
        ),
      ),
    ),
  );
}

/// An album's photos full screen, over the tab bar.
class StudentPhotoViewerRoute extends GoRouteData
    with $StudentPhotoViewerRoute {
  /// Creates the route.
  const StudentPhotoViewerRoute({
    required this.id,
    required this.$extra,
    this.index = 0,
  });

  /// The album id.
  final int id;

  /// The photo to open at.
  final int index;

  /// The album with its photos.
  final GalleryAlbum $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _fade(
    state,
    BlocProvider(
      create: (_) => PhotoDownloadCubit(
        getIt<GalleryRepository>(),
        getIt<DocumentOpener>(),
        album: id,
      ),
      child: PhotoViewerPage(album: $extra, initialIndex: index),
    ),
  );
}

/// "Edit your details", a page sheet over the whole app (from the
/// overview's contact card); closes with the saved details.
class StudentProfileEditRoute extends GoRouteData
    with $StudentProfileEditRoute {
  /// Creates the route with the details on file.
  const StudentProfileEditRoute({required this.$extra});

  /// The details on file.
  final ProfileContact $extra;

  /// Covers the shell.
  static final GlobalKey<NavigatorState> $parentNavigatorKey = rootNavigatorKey;
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => _sheet(
    state,
    BlocProvider(
      create: (_) => ProfileEditCubit(
        getIt<OverviewRepository>(),
        userId: _uid(context),
        contact: $extra,
      ),
      child: ProfileEditPage(email: $extra.email),
    ),
  );
}
