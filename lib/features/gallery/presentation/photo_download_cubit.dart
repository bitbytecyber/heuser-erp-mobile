import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/gallery/domain/gallery_repository.dart';

/// Where a download stands: `busy` for the asset id on its way, `failure`
/// (or `unopened`) for the viewer to toast once.
typedef PhotoDownload = ({int? busy, Failure? failure, bool unopened, int seq});

/// Fetches a photo's original and hands it to the system viewer (where it
/// can be saved or shared), as the web's "Download".
class PhotoDownloadCubit extends Cubit<PhotoDownload> {
  /// Creates the cubit for album [_album].
  PhotoDownloadCubit(this._repo, this._opener, {required this._album})
    : super((busy: null, failure: null, unopened: false, seq: 0));

  final GalleryRepository _repo;
  final DocumentOpener _opener;
  final int _album;

  /// Downloads asset [id]; ignored while another is on its way.
  Future<void> download(int id) async {
    if (state.busy != null) return;
    emit((busy: id, failure: null, unopened: false, seq: state.seq));
    final r = await _repo.original(_album, id);
    if (isClosed) return;
    await r.fold(
      (f) async =>
          emit((busy: null, failure: f, unopened: false, seq: state.seq + 1)),
      (bytes) async {
        final opened = await _opener.open(bytes, 'heuser-photo-$id.jpg');
        if (isClosed) return;
        emit((
          busy: null,
          failure: null,
          unopened: !opened,
          seq: state.seq + (opened ? 0 : 1),
        ));
      },
    );
  }
}
