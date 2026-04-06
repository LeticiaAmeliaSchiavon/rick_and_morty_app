import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rick_and_morty_app/models/character.model.dart';
import 'package:rick_and_morty_app/providers/character.provider.dart';
import 'package:rick_and_morty_app/widgets/character_grid_card.widget.dart';
import 'package:rick_and_morty_app/widgets/character_list_card.widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<CharacterProvider>().loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CharacterProvider>();
    final characters = provider.characters;
    final isGrid = provider.viewMode == ViewMode.grid;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const Text(
                'Rick and Morty',
                style: TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Procure pelo seu personagem',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              _SearchBar(
                controller: _searchController,
                onChanged: provider.setQuery,
                hasText: provider.query.isNotEmpty,
                onClear: () {
                  _searchController.clear();
                  provider.setQuery('');
                },
              ),
              const SizedBox(height: 12),
              _ViewToggleButton(isGrid: isGrid, onTap: provider.toggleViewMode),
              const SizedBox(height: 4),
              Expanded(
                child: isGrid
                    ? _CharacterGrid(
                        characters: characters,
                        scrollController: _scrollController,
                        provider: provider,
                      )
                    : _CharacterList(
                        characters: characters,
                        scrollController: _scrollController,
                        provider: provider,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final bool hasText;
  final VoidCallback onClear;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.hasText,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      key: const Key("Filtro"),
      controller: controller,
      style: const TextStyle(color: Colors.black87),
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Nome ou identificador',
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        suffixIcon: hasText
            ? IconButton(
                icon: const Icon(Icons.clear, color: Colors.grey),
                onPressed: onClear,
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _ViewToggleButton extends StatelessWidget {
  final bool isGrid;
  final VoidCallback onTap;

  const _ViewToggleButton({required this.isGrid, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: IconButton(
        icon: Icon(
          isGrid ? Icons.view_list : Icons.grid_view,
          color: Colors.white,
          size: 28,
        ),
        onPressed: onTap,
      ),
    );
  }
}

class _CharacterList extends StatelessWidget {
  final List<Character> characters;
  final ScrollController scrollController;
  final CharacterProvider provider;

  const _CharacterList({
    required this.characters,
    required this.scrollController,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      key: const Key("listView"),
      controller: scrollController,
      padding: const EdgeInsets.only(top: 4),
      itemCount: characters.length + 1,
      itemBuilder: (ctx, i) {
        if (i == characters.length) return _LoadingFooter(provider: provider);
        return CharacterListCard(character: characters[i]);
      },
    );
  }
}

class _CharacterGrid extends StatelessWidget {
  final List<Character> characters;
  final ScrollController scrollController;
  final CharacterProvider provider;

  const _CharacterGrid({
    required this.characters,
    required this.scrollController,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      key: const Key("gridView"),
      controller: scrollController,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.68,
      ),
      itemCount: characters.length + 1,
      itemBuilder: (ctx, i) {
        if (i == characters.length) return _LoadingFooter(provider: provider);
        return CharacterGridCard(character: characters[i]);
      },
    );
  }
}

class _LoadingFooter extends StatelessWidget {
  final CharacterProvider provider;
  const _LoadingFooter({required this.provider});

  @override
  Widget build(BuildContext context) {
    if (provider.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (!provider.hasMore) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Text('Fim da lista', style: TextStyle(color: Colors.white38)),
        ),
      );
    }
    return const SizedBox(height: 40);
  }
}
