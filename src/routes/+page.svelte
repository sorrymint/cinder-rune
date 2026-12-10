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
        goto("/settings");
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

<!-- Player Information -->
<div class="absolute top-0 right-0 bg-gray-200 p-4 shadow-md flex items-center gap-3">
    <p>{PlayerName}, Lvl: {PlayerLevel}</p>
    <img onclick={goToProfile} src="/ProfilePicturePlaceholder.webp" alt="Profile Picture" class="w-8 h-8 rounded-full"/>
</div>


<!-- Navigation Buttons -->
<div>
    <button onclick={logOut} class="absolute top-0 left-0 bg-red-500 text-white px-4 py-2 hover:bg-red-600">
        Log Out
    </button>

    <button onclick={friendsList} class="absolute top-0 right-[200px] bg-red-500 text-white px-4 py-2 hover:bg-red-600">
        Friends List
    </button>

    <button onclick={settings} class="absolute bottom-0 left-0 bg-gray-500 text-white px-4 py-2 hover:bg-gray-600">
        Settings
    </button>
</div>


<!-- Main Menu -->
<div>
    <button onclick={goToStartMatch} class="absolute top-[150px] right-[800px] bg-green-500 text-white px-12 py-8 text-xl hover:bg-green-600">
        Start Match
    </button>

    <button onclick={goToPlayWithComputer} class="absolute top-[250px] right-[795px] bg-green-500 text-white px-4 py-2 text-xl hover:bg-green-600">
        Play With Computer
    </button>

    <button onclick={goToRankings} class="absolute top-[300px] right-[850px] bg-blue-500 text-white px-4 py-2 hover:bg-blue-600">
        Rankings
    </button>
</div>


<!-- Deck Selection -->
<div>
    <button onclick={goLeftDeck} class="absolute bottom-[200px] right-[500px] bg-gray-500 text-white px-4 py-2 hover:bg-gray-600">
        ⬅️
    </button>

    <button onclick={goRightDeck} class="absolute bottom-[200px] right-[100px] bg-gray-500 text-white px-4 py-2 hover:bg-gray-600">
        ➡️
    </button>

    <img src="/DeckPlaceholder.png" alt="Deck Placeholder" class="absolute bottom-[150px] right-[255px] w-35 h-50 rounded-lg shadow-md"/>

    <p class="absolute bottom-[100px] right-[265px] text-lg font-bold">
        {CurDeckName}
    </p>

    <button onclick={manageDecks} class="absolute bottom-[50px] right-[250px] bg-gray-500 text-white px-4 py-2 hover:bg-gray-600">
        Manage Decks
    </button>
</div>