<script>
    import { goto } from '$app/navigation';
    let PlayerName = "Player1";
    let PlayerLevel = 5;
    let CurDeckName = "Starter Deck";

    function goToRankings() {
        goto("/rankings");
    }

    function goToStartMatch() {
        goto("/start-match");
    }

    function goToPlayWithComputer() {
        goto("/play-with-computer");
    }

    function settings(){
        goto("/profil-settings");
    }

    function friendsList(){
        goto("/friends-list");
    }

    function manageDecks(){
        goto("/manage-deck");
    }

    function logOut(){
        console.log("Logging out...");
        goto("/login");
    }

    function goToProfile() {
        goto("/profile");
    }

    function goLeftDeck() {
        console.log("Going to the previous deck...");
    }

    function goRightDeck() {
        console.log("Going to the next deck...");
    }

</script>
<div class="relative w-full h-screen bg-gradient-to-b from-gray-600 to--gray-500">


    <!-- Navigation Buttons -->
    <header class="mx-auto flex w-full max-w-7xl flex-wrap items-center justify-between gap-3 p-4">
        <nav aria-label="Account navigation" class="flex flex-wrap items-center gap-2">
            <button type="button" onclick={logOut} class="rounded bg-red-500 px-4 py-2 hover:bg-red-600 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                Log Out
            </button>
            <button type="button" onclick={friendsList} class="rounded bg-red-500 px-4 py-2 hover:bg-red-600 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                Friends List
            </button>
            <button type="button" onclick={settings} class="rounded bg-gray-500 px-4 py-2 hover:bg-gray-700 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                Settings
            </button>
        </nav>
        <!-- Player Information -->
        <div class="flex items-center gap-3 rounded bg-gray-200 p-3 text-gray-900 shadow-md">
            <p>{PlayerName}, Lvl: {PlayerLevel}</p>
            <button
                type="button"
                onclick={goToProfile}
                aria-label={`View profile for ${PlayerName}`}
                class="rounded-full focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-blue-700"
            >
                <img src="/ProfilePicturePlaceholder.webp" alt="" class="h-8 w-8 rounded-full" />
            </button>
        </div>
    </header>

    <!-- Main Menu -->
    <main class="mx-auto grid w-full max-w-7xl grid-cols-1 gap-8 px-4 py-8 lg:grid-cols-2 lg:items-center lg:py-12">
        <section aria-labelledby="main-menu-heading" class="flex flex-col items-center gap-4 rounded-lg bg-black/10 p-6 sm:p-8">
            <h1 id="main-menu-heading" class="mb-2 text-2xl font-bold">Main Menu</h1>
            <button type="button" onclick={goToStartMatch} class="w-full max-w-sm rounded bg-green-500 px-8 py-6 text-xl text-white hover:bg-green-600 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                Start Match
            </button>
            <button type="button" onclick={goToPlayWithComputer} class="w-full max-w-sm rounded bg-green-500 px-4 py-3 text-xl text-white hover:bg-green-600 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                Play With Computer
            </button>
            <button type="button" onclick={goToRankings} class="w-full max-w-sm rounded bg-blue-500 px-4 py-3 text-white hover:bg-blue-600 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                Rankings
            </button>
        </section>
        <!-- Deck Selection -->
        <section aria-labelledby="deck-selection-heading" class="flex flex-col items-center gap-4 rounded-lg bg-black/10 p-6 sm:p-8">
            <h2 id="deck-selection-heading" class="text-2xl font-bold">Deck Selection</h2>
            <div class="flex items-center justify-center gap-4 sm:gap-8">
                <button
                    type="button"
                    onclick={goLeftDeck}
                    aria-label="Previous deck"
                    class="rounded bg-gray-500 px-4 py-3 text-white hover:bg-gray-600 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
                >
                    <span aria-hidden="true">←</span>
                </button>
                <img src="/DeckPlaceholder.png" alt="Deck placeholder" class="h-auto w-36 rounded-lg shadow-md sm:w-44" />
                <button
                    type="button"
                    onclick={goRightDeck}
                    aria-label="Next deck"
                    class="rounded bg-gray-500 px-4 py-3 text-white hover:bg-gray-600 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white"
                >
                    <span aria-hidden="true">→</span>
                </button>
            </div>
            <p class="text-lg font-bold">{CurDeckName}</p>
            <button type="button" onclick={manageDecks} class="rounded bg-gray-500 px-4 py-2 text-white hover:bg-gray-600 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-white">
                Manage Decks
            </button>
        </section>
    </main>
</div>