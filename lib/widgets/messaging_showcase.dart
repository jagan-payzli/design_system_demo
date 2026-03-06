import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class MessagingShowcase extends StatefulWidget {
  const MessagingShowcase({super.key});

  @override
  State<MessagingShowcase> createState() => _MessagingShowcaseState();
}

class _MessagingShowcaseState extends State<MessagingShowcase> {
  late final ChatController _chatController;

  late final ChatUser _currentUser;
  late final ChatUser _otherUser;

  @override
  void initState() {
    super.initState();
    _currentUser = ChatUser(id: '1', name: 'You');
    _otherUser = ChatUser(id: '2', name: 'Alice Johnson');

    _chatController = ChatController(
      initialMessageList: [
        Message(
          id: '1',
          createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
          sentBy: '2',
          message: 'Hey! Have you seen the new design system updates?',
          messageType: MessageType.text,
          status: MessageStatus.read,
        ),
        Message(
          id: '2',
          createdAt: DateTime.now().subtract(const Duration(minutes: 28)),
          sentBy: '1',
          message: 'Yes! The new components look great. Especially the date picker.',
          messageType: MessageType.text,
          status: MessageStatus.read,
        ),
        Message(
          id: '3',
          createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
          sentBy: '2',
          message: 'Agreed! The table component is also very well done.',
          messageType: MessageType.text,
          status: MessageStatus.delivered,
        ),
        Message(
          id: '4',
          createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
          sentBy: '1',
          message: 'I\'m working on the showcase portal now. Should be ready soon!',
          messageType: MessageType.text,
          status: MessageStatus.sent,
        ),
      ],
      scrollController: ScrollController(),
      otherUsers: [_otherUser],
      currentUser: _currentUser,
    );
  }

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Full Messaging Widget ──
        WidgetExample(
          title: 'Messaging (Chat View)',
          preview: SizedBox(
            height: 500,
            child: Messaging(
              chatController: _chatController,
            ),
          ),
          code: '''final chatController = ChatController(
  initialMessageList: messages,
  scrollController: ScrollController(),
  otherUsers: [otherUser],
  currentUser: currentUser,
);

Messaging(
  chatController: chatController,
)''',
        ),

        // ── MessagingInput ──
        const SubSectionTitle('MessagingInput (standalone)'),
        WidgetExample(
          title: 'MessagingInput',
          preview: MessagingInput(
            onSend: (text) {},
          ),
          code: '''MessagingInput(
  onSend: (text) {
    // Handle send
  },
)''',
        ),

        // ── Message Content Widgets ──
        const SubSectionTitle('Message Content Widgets'),
        WidgetExample(
          title: 'TextMessageContent',
          preview: Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: context.theme.colors.bgSecondary,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: context.theme.colors.borderSecondary),
            ),
            child: const TextMessageContent(
              child: Text('This is a text message content widget used inside the chat bubble.'),
            ),
          ),
          code: '''TextMessageContent(
  child: Text('This is a text message content widget.'),
)''',
        ),

        WidgetExample(
          title: 'EmailMessageContent',
          preview: Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: context.theme.colors.bgSecondary,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: context.theme.colors.borderSecondary),
            ),
            child: EmailMessageContent(
              senders: const [
                (email: 'alice@example.com', name: 'Alice'),
              ],
              recipients: const [
                (email: 'bob@example.com', name: 'Bob'),
              ],
              child: const Text(
                'Hi Bob,\n\nPlease review the latest design system changes.\n\nThanks,\nAlice',
              ),
            ),
          ),
          code: '''EmailMessageContent(
  senders: [(email: 'alice@example.com', name: 'Alice')],
  recipients: [(email: 'bob@example.com', name: 'Bob')],
  child: Text('Hi Bob,...'),
)''',
        ),

        WidgetExample(
          title: 'SMSMessageContent',
          preview: Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: context.theme.colors.bgSecondary,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: context.theme.colors.borderSecondary),
            ),
            child: SMSMessageContent(
              recipients: const [
                (phone: '+1 (555) 123-4567', name: 'John'),
              ],
              child: const Text('Your verification code is 123456'),
            ),
          ),
          code: '''SMSMessageContent(
  recipients: [(phone: '+1 (555) 123-4567', name: 'John')],
  child: Text('Your verification code is 123456'),
)''',
        ),
      ],
    );
  }
}
