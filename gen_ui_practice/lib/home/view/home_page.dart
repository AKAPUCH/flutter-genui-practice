import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gen_ui_practice/data_source/remote/open_ai/open_ai_generator.dart';
import 'package:gen_ui_practice/home/bloc/home_bloc.dart';
import 'package:genui/genui.dart';
import 'package:genui_firebase_ai/genui_firebase_ai.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = HomeBloc();
    return BlocProvider(
      create: (context) => bloc,
      child: HomeView(bloc: bloc),
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.bloc});
  final HomeBloc bloc;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _textController = TextEditingController();
  final A2uiMessageProcessor genuiMessageProcessor = A2uiMessageProcessor(
    catalogs: [CoreCatalogItems.asCatalog()],
  );
  final generator = OpenAiGenerator.instance;
  // final contentGenerator = FirebaseAiContentGenerator(
  //   catalog: CoreCatalogItems.asCatalog(),
  // );
  late final genUiConversation = GenUiConversation(
    contentGenerator: generator,
    a2uiMessageProcessor: genuiMessageProcessor,
    onSurfaceAdded: (surfaceInfo) {
      widget.bloc.add(HomeSurfaceAddEvent(surfeceId: surfaceInfo.surfaceId));
    },
    onSurfaceDeleted: (surfaceInfo) {
      widget.bloc.add(HomeSurfaceRemoveEvent(surfeceId: surfaceInfo.surfaceId));
    },
    onTextResponse: (value) {
      debugPrint(value);
    },
  );
  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('genui practice'),
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: state.surfaceIdGroup.length,
                  itemBuilder: (context, index) {
                    // For each surface, create a GenUiSurface to display it.
                    final id = state.surfaceIdGroup.elementAt(index);
                    return GenUiSurface(
                      host: genUiConversation.host,
                      surfaceId: id,
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _textController,
                          decoration: const InputDecoration(
                            hintText: 'Enter a message',
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: () async {
                          // Send the user's text to the agent.
                          final requestText = _textController.text;
                          await genUiConversation.sendRequest(
                            UserMessage.text(requestText),
                          );
                          // widget.bloc.add(
                          //   HomeUserTextInputEvent(text: _textController.text),
                          // );
                          _textController.clear();
                        },
                        child: const Text('Send'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
