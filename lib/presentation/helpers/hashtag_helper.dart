part of 'helpers.dart';

class HashtagHelper {
  static List<String> hashTags = [];

  static void addHashTag(String tag, TextEditingController hashTagsController, Function setStateCallback) {
    final newTag = tag.trim();
    if (newTag.isNotEmpty && !hashTags.contains(newTag)) {
      setStateCallback(() {
        hashTags.add(newTag);
      });
      hashTagsController.clear();
    }
  }

  static void removeHashTag(String tag, Function setStateCallback) {
    setStateCallback(() {
      hashTags.remove(tag);
    });
  }

  static Widget buildHashTagChip(String tag, BuildContext context) {
    return ActionChip(
      label: Text('#$tag'),
      labelStyle: Theme.of(context).textTheme.labelMedium,
      avatar: const Icon(Icons.cancel, color: Colors.grey),
      backgroundColor: Colors.grey[200],
      onPressed: () => removeHashTag(tag, () {}),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30.0),
        side: const BorderSide(
          color: Colors.transparent,
          width: 0,
        ),
      ),
    );
  }

  static List<Widget> buildHashTagChips(BuildContext context, Function setStateCallback) {
    return hashTags.map((tag) => HashtagHelper.buildHashTagChip(tag, context)).toList();
  }
}
