enum AvatarSourceType { asset, file, network }

class AvatarItem {
  final String path;
  final AvatarSourceType type;

  const AvatarItem({required this.path, required this.type});

  const AvatarItem.asset(String path)
    : path = path,
      type = AvatarSourceType.asset;

  const AvatarItem.file(String path)
    : path = path,
      type = AvatarSourceType.file;

  const AvatarItem.network(String path)
    : path = path,
      type = AvatarSourceType.network;
}
