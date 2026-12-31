local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local targetName = "xubfjgugjvvhcifb"

local MAX_PETS_TO_PICK = 5
local STEP_DELAY = 1.0
local PET_PICK_DELAY = 1.0

-- Dán nguyên raw JSON (format giống https://list-brain.vercel.app/data.json) vào đây
local RAW_JSON = [=[
{
  "meta": {
    "source": "https://rblxguide.com/games/steal-a-brainrot/brainrots",
    "fetched": "2026-12-31",
    "total": 659,
    "type_order": [
      "Common",
      "Rare",
      "Epic",
      "Legendary",
      "Mythic",
      "Brainrot God",
      "Secret",
      "OG",
      "Misc"
    ],
    "counts": {
      "Common": 12,
      "Rare": 12,
      "Epic": 21,
      "Legendary": 28,
      "Mythic": 40,
      "Brainrot God": 112,
      "Secret": 405,
      "OG": 6,
      "Misc": 23
    },
    "sort": "Grouped by type in rarity order (Common -\u003E Secret, then OG, Misc); within each type sorted by income descending; $0/no-income last"
  },
  "brainrots": [
    {
      "no": 1,
      "name": "Holy Arepa",
      "type": "Common",
      "income": "$14/s",
      "income_value": 14,
      "slug": "holy-arepa",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/holy-arepa.png",
      "id": "a1438fbb-1ea9-458c-b581-83960e866f9b"
    },
    {
      "no": 2,
      "name": "Pipi Corni",
      "type": "Common",
      "income": "$14/s",
      "income_value": 14,
      "slug": "pipi-corni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pipi-corni.png",
      "id": "80714850-45a8-4015-b1d8-880fec410107"
    },
    {
      "no": 3,
      "name": "Pipi Kiwi",
      "type": "Common",
      "income": "$13/s",
      "income_value": 13,
      "slug": "pipi-kiwi",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pipi-kiwi.png",
      "id": "961017ce-929b-4fef-b1fd-f175f70f1c24"
    },
    {
      "no": 4,
      "name": "Tartaragno",
      "type": "Common",
      "income": "$13/s",
      "income_value": 13,
      "slug": "tartaragno",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tartaragno.png",
      "id": "bb2d2673-08fe-4ee0-9116-8325a52af8de"
    },
    {
      "no": 5,
      "name": "Raccooni Jandelini",
      "type": "Common",
      "income": "$12/s",
      "income_value": 12,
      "slug": "raccooni-jandelini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/raccooni-jandelini.png",
      "id": "ebabd61c-d845-41c9-9358-2d8b13b247c5"
    },
    {
      "no": 6,
      "name": "Noobini Santanini",
      "type": "Common",
      "income": "$11/s",
      "income_value": 11,
      "slug": "noobini-santanini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noobini-santanini.png",
      "id": "21520db1-6794-4ea4-9289-c7aabad27421"
    },
    {
      "no": 7,
      "name": "Svinina Bombardino",
      "type": "Common",
      "income": "$10/s",
      "income_value": 10,
      "slug": "svinina-bombardino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/svinina-bombardino.png",
      "id": "dcd55224-1df0-4625-87dd-0cb13a6b1dba"
    },
    {
      "no": 8,
      "name": "Talpa Di Fero",
      "type": "Common",
      "income": "$9/s",
      "income_value": 9,
      "slug": "talpa-di-fero",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/talpa-di-fero.png",
      "id": "736a2086-ed88-4338-aa7d-313355f2e854"
    },
    {
      "no": 9,
      "name": "Fluriflura",
      "type": "Common",
      "income": "$7/s",
      "income_value": 7,
      "slug": "fluriflura",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fluriflura.png",
      "id": "a335d438-d231-4123-b214-c030a5cbeef8"
    },
    {
      "no": 10,
      "name": "Tim Cheese",
      "type": "Common",
      "income": "$5/s",
      "income_value": 5,
      "slug": "tim-cheese",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tim-cheese.png",
      "id": "454f69f6-b92c-4cb9-8c20-9d27ffb12549"
    },
    {
      "no": 11,
      "name": "Lirilì Larilà",
      "type": "Common",
      "income": "$3/s",
      "income_value": 3,
      "slug": "lirili-larila",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lirili-larila.png",
      "id": "b7a72509-015d-4be4-962b-98b3499eedb7"
    },
    {
      "no": 12,
      "name": "Noobini Pizzanini",
      "type": "Common",
      "income": "$1/s",
      "income_value": 1,
      "slug": "noobini-pizzanini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noobini-pizzanini.png",
      "id": "0b609a9d-622d-4d81-bad2-39a8298086f7"
    },
    {
      "no": 13,
      "name": "Pinealotto Fruttarino",
      "type": "Rare",
      "income": "$75/s",
      "income_value": 75,
      "slug": "pinealotto-fruttarino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pinealotto-fruttarino.png",
      "id": "ea5672d5-4d57-446c-abfd-0d2c421b39eb"
    },
    {
      "no": 14,
      "name": "Pengolino Nuvoletto",
      "type": "Rare",
      "income": "$72/s",
      "income_value": 72,
      "slug": "pengolino-nuvoletto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pengolino-nuvoletto.webp",
      "id": "70b348a9-ddbc-46bc-8299-7447b826cdbb"
    },
    {
      "no": 15,
      "name": "Pipi Avocado",
      "type": "Rare",
      "income": "$70/s",
      "income_value": 70,
      "slug": "pipi-avocado",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pipi-avocado.png",
      "id": "30a3b450-4188-40e6-8192-6547e362318b"
    },
    {
      "no": 16,
      "name": "Frogo Elfo",
      "type": "Rare",
      "income": "$67/s",
      "income_value": 67,
      "slug": "frogo-elfo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/frogo-elfo.png",
      "id": "5691fd9a-f42c-4c97-91ba-06e90799775e"
    },
    {
      "no": 17,
      "name": "Tric Trac Baraboom",
      "type": "Rare",
      "income": "$65/s",
      "income_value": 65,
      "slug": "tric-trac-baraboom",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tric-trac-baraboom.png",
      "id": "a75c85ea-d9d0-4a66-a5c1-4cb4057e2308"
    },
    {
      "no": 18,
      "name": "Cupcake Koala",
      "type": "Rare",
      "income": "$60/s",
      "income_value": 60,
      "slug": "cupcake-koala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cupcake-koala.webp",
      "id": "3449f032-d43c-4857-a619-520b94590ffd"
    },
    {
      "no": 19,
      "name": "Ta Ta Ta Ta Sahur",
      "type": "Rare",
      "income": "$55/s",
      "income_value": 55,
      "slug": "ta-ta-ta-ta-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ta-ta-ta-ta-sahur.png",
      "id": "e197bfde-e284-4e09-975c-4ec4a44657f9"
    },
    {
      "no": 20,
      "name": "Cacto Hipopotamo",
      "type": "Rare",
      "income": "$50/s",
      "income_value": 50,
      "slug": "cacto-hipopotamo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cacto-hipopotamo.webp",
      "id": "7da0126b-9e3e-4854-87ee-2c0220c5f725"
    },
    {
      "no": 21,
      "name": "Boneca Ambalabu",
      "type": "Rare",
      "income": "$40/s",
      "income_value": 40,
      "slug": "boneca-ambalabu",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/boneca-ambalabu.png",
      "id": "0ba3f8c2-182f-4115-a1e4-f0b33e3d8d9e"
    },
    {
      "no": 22,
      "name": "Bandito Bobritto",
      "type": "Rare",
      "income": "$35/s",
      "income_value": 35,
      "slug": "bandito-bobritto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bandito-bobritto.png",
      "id": "69e99b1b-40ef-4942-96d0-5c528beb5b7b"
    },
    {
      "no": 23,
      "name": "Gangster Footera",
      "type": "Rare",
      "income": "$30/s",
      "income_value": 30,
      "slug": "gangster-footera",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gangster-footera.png",
      "id": "a0fac1a2-d77d-40f7-8ccb-7f5a18a92608"
    },
    {
      "no": 24,
      "name": "Trippi Troppi",
      "type": "Rare",
      "income": "$15/s",
      "income_value": 15,
      "slug": "trippi-troppi",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/trippi-troppi.png",
      "id": "b8a7dab8-f6a3-4e5d-9e7b-736bd41d67d7"
    },
    {
      "no": 25,
      "name": "Mummio Rappitto",
      "type": "Epic",
      "income": "$325/s",
      "income_value": 325,
      "slug": "mummio-rappitto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mummio-rappitto.png",
      "id": "c79e1748-9d3d-4c0e-96da-d276fd4d2690"
    },
    {
      "no": 26,
      "name": "Penguino Cocosino",
      "type": "Epic",
      "income": "$300/s",
      "income_value": 300,
      "slug": "penguino-cocosino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/penguino-cocosino.png",
      "id": "35e772b8-07f3-4260-a92e-3be94d0fc538"
    },
    {
      "no": 27,
      "name": "Wombo Rollo",
      "type": "Epic",
      "income": "$275/s",
      "income_value": 275,
      "slug": "wombo-rollo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/wombo-rollo.png",
      "id": "8b7b21f9-f2bc-41e2-94ec-ebe13ee14667"
    },
    {
      "no": 28,
      "name": "Penguin Tree",
      "type": "Epic",
      "income": "$270/s",
      "income_value": 270,
      "slug": "penguin-tree",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/penguin-tree.png",
      "id": "73f46339-f108-457d-a4e5-ccc2970012da"
    },
    {
      "no": 29,
      "name": "Doi Doi Do",
      "type": "Epic",
      "income": "$260/s",
      "income_value": 260,
      "slug": "doi-doi-do",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/doi-doi-do.png",
      "id": "fa3041ad-c970-48df-aa3a-8c1fb26e7f1e"
    },
    {
      "no": 30,
      "name": "Gato Celesto",
      "type": "Epic",
      "income": "$250/s",
      "income_value": 250,
      "slug": "gato-celesto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gato-celesto.webp",
      "id": "75aa368c-b26a-4ef2-84d9-bfe6a1d5a250"
    },
    {
      "no": 31,
      "name": "Salamino Penguino",
      "type": "Epic",
      "income": "$250/s",
      "income_value": 250,
      "slug": "salamino-penguino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/salamino-penguino.png",
      "id": "61343b27-c7cc-4534-9b44-8dc1e2efe791"
    },
    {
      "no": 32,
      "name": "Frogato Pirato",
      "type": "Epic",
      "income": "$240/s",
      "income_value": 240,
      "slug": "frogato-pirato",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/frogato-pirato.png",
      "id": "a66cf3f6-2a0a-4898-8d2e-4d36d2d596ed"
    },
    {
      "no": 33,
      "name": "Mangolini Parrocini",
      "type": "Epic",
      "income": "$235/s",
      "income_value": 235,
      "slug": "mangolini-parrocini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mangolini-parrocini.png",
      "id": "f0c28c17-c574-4b23-a268-5a6d9cf3bd46"
    },
    {
      "no": 34,
      "name": "Penguino Pumpkino",
      "type": "Epic",
      "income": "$235/s",
      "income_value": 235,
      "slug": "penguino-pumpkino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/penguino-pumpkino.webp",
      "id": "c281edc0-b123-41b3-b3d4-03fbbc84f039"
    },
    {
      "no": 35,
      "name": "Avocadini Guffo",
      "type": "Epic",
      "income": "$225/s",
      "income_value": 225,
      "slug": "avocadini-guffo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/avocadini-guffo.png",
      "id": "5fa4343f-c95b-4ef3-8025-aa437ec47fca"
    },
    {
      "no": 36,
      "name": "Ti Ti Ti Sahur",
      "type": "Epic",
      "income": "$225/s",
      "income_value": 225,
      "slug": "ti-ti-ti-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ti-ti-ti-sahur.png",
      "id": "a7cb8028-3899-4387-a9d0-91b8a4aae450"
    },
    {
      "no": 37,
      "name": "Brri Brri Bicus Dicus Bombicus",
      "type": "Epic",
      "income": "$175/s",
      "income_value": 175,
      "slug": "brri-brri-bicus-dicus-bombicus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/brri-brri-bicus-dicus-bombicus.png",
      "id": "dd941cce-65b7-4513-b2f6-4db3ef2ad8d0"
    },
    {
      "no": 38,
      "name": "Perochello Lemonchello",
      "type": "Epic",
      "income": "$160/s",
      "income_value": 160,
      "slug": "perochello-lemonchello",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/perochello-lemonchello.png",
      "id": "6b5051b0-b4e8-4ee4-bc0b-94f9f17ca605"
    },
    {
      "no": 39,
      "name": "Bananita Dolphinita",
      "type": "Epic",
      "income": "$150/s",
      "income_value": 150,
      "slug": "bananita-dolphinita",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bananita-dolphinita.webp",
      "id": "7a2d475b-0a86-46b3-8092-21dfb088b4d3"
    },
    {
      "no": 40,
      "name": "Malame Amarele",
      "type": "Epic",
      "income": "$140/s",
      "income_value": 140,
      "slug": "malame-amarele",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/malame-amarele.webp",
      "id": "31800f50-070f-4f0c-87f0-edd85c9b5b64"
    },
    {
      "no": 41,
      "name": "Bambini Crostini",
      "type": "Epic",
      "income": "$135/s",
      "income_value": 135,
      "slug": "bambini-crostini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bambini-crostini.webp",
      "id": "58e60f5b-0b65-47f5-9b6e-1086fa65a4ae"
    },
    {
      "no": 42,
      "name": "Trulimero Trulicina",
      "type": "Epic",
      "income": "$125/s",
      "income_value": 125,
      "slug": "trulimero-trulicina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/trulimero-trulicina.png",
      "id": "25a62c22-5617-4850-b5c4-576730ceb37f"
    },
    {
      "no": 43,
      "name": "Avocadini Antilopini",
      "type": "Epic",
      "income": "$115/s",
      "income_value": 115,
      "slug": "avocadini-antilopini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/avocadini-antilopini.png",
      "id": "79680a8c-9458-4974-8ce3-72705ad26e61"
    },
    {
      "no": 44,
      "name": "Brr Brr Patapim",
      "type": "Epic",
      "income": "$100/s",
      "income_value": 100,
      "slug": "brr-brr-patapim",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/brr-brr-patapim.png",
      "id": "800bc897-6c2c-4689-a0e8-4cad27164c71"
    },
    {
      "no": 45,
      "name": "Cappuccino Assassino",
      "type": "Epic",
      "income": "$75/s",
      "income_value": 75,
      "slug": "cappuccino-assassino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cappuccino-assassino.png",
      "id": "ac30febb-19e6-4f95-9ee5-8cc8a45c7f51"
    },
    {
      "no": 46,
      "name": "Easter Bunny",
      "type": "Legendary",
      "income": "$5.2M/s",
      "income_value": 5200000,
      "slug": "easter-bunny",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/easter-bunny.png",
      "id": "9dde883a-b199-4960-baf0-f1d5dd5be17f"
    },
    {
      "no": 47,
      "name": "Seraphino Gruyero",
      "type": "Legendary",
      "income": "$1.9K/s",
      "income_value": 1900,
      "slug": "seraphino-gruyero",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/seraphino-gruyero.png",
      "id": "f109aeea-4ba2-4934-8a7f-d2dff4e7d7ac"
    },
    {
      "no": 48,
      "name": "Buho de Fuego",
      "type": "Legendary",
      "income": "$1.8K/s",
      "income_value": 1800,
      "slug": "buho-de-fuego",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/buho-de-fuego.png",
      "id": "7cd3e87a-d3b1-4fec-a569-eb581ab25dbb"
    },
    {
      "no": 49,
      "name": "Electro Quacko",
      "type": "Legendary",
      "income": "$1.8K/s",
      "income_value": 1800,
      "slug": "electro-quacko",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/electro-quacko.webp",
      "id": "21e7e699-6933-490f-82f4-28c3a49b74b8"
    },
    {
      "no": 50,
      "name": "Sealo Regalo",
      "type": "Legendary",
      "income": "$1.8K/s",
      "income_value": 1800,
      "slug": "sealo-regalo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sealo-regalo.png",
      "id": "9472e8e3-29d9-4973-8b99-afcab5c0c822"
    },
    {
      "no": 51,
      "name": "Sigma Girl",
      "type": "Legendary",
      "income": "$1.8K/s",
      "income_value": 1800,
      "slug": "sigma-girl",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sigma-girl.png",
      "id": "7f1c13e0-c009-42c7-8475-44400fe8819d"
    },
    {
      "no": 52,
      "name": "Puffaball",
      "type": "Legendary",
      "income": "$1.5K/s",
      "income_value": 1500,
      "slug": "puffaball",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/puffaball.webp",
      "id": "75086ee1-ac93-43df-ae7c-721fcf501e00"
    },
    {
      "no": 53,
      "name": "Chocco Bunny",
      "type": "Legendary",
      "income": "$1.4K/s",
      "income_value": 1400,
      "slug": "chocco-bunny",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chocco-bunny.png",
      "id": "6cbaedcd-7454-4160-bf01-886adfe1e897"
    },
    {
      "no": 54,
      "name": "Sigma Boy",
      "type": "Legendary",
      "income": "$1.35K/s",
      "income_value": 1350,
      "slug": "sigma-boy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sigma-boy.png",
      "id": "7f589a4f-a271-47d3-b345-01353a5f9e67"
    },
    {
      "no": 55,
      "name": "Buho del Cielo",
      "type": "Legendary",
      "income": "$1.3K/s",
      "income_value": 1300,
      "slug": "buho-del-cielo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/buho-del-cielo.webp",
      "id": "354e5aba-7ab7-4f51-9d3e-e7e566256808"
    },
    {
      "no": 56,
      "name": "Pi Pi Watermelon",
      "type": "Legendary",
      "income": "$1.3K/s",
      "income_value": 1300,
      "slug": "pi-pi-watermelon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pi-pi-watermelon.png",
      "id": "d7b31525-6030-4d68-a653-fb1ed23f001c"
    },
    {
      "no": 57,
      "name": "Pipi Watermelon",
      "type": "Legendary",
      "income": "$1.3K/s",
      "income_value": 1300,
      "slug": "pipi-watermelon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pipi-watermelon.png",
      "id": "fe69f1f5-e007-45b7-a2f7-6323c8976072"
    },
    {
      "no": 58,
      "name": "Pandaccini Bananini",
      "type": "Legendary",
      "income": "$1.25K/s",
      "income_value": 1250,
      "slug": "pandaccini-bananini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pandaccini-bananini.webp",
      "id": "f918d4e1-e321-4e9b-86b9-803de58c27ad"
    },
    {
      "no": 59,
      "name": "Bandito Axolito",
      "type": "Legendary",
      "income": "$1.2K/s",
      "income_value": 1200,
      "slug": "bandito-axolito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bandito-axolito.webp",
      "id": "940c84d9-4e7b-4972-ab89-1a199532761d"
    },
    {
      "no": 60,
      "name": "Cocosini Mama",
      "type": "Legendary",
      "income": "$1.2K/s",
      "income_value": 1200,
      "slug": "cocosini-mama",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cocosini-mama.png",
      "id": "ebff191f-4f9d-44cb-a3f4-cdb2d94e22f7"
    },
    {
      "no": 61,
      "name": "Quackula",
      "type": "Legendary",
      "income": "$1.2K/s",
      "income_value": 1200,
      "slug": "quackula",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/quackula.webp",
      "id": "5de82d68-4350-4c39-87d5-09f8f7ad1878"
    },
    {
      "no": 62,
      "name": "Strawberrelli Flamingelli",
      "type": "Legendary",
      "income": "$1.15K/s",
      "income_value": 1150,
      "slug": "strawberrelli-flamingelli",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/strawberrelli-flamingelli.png",
      "id": "7900fe7b-5bf8-4b92-bc0e-54393ec9e386"
    },
    {
      "no": 63,
      "name": "Pipi Potato",
      "type": "Legendary",
      "income": "$1.1K/s",
      "income_value": 1100,
      "slug": "pipi-potato",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pipi-potato.png",
      "id": "38007a0a-af3a-45c2-80e4-e5ed47411467"
    },
    {
      "no": 64,
      "name": "Blueberrinni Octopusini",
      "type": "Legendary",
      "income": "$1K/s",
      "income_value": 1000,
      "slug": "blueberrinni-octopusini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/blueberrinni-octopusini.png",
      "id": "5640d104-14d5-4e3b-b665-debab2c8cab4"
    },
    {
      "no": 65,
      "name": "Caramello Filtrello",
      "type": "Legendary",
      "income": "$1K/s",
      "income_value": 1000,
      "slug": "caramello-filtrello",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/caramello-filtrello.png",
      "id": "faf60d43-7610-4e1d-a3af-2b3c8c2ac6d1"
    },
    {
      "no": 66,
      "name": "Clickerino Crabo",
      "type": "Legendary",
      "income": "$1K/s",
      "income_value": 1000,
      "slug": "clickerino-crabo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/clickerino-crabo.png",
      "id": "ad7863c9-5119-4045-bdde-aa775f9bcc95"
    },
    {
      "no": 67,
      "name": "Quivioli Ameleonni",
      "type": "Legendary",
      "income": "$900/s",
      "income_value": 900,
      "slug": "quivioli-ameleonni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/quivioli-ameleonni.png",
      "id": "a204a0e3-6c3e-4d3c-a4dd-1874a5781dda"
    },
    {
      "no": 68,
      "name": "Glorbo Fruttodrillo",
      "type": "Legendary",
      "income": "$750/s",
      "income_value": 750,
      "slug": "glorbo-fruttodrillo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/glorbo-fruttodrillo.webp",
      "id": "bff3d682-9d29-41ff-aff0-54eac143eec3"
    },
    {
      "no": 69,
      "name": "Lionel Cactuseli",
      "type": "Legendary",
      "income": "$650/s",
      "income_value": 650,
      "slug": "lionel-cactuseli",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lionel-cactuseli.png",
      "id": "9b17dafc-bba9-4782-bcb4-de6529aba23e"
    },
    {
      "no": 70,
      "name": "Chef Crabracadabra",
      "type": "Legendary",
      "income": "$600/s",
      "income_value": 600,
      "slug": "chef-crabracadabra",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chef-crabracadabra.png",
      "id": "ab03fa9c-c260-42c2-bf12-bb0f2cac5591"
    },
    {
      "no": 71,
      "name": "Ballerina Cappuccina",
      "type": "Legendary",
      "income": "$500/s",
      "income_value": 500,
      "slug": "ballerina-cappuccina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ballerina-cappuccina.png",
      "id": "f2df6f53-aa7c-4848-989f-d9ec16aca030"
    },
    {
      "no": 72,
      "name": "Chimpanzini Bananini",
      "type": "Legendary",
      "income": "$300/s",
      "income_value": 300,
      "slug": "chimpanzini-bananini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chimpanzini-bananini.png",
      "id": "7f62765d-dc90-4ffd-bd06-8a422f418689"
    },
    {
      "no": 73,
      "name": "Burbaloni Loliloli",
      "type": "Legendary",
      "income": "$200/s",
      "income_value": 200,
      "slug": "burbaloni-loliloli",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/burbaloni-loliloli.png",
      "id": "114f0d5f-7c3b-4105-a9a3-c0216d2fa341"
    },
    {
      "no": 74,
      "name": "Tic Tic Ribbit",
      "type": "Mythic",
      "income": "$18.7K/s",
      "income_value": 18700,
      "slug": "tic-tic-ribbit",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tic-tic-ribbit.png",
      "id": "f2716943-d712-42b6-8306-ad3b0903fac1"
    },
    {
      "no": 75,
      "name": "Bucketoro",
      "type": "Mythic",
      "income": "$18.2K/s",
      "income_value": 18200,
      "slug": "bucketoro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bucketoro.png",
      "id": "052d92e1-ef77-4b57-9f46-19cb2b324130"
    },
    {
      "no": 76,
      "name": "Berenjello Angello",
      "type": "Mythic",
      "income": "$18K/s",
      "income_value": 18000,
      "slug": "berenjello-angello",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/berenjello-angello.webp",
      "id": "3b55d932-8a66-4fb3-86dc-b4582aa6c9fd"
    },
    {
      "no": 77,
      "name": "Frostino Vampiro",
      "type": "Mythic",
      "income": "$17.5K/s",
      "income_value": 17500,
      "slug": "frostino-vampiro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/frostino-vampiro.webp",
      "id": "174301b4-9e9c-4827-8ba6-77fb86058976"
    },
    {
      "no": 78,
      "name": "Fizzy Soda",
      "type": "Mythic",
      "income": "$17.2K/s",
      "income_value": 17200,
      "slug": "fizzy-soda",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fizzy-soda.webp",
      "id": "521b1a8f-c0b5-485e-9bde-dcd9962450fb"
    },
    {
      "no": 79,
      "name": "Tree Tree Tree Sahur",
      "type": "Mythic",
      "income": "$17K/s",
      "income_value": 17000,
      "slug": "tree-tree-tree-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tree-tree-tree-sahur.png",
      "id": "2cf91dc2-3f95-4054-9d07-8732e2c66530"
    },
    {
      "no": 80,
      "name": "Bananito Bandito",
      "type": "Mythic",
      "income": "$16.5K/s",
      "income_value": 16500,
      "slug": "bananito-bandito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bananito-bandito.png",
      "id": "d07ca214-799a-4d9d-9620-ed289dca493b"
    },
    {
      "no": 81,
      "name": "Jacko Spaventosa",
      "type": "Mythic",
      "income": "$16.2K/s",
      "income_value": 16200,
      "slug": "jacko-spaventosa",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/jacko-spaventosa.png",
      "id": "109ea2b6-3cec-467d-93ae-3fd3034d8084"
    },
    {
      "no": 82,
      "name": "Toiletto Focaccino",
      "type": "Mythic",
      "income": "$16K/s",
      "income_value": 16000,
      "slug": "toiletto-focaccino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/toiletto-focaccino.png",
      "id": "15dbd7a1-5ffa-4546-9804-ab8f457c48e1"
    },
    {
      "no": 83,
      "name": "Centrucci Nuclucci",
      "type": "Mythic",
      "income": "$15.5K/s",
      "income_value": 15500,
      "slug": "centrucci-nuclucci",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/centrucci-nuclucci.webp",
      "id": "7b8110c7-6122-4624-a725-0d72696b3cc3"
    },
    {
      "no": 84,
      "name": "Carrotini Brainini",
      "type": "Mythic",
      "income": "$15K/s",
      "income_value": 15000,
      "slug": "carrotini-brainini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/carrotini-brainini.png",
      "id": "83f3d186-1dc7-441d-8cd6-10c1c2e876c2"
    },
    {
      "no": 85,
      "name": "Cocoteddy",
      "type": "Mythic",
      "income": "$15K/s",
      "income_value": 15000,
      "slug": "cocoteddy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cocoteddy.webp",
      "id": "11961159-af40-4a21-8546-183bfd0517c9"
    },
    {
      "no": 86,
      "name": "Harpuccino",
      "type": "Mythic",
      "income": "$14K/s",
      "income_value": 14000,
      "slug": "harpuccino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/harpuccino.webp",
      "id": "a1a56a60-48ac-4ea5-9908-1939753c3ebb"
    },
    {
      "no": 87,
      "name": "Bee Loco",
      "type": "Mythic",
      "income": "$13.5K/s",
      "income_value": 13500,
      "slug": "bee-loco",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bee-loco.webp",
      "id": "dd9d7f73-ea3d-40a6-8128-76a79af8925e"
    },
    {
      "no": 88,
      "name": "Carloo",
      "type": "Mythic",
      "income": "$13.5K/s",
      "income_value": 13500,
      "slug": "carloo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/carloo.png",
      "id": "d29dea3d-a45c-451a-b613-a42421ba05e0"
    },
    {
      "no": 89,
      "name": "Cachorrito Melonito",
      "type": "Mythic",
      "income": "$13K/s",
      "income_value": 13000,
      "slug": "cachorrito-melonito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cachorrito-melonito.png",
      "id": "027e384f-708e-4c70-bb32-d9b2ec6d8781"
    },
    {
      "no": 90,
      "name": "Spongini Quackini",
      "type": "Mythic",
      "income": "$13K/s",
      "income_value": 13000,
      "slug": "spongini-quackini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spongini-quackini.webp",
      "id": "a23adc9c-6805-43fe-8b46-3774aef42126"
    },
    {
      "no": 91,
      "name": "Los Noobinis",
      "type": "Mythic",
      "income": "$12.5K/s",
      "income_value": 12500,
      "slug": "los-noobinis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-noobinis.png",
      "id": "82a0d29d-0d9f-457c-aa47-692ef96fd88e"
    },
    {
      "no": 92,
      "name": "Jingle Jingle Sahur",
      "type": "Mythic",
      "income": "$12.2K/s",
      "income_value": 12200,
      "slug": "jingle-jingle-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/jingle-jingle-sahur.png",
      "id": "3d0bd816-f50b-4ef1-86af-bb5b2fe62140"
    },
    {
      "no": 93,
      "name": "Tracoducotulu Delapeladustuz",
      "type": "Mythic",
      "income": "$12K/s",
      "income_value": 12000,
      "slug": "tracoducotulu-delapeladustuz",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tracoducotulu-delapeladustuz.png",
      "id": "db815be8-a28a-4bbf-bf82-4e491d07755a"
    },
    {
      "no": 94,
      "name": "Magi Ribbitini",
      "type": "Mythic",
      "income": "$11.5K/s",
      "income_value": 11500,
      "slug": "magi-ribbitini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/magi-ribbitini.png",
      "id": "e84d7b2f-5870-4816-8190-efb8a6fb25d1"
    },
    {
      "no": 95,
      "name": "Rhino Helicopterino",
      "type": "Mythic",
      "income": "$11K/s",
      "income_value": 11000,
      "slug": "rhino-helicopterino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rhino-helicopterino.webp",
      "id": "7333a12a-961e-4dc4-81b2-4650e108ad6b"
    },
    {
      "no": 96,
      "name": "Te Te Te Sahur",
      "type": "Mythic",
      "income": "$9.5K/s",
      "income_value": 9500,
      "slug": "te-te-te-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/te-te-te-sahur.png",
      "id": "ccfcc8a3-155f-4100-a809-2ac1eef8241b"
    },
    {
      "no": 97,
      "name": "Ganganzelli Trulala",
      "type": "Mythic",
      "income": "$9K/s",
      "income_value": 9000,
      "slug": "ganganzelli-trulala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ganganzelli-trulala.png",
      "id": "7d725ef6-5a6b-4ef4-ae3d-9c79304e0ae4"
    },
    {
      "no": 98,
      "name": "Lerulerulerule",
      "type": "Mythic",
      "income": "$8.75K/s",
      "income_value": 8750,
      "slug": "lerulerulerule",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lerulerulerule.png",
      "id": "76f41021-c463-4a09-a6ec-63e9bf03c192"
    },
    {
      "no": 99,
      "name": "Gorillo Watermelondrillo",
      "type": "Mythic",
      "income": "$8K/s",
      "income_value": 8000,
      "slug": "gorillo-watermelondrillo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gorillo-watermelondrillo.png",
      "id": "465caf71-0334-407a-9a2c-02f6064abf56"
    },
    {
      "no": 100,
      "name": "Stoppo Luminino",
      "type": "Mythic",
      "income": "$8K/s",
      "income_value": 8000,
      "slug": "stoppo-luminino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/stoppo-luminino.webp",
      "id": "daac8556-89cd-455b-8b18-6dfeee3d2ead"
    },
    {
      "no": 101,
      "name": "Cavallo Virtuoso",
      "type": "Mythic",
      "income": "$7.5K/s",
      "income_value": 7500,
      "slug": "cavallo-virtuoso",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cavallo-virtuoso.png",
      "id": "e33145b3-f9b9-4e45-baaa-8aae8134c5db"
    },
    {
      "no": 102,
      "name": "Avocadorilla",
      "type": "Mythic",
      "income": "$7K/s",
      "income_value": 7000,
      "slug": "avocadorilla",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/avocadorilla.png",
      "id": "d424873a-e9f7-4e6b-b54a-acd765715005"
    },
    {
      "no": 103,
      "name": "Tigrilini Watermelini",
      "type": "Mythic",
      "income": "$6.5K/s",
      "income_value": 6500,
      "slug": "tigrilini-watermelini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tigrilini-watermelini.png",
      "id": "f155d71d-c1eb-48d0-861f-2b2f0943a1ab"
    },
    {
      "no": 104,
      "name": "Zibra Zubra Zibralini",
      "type": "Mythic",
      "income": "$6K/s",
      "income_value": 6000,
      "slug": "zibra-zubra-zibralini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/zibra-zubra-zibralini.webp",
      "id": "31aa448d-3a65-41f3-88cc-38fad5276565"
    },
    {
      "no": 105,
      "name": "Bombombini Gusini",
      "type": "Mythic",
      "income": "$5K/s",
      "income_value": 5000,
      "slug": "bombombini-gusini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bombombini-gusini.webp",
      "id": "36d02fcf-9055-455b-90e9-6f383d2d8358"
    },
    {
      "no": 106,
      "name": "Spioniro Golubiro",
      "type": "Mythic",
      "income": "$3.5K/s",
      "income_value": 3500,
      "slug": "spioniro-golubiro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spioniro-golubiro.png",
      "id": "f9e5add5-4bbf-477b-81b2-dec8326ae49a"
    },
    {
      "no": 107,
      "name": "Brutto Gialutto",
      "type": "Mythic",
      "income": "$3K/s",
      "income_value": 3000,
      "slug": "brutto-gialutto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/brutto-gialutto.png",
      "id": "94d0c5a2-e787-4f7d-b0c2-121b536660cc"
    },
    {
      "no": 108,
      "name": "Bombardiro Crocodilo",
      "type": "Mythic",
      "income": "$2.5K/s",
      "income_value": 2500,
      "slug": "bombardiro-crocodilo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bombardiro-crocodilo.png",
      "id": "b6a1fe84-855d-459b-90ec-62085b62ae19"
    },
    {
      "no": 109,
      "name": "Orangutini Ananassini",
      "type": "Mythic",
      "income": "$2.1K/s",
      "income_value": 2100,
      "slug": "orangutini-ananassini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/orangutini-ananassini.png",
      "id": "6a9787f2-cde8-4854-8641-7beba834bb35"
    },
    {
      "no": 110,
      "name": "Rhino Toasterino",
      "type": "Mythic",
      "income": "$2.1K/s",
      "income_value": 2100,
      "slug": "rhino-toasterino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rhino-toasterino.png",
      "id": "0c03f554-a7dd-43f3-af53-93088cf91d77"
    },
    {
      "no": 111,
      "name": "Frigo Camelo",
      "type": "Mythic",
      "income": "$2K (formerly $1.9K $1.4K, $1.2K)/s",
      "income_value": 2000,
      "slug": "frigo-camelo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/frigo-camelo.png",
      "id": "f51020df-1ce1-4814-b8bc-50882af35c99"
    },
    {
      "no": 112,
      "name": "Tob Tobi Tobi",
      "type": "Mythic",
      "income": "$8.5k/s",
      "income_value": 8.5,
      "slug": "tob-tobi-tobi",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tob-tobi-tobi.png",
      "id": "60ed42f3-d562-4fdc-a954-604d1b8cb1b6"
    },
    {
      "no": 113,
      "name": "Mythic Lucky Block",
      "type": "Mythic",
      "income": "$0/s",
      "income_value": 0,
      "slug": "mythic-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mythic-lucky-block.webp",
      "id": "458723f4-a5f3-4db3-912f-799d26c5f83f"
    },
    {
      "no": 114,
      "name": "Nutcracker",
      "type": "Brainrot God",
      "income": "$324.75K/s",
      "income_value": 324750,
      "slug": "nutcracker",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/nutcracker.webp",
      "id": "805762e3-ae76-474b-b69e-8fc0e39fe6c3"
    },
    {
      "no": 115,
      "name": "Puffin Muffin",
      "type": "Brainrot God",
      "income": "$324.5K/s",
      "income_value": 324500,
      "slug": "puffin-muffin",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/puffin-muffin.webp",
      "id": "5d787711-7dc0-4dce-9842-024bba027951"
    },
    {
      "no": 116,
      "name": "Mortaruga",
      "type": "Brainrot God",
      "income": "$324K/s",
      "income_value": 324000,
      "slug": "mortaruga",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mortaruga.webp",
      "id": "ad8988ad-2a3c-409a-98b9-de60a3d76fe4"
    },
    {
      "no": 117,
      "name": "Piggino Dolcino",
      "type": "Brainrot God",
      "income": "$323K/s",
      "income_value": 323000,
      "slug": "piggino-dolcino",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/d/d4/Pudding_Pig.png/revision/latest?cb=20261212210448",
      "id": "db1030ba-0ac1-41b5-9bba-75e4464d3a08"
    },
    {
      "no": 118,
      "name": "Slushi Huski",
      "type": "Brainrot God",
      "income": "$322.5K/s",
      "income_value": 322500,
      "slug": "slushi-huski",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/slushi-huski.webp",
      "id": "b73e7672-17c0-4461-9e72-ac66a500c6a0"
    },
    {
      "no": 119,
      "name": "Candi Corni",
      "type": "Brainrot God",
      "income": "$321K/s",
      "income_value": 321000,
      "slug": "candi-corni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/candi-corni.webp",
      "id": "f33289b7-0327-4d3f-a7e7-fcd9198dd585"
    },
    {
      "no": 120,
      "name": "Robo Grafito",
      "type": "Brainrot God",
      "income": "$317.5K/s",
      "income_value": 317500,
      "slug": "robo-grafito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/robo-grafito.png",
      "id": "68130697-1f18-47f4-bd45-837954c21982"
    },
    {
      "no": 121,
      "name": "Tortuginni Sandcastlini",
      "type": "Brainrot God",
      "income": "$317.5K/s",
      "income_value": 317500,
      "slug": "tortuginni-sandcastlini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tortuginni-sandcastlini.png",
      "id": "3387d58e-c41f-4cef-96ab-3f0e52d01401"
    },
    {
      "no": 122,
      "name": "Flippo Marino",
      "type": "Brainrot God",
      "income": "$316K/s",
      "income_value": 316000,
      "slug": "flippo-marino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/flippo-marino.png",
      "id": "452f62c4-930e-42dd-9e72-94196dfe0362"
    },
    {
      "no": 123,
      "name": "Beavo Potto",
      "type": "Brainrot God",
      "income": "$315K/s",
      "income_value": 315000,
      "slug": "beavo-potto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/beavo-potto.png",
      "id": "586c81d9-6dca-467e-bcf8-a1eca71d24c7"
    },
    {
      "no": 124,
      "name": "Dumborino Miracello",
      "type": "Brainrot God",
      "income": "$315K/s",
      "income_value": 315000,
      "slug": "dumborino-miracello",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dumborino-miracello.webp",
      "id": "edf55b81-90ae-49a1-809c-351931e0a704"
    },
    {
      "no": 125,
      "name": "Eggdin Egg Egg Dun",
      "type": "Brainrot God",
      "income": "$310K/s",
      "income_value": 310000,
      "slug": "eggdin-egg-egg-dun",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/eggdin-egg-egg-dun.webp",
      "id": "e5cc6321-cfbd-4630-ab21-e2c6c57e93f5"
    },
    {
      "no": 126,
      "name": "Penguino Ornamino",
      "type": "Brainrot God",
      "income": "$310K/s",
      "income_value": 310000,
      "slug": "penguino-ornamino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/penguino-ornamino.webp",
      "id": "036ca196-2659-42f1-99d6-93f8e0e69c82"
    },
    {
      "no": 127,
      "name": "Clovkur Kurkur",
      "type": "Brainrot God",
      "income": "$305K/s",
      "income_value": 305000,
      "slug": "clovkur-kurkur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/clovkur-kurkur.webp",
      "id": "5e4ca38d-2310-45da-bd50-a406e4c48c4d"
    },
    {
      "no": 128,
      "name": "Appelini",
      "type": "Brainrot God",
      "income": "$300K/s",
      "income_value": 300000,
      "slug": "appelini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/appelini.webp",
      "id": "a4adcf20-4959-4c91-ac60-f11bddb0eb98"
    },
    {
      "no": 129,
      "name": "Skul Skuli Skuli",
      "type": "Brainrot God",
      "income": "$300K/s",
      "income_value": 300000,
      "slug": "skul-skuli-skuli",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/skul-skuli-skuli.webp",
      "id": "80b42f4a-296a-4e30-9fcb-a837484a9908"
    },
    {
      "no": 130,
      "name": "Tenini Ballini",
      "type": "Brainrot God",
      "income": "$300K/s",
      "income_value": 300000,
      "slug": "tenini-ballini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tenini-ballini.webp",
      "id": "5b59e2e7-64e5-4afc-a7fa-91395911a017"
    },
    {
      "no": 131,
      "name": "Karkerheart Luvkur",
      "type": "Brainrot God",
      "income": "$297.5K/s",
      "income_value": 297500,
      "slug": "karkerheart-luvkur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/karkerheart-luvkur.webp",
      "id": "bfa82f9a-085a-4c8b-a0c5-17533b2c5de2"
    },
    {
      "no": 132,
      "name": "Pop Pop Sahur",
      "type": "Brainrot God",
      "income": "$295K/s",
      "income_value": 295000,
      "slug": "pop-pop-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pop-pop-sahur.png",
      "id": "62f6c7d6-6822-4bfe-9c85-35e89d884671"
    },
    {
      "no": 133,
      "name": "Dolphini Jetskini",
      "type": "Brainrot God",
      "income": "$294.5K/s",
      "income_value": 294500,
      "slug": "dolphini-jetskini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dolphini-jetskini.webp",
      "id": "9320e574-06e2-45fc-94f4-4e72d7191986"
    },
    {
      "no": 134,
      "name": "Pandanini Frostini",
      "type": "Brainrot God",
      "income": "$294K/s",
      "income_value": 294000,
      "slug": "pandanini-frostini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pandanini-frostini.png",
      "id": "a5815c2d-61ea-4cc6-860e-1fad61fb1285"
    },
    {
      "no": 135,
      "name": "Ginger Cisterna",
      "type": "Brainrot God",
      "income": "$293.5K/s",
      "income_value": 293500,
      "slug": "ginger-cisterna",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ginger-cisterna.png",
      "id": "1aa67b5b-4e26-437f-8e16-7c9c81d60033"
    },
    {
      "no": 136,
      "name": "Frognog",
      "type": "Brainrot God",
      "income": "$292.5K/s",
      "income_value": 292500,
      "slug": "frognog",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/frognog.webp",
      "id": "b7d6c129-56cd-4228-abee-1b252e16754c"
    },
    {
      "no": 137,
      "name": "Tentacolo Tecnico",
      "type": "Brainrot God",
      "income": "$292.5K/s",
      "income_value": 292500,
      "slug": "tentacolo-tecnico",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tentacolo-tecnico.webp",
      "id": "57571adc-48cf-404d-ba3f-b78a88e99f87"
    },
    {
      "no": 138,
      "name": "Cocoa Assassino",
      "type": "Brainrot God",
      "income": "$291K/s",
      "income_value": 291000,
      "slug": "cocoa-assassino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cocoa-assassino.png",
      "id": "ff55dc3b-593f-464c-b2c8-a3f4dd65cb42"
    },
    {
      "no": 139,
      "name": "Belula Beluga",
      "type": "Brainrot God",
      "income": "$290K/s",
      "income_value": 290000,
      "slug": "belula-beluga",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/belula-beluga.png",
      "id": "dc59a0b8-f0ef-471c-946f-026586cd5a9c"
    },
    {
      "no": 140,
      "name": "Krupuk Pagi Pagi",
      "type": "Brainrot God",
      "income": "$290K/s",
      "income_value": 290000,
      "slug": "krupuk-pagi-pagi",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/krupuk-pagi-pagi.png",
      "id": "720099f8-9896-4e14-958e-e40857c7df19"
    },
    {
      "no": 141,
      "name": "Skull Skull Skull",
      "type": "Brainrot God",
      "income": "$290K/s",
      "income_value": 290000,
      "slug": "skull-skull-skull",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/skull-skull-skull.png",
      "id": "8a539ae6-7675-466f-ba2a-8f87aad54d99"
    },
    {
      "no": 142,
      "name": "Patteo",
      "type": "Brainrot God",
      "income": "$287.5K/s",
      "income_value": 287500,
      "slug": "patteo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/patteo.png",
      "id": "0df37665-06ac-4cba-8777-97e5d4cb528f"
    },
    {
      "no": 143,
      "name": "Brasilini Berimbini",
      "type": "Brainrot God",
      "income": "$285K/s",
      "income_value": 285000,
      "slug": "brasilini-berimbini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/brasilini-berimbini.png",
      "id": "7e449a8d-dde1-4177-9e61-2029f631aed8"
    },
    {
      "no": 144,
      "name": "Cappuccino Clownino",
      "type": "Brainrot God",
      "income": "$285K/s",
      "income_value": 285000,
      "slug": "cappuccino-clownino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cappuccino-clownino.png",
      "id": "26a24913-efda-4dbd-acdc-be6d999738cd"
    },
    {
      "no": 145,
      "name": "Mummelo Bandello",
      "type": "Brainrot God",
      "income": "$285K/s",
      "income_value": 285000,
      "slug": "mummelo-bandello",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mummelo-bandello.webp",
      "id": "57f568d9-a74c-4297-b721-b8dcd40fc2cd"
    },
    {
      "no": 146,
      "name": "Hippo Jacuzzo",
      "type": "Brainrot God",
      "income": "$282.5K/s",
      "income_value": 282500,
      "slug": "hippo-jacuzzo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/hippo-jacuzzo.png",
      "id": "3bb0f89e-d490-43d5-86a8-4c5f20bcd1b5"
    },
    {
      "no": 147,
      "name": "Luv Luv Luv",
      "type": "Brainrot God",
      "income": "$282.5K/s",
      "income_value": 282500,
      "slug": "luv-luv-luv",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/luv-luv-luv.webp",
      "id": "8245300a-96d6-42ef-a743-3edcf156409c"
    },
    {
      "no": 148,
      "name": "Anpali Babel",
      "type": "Brainrot God",
      "income": "$280K/s",
      "income_value": 280000,
      "slug": "anpali-babel",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/anpali-babel.png",
      "id": "8fb688f7-5ff6-4d4d-831a-073b2afa1aee"
    },
    {
      "no": 149,
      "name": "Astrolero Cervalero",
      "type": "Brainrot God",
      "income": "$280K/s",
      "income_value": 280000,
      "slug": "astrolero-cervalero",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/astrolero-cervalero.webp",
      "id": "5591f2ab-081d-42dc-b3fd-f3216e259ff3"
    },
    {
      "no": 150,
      "name": "Lemonita Splashita",
      "type": "Brainrot God",
      "income": "$280K/s",
      "income_value": 280000,
      "slug": "lemonita-splashita",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lemonita-splashita.png",
      "id": "90a32fb7-5228-44f7-ab40-9e786ce32d13"
    },
    {
      "no": 151,
      "name": "Noo La Polizia",
      "type": "Brainrot God",
      "income": "$280K/s",
      "income_value": 280000,
      "slug": "noo-la-polizia",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noo-la-polizia.png",
      "id": "f0febd38-64f4-46e1-9488-5befc16c4b67"
    },
    {
      "no": 152,
      "name": "Chrismasmamat",
      "type": "Brainrot God",
      "income": "$277.5K/s",
      "income_value": 277500,
      "slug": "chrismasmamat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chrismasmamat.png",
      "id": "e7eb70d8-e2ef-4870-ba00-4760eccc4bfe"
    },
    {
      "no": 153,
      "name": "Bambu Bambu Sahur",
      "type": "Brainrot God",
      "income": "$275K/s",
      "income_value": 275000,
      "slug": "bambu-bambu-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bambu-bambu-sahur.png",
      "id": "0ddb07a1-e7ee-47fc-86e9-954204967409"
    },
    {
      "no": 154,
      "name": "Los Gattitos",
      "type": "Brainrot God",
      "income": "$275K/s",
      "income_value": 275000,
      "slug": "los-gattitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-gattitos.png",
      "id": "741de5ea-09c5-40f9-9148-efeef53344e0"
    },
    {
      "no": 155,
      "name": "Mastodontico Telepiedone",
      "type": "Brainrot God",
      "income": "$275K/s",
      "income_value": 275000,
      "slug": "mastodontico-telepiedone",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mastodontico-telepiedone.png",
      "id": "4502c43b-6c06-4874-a019-60ac49d62294"
    },
    {
      "no": 156,
      "name": "Boba Panda",
      "type": "Brainrot God",
      "income": "$270K/s",
      "income_value": 270000,
      "slug": "boba-panda",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/boba-panda.png",
      "id": "2962a2fa-116e-4048-8bde-8aad5983f15b"
    },
    {
      "no": 157,
      "name": "Bunny Tralala",
      "type": "Brainrot God",
      "income": "$270K/s",
      "income_value": 270000,
      "slug": "bunny-tralala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bunny-tralala.webp",
      "id": "87596487-6a35-485b-a1f2-86f8a82f82cd"
    },
    {
      "no": 158,
      "name": "Piccionetta Machina",
      "type": "Brainrot God",
      "income": "$270K/s",
      "income_value": 270000,
      "slug": "piccionetta-machina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/piccionetta-machina.png",
      "id": "15860058-ecc7-4560-89ab-db3933d947bc"
    },
    {
      "no": 159,
      "name": "Buho de Noelo",
      "type": "Brainrot God",
      "income": "$267.5K/s",
      "income_value": 267500,
      "slug": "buho-de-noelo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/buho-de-noelo.png",
      "id": "913b99af-2f0a-4b63-bcac-24f44b211709"
    },
    {
      "no": 160,
      "name": "Frio Ninja",
      "type": "Brainrot God",
      "income": "$265K/s",
      "income_value": 265000,
      "slug": "frio-ninja",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/frio-ninja.png",
      "id": "a342922f-7210-41dc-bca4-b47e7020adc7"
    },
    {
      "no": 161,
      "name": "Lumaca Malefica",
      "type": "Brainrot God",
      "income": "$265K/s",
      "income_value": 265000,
      "slug": "lumaca-malefica",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lumaca-malefica.png",
      "id": "d02cf236-e907-4ed4-82ab-c5a51222a45d"
    },
    {
      "no": 162,
      "name": "Quackalena",
      "type": "Brainrot God",
      "income": "$265K/s",
      "income_value": 265000,
      "slug": "quackalena",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/quackalena.png",
      "id": "0340609c-1060-40c0-a664-69f39523009c"
    },
    {
      "no": 163,
      "name": "Los Tipi Tacos",
      "type": "Brainrot God",
      "income": "$260K/s",
      "income_value": 260000,
      "slug": "los-tipi-tacos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-tipi-tacos.webp",
      "id": "16b30443-b3d5-4a46-9773-60a6cc6fbc55"
    },
    {
      "no": 164,
      "name": "Tootini Shrimpini",
      "type": "Brainrot God",
      "income": "$260K/s",
      "income_value": 260000,
      "slug": "tootini-shrimpini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tootini-shrimpini.png",
      "id": "9ca614f9-2f2f-429f-b0dd-fa4b57bc5ea8"
    },
    {
      "no": 165,
      "name": "Ginger Globo",
      "type": "Brainrot God",
      "income": "$257.5K/s",
      "income_value": 257500,
      "slug": "ginger-globo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ginger-globo.png",
      "id": "cbc99d0e-1629-431d-92f0-804abda5cbab"
    },
    {
      "no": 166,
      "name": "Yeti Claus",
      "type": "Brainrot God",
      "income": "$257.5K/s",
      "income_value": 257500,
      "slug": "yeti-claus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/yeti-claus.png",
      "id": "81b3b3ee-a9c3-4ea5-99af-933b637c0dfb"
    },
    {
      "no": 167,
      "name": "Lazy Ducky",
      "type": "Brainrot God",
      "income": "$255K/s",
      "income_value": 255000,
      "slug": "lazy-ducky",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lazy-ducky.webp",
      "id": "50350bb8-5318-4119-bffa-4baddff42c06"
    },
    {
      "no": 168,
      "name": "Trenotubo Axolotrico 9000",
      "type": "Brainrot God",
      "income": "$255K/s",
      "income_value": 255000,
      "slug": "trenotubo-axolotrico-9000",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/trenotubo-axolotrico-9000.webp",
      "id": "767f3da4-cc83-4fb7-8b88-98e6ecd8b6f7"
    },
    {
      "no": 169,
      "name": "Mummy Ambalabu",
      "type": "Brainrot God",
      "income": "$250K/s",
      "income_value": 250000,
      "slug": "mummy-ambalabu",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mummy-ambalabu.webp",
      "id": "1c1c326c-7875-4c2b-b863-59fb55abfd22"
    },
    {
      "no": 170,
      "name": "Snailenzo",
      "type": "Brainrot God",
      "income": "$250K/s",
      "income_value": 250000,
      "slug": "snailenzo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/snailenzo.png",
      "id": "f0855964-5483-4a2d-989c-623f2f58df58"
    },
    {
      "no": 171,
      "name": "Squalanana",
      "type": "Brainrot God",
      "income": "$250K/s",
      "income_value": 250000,
      "slug": "squalanana",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/squalanana.png",
      "id": "b97d077b-b6d0-425c-b4ac-9eeff6bf99e5"
    },
    {
      "no": 172,
      "name": "Tartaruga Cisterna",
      "type": "Brainrot God",
      "income": "$250K/s",
      "income_value": 250000,
      "slug": "tartaruga-cisterna",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tartaruga-cisterna.png",
      "id": "ed8a93a4-a981-40b1-ae90-d75b84d64b6f"
    },
    {
      "no": 173,
      "name": "Aquanaut",
      "type": "Brainrot God",
      "income": "$245K/s",
      "income_value": 245000,
      "slug": "aquanaut",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/aquanaut.png",
      "id": "81226023-cbd3-4157-9f90-f72457fc7f6c"
    },
    {
      "no": 174,
      "name": "Cacasito Satalito",
      "type": "Brainrot God",
      "income": "$240K/s",
      "income_value": 240000,
      "slug": "cacasito-satalito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cacasito-satalito.png",
      "id": "fc59f900-850d-4cdf-8c7d-61bdb78b4642"
    },
    {
      "no": 175,
      "name": "Orcalita Orcala",
      "type": "Brainrot God",
      "income": "$240K/s",
      "income_value": 240000,
      "slug": "orcalita-orcala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/orcalita-orcala.png",
      "id": "c8f78113-17d7-4dab-a1f1-a6e71d4a6adf"
    },
    {
      "no": 176,
      "name": "Crabbo Limonetta",
      "type": "Brainrot God",
      "income": "$235K/s",
      "income_value": 235000,
      "slug": "crabbo-limonetta",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/crabbo-limonetta.png",
      "id": "23f3463a-6a02-4dd5-8167-3f1572e052a9"
    },
    {
      "no": 177,
      "name": "Los Orcalitos",
      "type": "Brainrot God",
      "income": "$235K/s",
      "income_value": 235000,
      "slug": "los-orcalitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-orcalitos.png",
      "id": "7b222550-b81c-45c1-97b4-ebe90aef59a8"
    },
    {
      "no": 178,
      "name": "Tractoro Dinosauro",
      "type": "Brainrot God",
      "income": "$230K/s",
      "income_value": 230000,
      "slug": "tractoro-dinosauro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tractoro-dinosauro.png",
      "id": "8b7a9873-1b97-444d-96d8-7a8fec1365a4"
    },
    {
      "no": 179,
      "name": "Bombardini Tortinii",
      "type": "Brainrot God",
      "income": "$225K/s",
      "income_value": 225000,
      "slug": "bombardini-tortinii",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bombardini-tortinii.webp",
      "id": "7f5766e4-081f-4cfb-819d-02d0444be43b"
    },
    {
      "no": 180,
      "name": "Brr es Teh Patipum",
      "type": "Brainrot God",
      "income": "$225K/s",
      "income_value": 225000,
      "slug": "brr-es-teh-patipum",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/brr-es-teh-patipum.png",
      "id": "d598282b-58db-44cc-9e34-578773db53dc"
    },
    {
      "no": 181,
      "name": "Pakrahmatmatina",
      "type": "Brainrot God",
      "income": "$225K/s",
      "income_value": 225000,
      "slug": "pakrahmatmatina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pakrahmatmatina.png",
      "id": "bbaeb6b9-a566-48e4-bd51-36bd2693320a"
    },
    {
      "no": 182,
      "name": "Piccione Macchina",
      "type": "Brainrot God",
      "income": "$225K/s",
      "income_value": 225000,
      "slug": "piccione-macchina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/piccione-macchina.png",
      "id": "f6c0aeb6-b35f-46bf-835f-a92777ad8309"
    },
    {
      "no": 183,
      "name": "Los Bombinitos",
      "type": "Brainrot God",
      "income": "$220K/s",
      "income_value": 220000,
      "slug": "los-bombinitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-bombinitos.webp",
      "id": "18596ce2-e39a-4057-9e08-5dc3cf560708"
    },
    {
      "no": 184,
      "name": "Ballerina Peppermintina",
      "type": "Brainrot God",
      "income": "$215K/s",
      "income_value": 215000,
      "slug": "ballerina-peppermintina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ballerina-peppermintina.png",
      "id": "34760eb2-9a1b-4a42-a787-375fd682f98f"
    },
    {
      "no": 185,
      "name": "Pakrahmatmamat",
      "type": "Brainrot God",
      "income": "$215K/s",
      "income_value": 215000,
      "slug": "pakrahmatmamat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pakrahmatmamat.webp",
      "id": "b81e0f01-66a2-4a69-9f56-64d8f5375cbb"
    },
    {
      "no": 186,
      "name": "Los Tungtungtungcitos",
      "type": "Brainrot God",
      "income": "$210K/s",
      "income_value": 210000,
      "slug": "los-tungtungtungcitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-tungtungtungcitos.webp",
      "id": "964d6c57-9229-49dd-817f-548789a7fb2c"
    },
    {
      "no": 187,
      "name": "Santa Corni",
      "type": "Brainrot God",
      "income": "$207.5K/s",
      "income_value": 207500,
      "slug": "santa-corni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/santa-corni.webp",
      "id": "209030a0-22f8-4693-ae21-34a1f2e94073"
    },
    {
      "no": 188,
      "name": "Bulbito Bandito Traktorito",
      "type": "Brainrot God",
      "income": "$205K/s",
      "income_value": 205000,
      "slug": "bulbito-bandito-traktorito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bulbito-bandito-traktorito.png",
      "id": "6dfbe585-9189-4377-9ea4-19cc5000a22c"
    },
    {
      "no": 189,
      "name": "Ballerino Lololo",
      "type": "Brainrot God",
      "income": "$200K/s",
      "income_value": 200000,
      "slug": "ballerino-lololo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ballerino-lololo.png",
      "id": "c72c5a0a-08c7-4965-8f99-ba165e8b886e"
    },
    {
      "no": 190,
      "name": "Koala Parabala",
      "type": "Brainrot God",
      "income": "$200K/s",
      "income_value": 200000,
      "slug": "koala-parabala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/koala-parabala.png",
      "id": "b4cf96a0-878e-4db5-8b75-4307a3a93c63"
    },
    {
      "no": 191,
      "name": "Pineaplino",
      "type": "Brainrot God",
      "income": "$200K/s",
      "income_value": 200000,
      "slug": "pineaplino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pineaplino.webp",
      "id": "9b8952b4-e8d7-4040-9652-a8d3f66836ac"
    },
    {
      "no": 192,
      "name": "Las Capuchinas",
      "type": "Brainrot God",
      "income": "$185K/s",
      "income_value": 185000,
      "slug": "las-capuchinas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/las-capuchinas.png",
      "id": "bbdf3d34-093e-413e-8fe3-b278f805db84"
    },
    {
      "no": 193,
      "name": "Vampi Ribbitini",
      "type": "Brainrot God",
      "income": "$185K/s",
      "income_value": 185000,
      "slug": "vampi-ribbitini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/vampi-ribbitini.webp",
      "id": "03314f6b-0947-4acd-9777-05ecd9e872de"
    },
    {
      "no": 194,
      "name": "Sundrilla Sundae",
      "type": "Brainrot God",
      "income": "$180K/s",
      "income_value": 180000,
      "slug": "sundrilla-sundae",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sundrilla-sundae.webp",
      "id": "0d26559b-373d-48bc-a450-f0eea3315f0d"
    },
    {
      "no": 195,
      "name": "Trippi Troppi Troppa Trippa",
      "type": "Brainrot God",
      "income": "$175K/s",
      "income_value": 175000,
      "slug": "trippi-troppi-troppa-trippa",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/trippi-troppi-troppa-trippa.png",
      "id": "9a86ee05-5a6c-4605-86d0-63d461c156cf"
    },
    {
      "no": 196,
      "name": "Gattito Tacoto",
      "type": "Brainrot God",
      "income": "$165K/s",
      "income_value": 165000,
      "slug": "gattito-tacoto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gattito-tacoto.png",
      "id": "766139e3-3556-465a-8bdc-1bd95f8b35fe"
    },
    {
      "no": 197,
      "name": "Divino Platypio",
      "type": "Brainrot God",
      "income": "$160K/s",
      "income_value": 160000,
      "slug": "divino-platypio",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/divino-platypio.webp",
      "id": "c1f9e836-83c8-42c0-8553-ca04cb61a7eb"
    },
    {
      "no": 198,
      "name": "Los Chihuaninis",
      "type": "Brainrot God",
      "income": "$160K/s",
      "income_value": 160000,
      "slug": "los-chihuaninis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-chihuaninis.webp",
      "id": "2bc9e3b5-62ec-44f9-9194-af9e37ac197f"
    },
    {
      "no": 199,
      "name": "Capi Taco",
      "type": "Brainrot God",
      "income": "$155K/s",
      "income_value": 155000,
      "slug": "capi-taco",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/capi-taco.png",
      "id": "b1e09669-4ac8-4b42-9a54-ff8e62599ade"
    },
    {
      "no": 200,
      "name": "Jacko Jack Jack",
      "type": "Brainrot God",
      "income": "$150K/s",
      "income_value": 150000,
      "slug": "jacko-jack-jack",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/jacko-jack-jack.png",
      "id": "e5fa26d6-e372-48a5-a027-2a7b3979ff7f"
    },
    {
      "no": 201,
      "name": "Trenostruzzo Turbo 3000",
      "type": "Brainrot God",
      "income": "$150K/s",
      "income_value": 150000,
      "slug": "trenostruzzo-turbo-3000",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/trenostruzzo-turbo-3000.png",
      "id": "38cf5893-9c26-486c-8551-26d1906fa0d4"
    },
    {
      "no": 202,
      "name": "Urubini Flamenguini",
      "type": "Brainrot God",
      "income": "$150K/s",
      "income_value": 150000,
      "slug": "urubini-flamenguini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/urubini-flamenguini.png",
      "id": "fd4d145e-a5dd-4add-b9f9-4e7c2cf92288"
    },
    {
      "no": 203,
      "name": "Extinct Ballerina",
      "type": "Brainrot God",
      "income": "$125K/s",
      "income_value": 125000,
      "slug": "extinct-ballerina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/extinct-ballerina.png",
      "id": "8a3eb171-17fb-41eb-8518-e31f98cb501e"
    },
    {
      "no": 204,
      "name": "Vampira Cappuccina",
      "type": "Brainrot God",
      "income": "$125K/s",
      "income_value": 125000,
      "slug": "vampira-cappuccina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/vampira-cappuccina.png",
      "id": "7a9c155c-f2e4-4997-a65e-775edf50a04f"
    },
    {
      "no": 205,
      "name": "Vampira Cappucina",
      "type": "Brainrot God",
      "income": "$125K/s",
      "income_value": 125000,
      "slug": "vampira-cappucina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/vampira-cappucina.png",
      "id": "be7cadce-fde3-4db2-83b5-6e13d59b010a"
    },
    {
      "no": 206,
      "name": "Orcalero Orcala",
      "type": "Brainrot God",
      "income": "$100K/s",
      "income_value": 100000,
      "slug": "orcalero-orcala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/orcalero-orcala.png",
      "id": "bae066e8-9f12-4a7f-beeb-9c5f715d0704"
    },
    {
      "no": 207,
      "name": "Tralalita Tralala",
      "type": "Brainrot God",
      "income": "$100K/s",
      "income_value": 100000,
      "slug": "tralalita-tralala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tralalita-tralala.png",
      "id": "afb8d62b-b13c-48f6-8d01-0362e1cce5b8"
    },
    {
      "no": 208,
      "name": "Alessio",
      "type": "Brainrot God",
      "income": "$85K/s",
      "income_value": 85000,
      "slug": "alessio",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/alessio.png",
      "id": "21c18fa5-8eb2-422d-8889-2b922fe231cd"
    },
    {
      "no": 209,
      "name": "Odin Din Din Dun",
      "type": "Brainrot God",
      "income": "$75K/s",
      "income_value": 75000,
      "slug": "odin-din-din-dun",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/odin-din-din-dun.png",
      "id": "e2c41bb9-701e-4834-939a-307eceb9e1e5"
    },
    {
      "no": 210,
      "name": "Tipi Topi Taco",
      "type": "Brainrot God",
      "income": "$75K/s",
      "income_value": 75000,
      "slug": "tipi-topi-taco",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tipi-topi-taco.webp",
      "id": "8cf0673b-738c-4bf5-8265-3c11fd1f7b03"
    },
    {
      "no": 211,
      "name": "Unclito Samito",
      "type": "Brainrot God",
      "income": "$75K/s",
      "income_value": 75000,
      "slug": "unclito-samito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/unclito-samito.png",
      "id": "66153141-cbc5-4a2f-b756-b6fd136a4162"
    },
    {
      "no": 212,
      "name": "Espresso Signora",
      "type": "Brainrot God",
      "income": "$70K/s",
      "income_value": 70000,
      "slug": "espresso-signora",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/espresso-signora.png",
      "id": "1ebe3f4b-5ace-4534-9bb0-7ecf787af25e"
    },
    {
      "no": 213,
      "name": "Tigroligre Frutonni",
      "type": "Brainrot God",
      "income": "$60K/s",
      "income_value": 60000,
      "slug": "tigroligre-frutonni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tigroligre-frutonni.png",
      "id": "ca005d73-4ebf-4067-87e8-a5e5fd929998"
    },
    {
      "no": 214,
      "name": "Los Crocodillitos",
      "type": "Brainrot God",
      "income": "$55K/s",
      "income_value": 55000,
      "slug": "los-crocodillitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-crocodillitos.png",
      "id": "29e5562c-7f01-4129-955e-a2a0bc667e55"
    },
    {
      "no": 215,
      "name": "Matteo",
      "type": "Brainrot God",
      "income": "$50K/s",
      "income_value": 50000,
      "slug": "matteo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/matteo.png",
      "id": "8db0f16e-e8a2-427c-8dfb-5068db4ab5a8"
    },
    {
      "no": 216,
      "name": "Tralalero Tralala",
      "type": "Brainrot God",
      "income": "$50K/s",
      "income_value": 50000,
      "slug": "tralalero-tralala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tralalero-tralala.png",
      "id": "0c79390c-077d-415a-a190-1a29167e0ed3"
    },
    {
      "no": 217,
      "name": "Chihuanini Taconini",
      "type": "Brainrot God",
      "income": "$45K/s",
      "income_value": 45000,
      "slug": "chihuanini-taconini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chihuanini-taconini.png",
      "id": "da842830-dccd-4836-b1cc-b000d5214c48"
    },
    {
      "no": 218,
      "name": "Gattatino Nyanino",
      "type": "Brainrot God",
      "income": "$35K/s",
      "income_value": 35000,
      "slug": "gattatino-nyanino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gattatino-nyanino.webp",
      "id": "bd76cbec-5a16-4243-815e-7a357c43eeb9"
    },
    {
      "no": 219,
      "name": "Girafa Celestre",
      "type": "Brainrot God",
      "income": "$20K/s",
      "income_value": 20000,
      "slug": "girafa-celestre",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/girafa-celestre.png",
      "id": "ac98cd4f-a30c-4811-aa06-cde0c34ab485"
    },
    {
      "no": 220,
      "name": "Cocofanto Elefanto",
      "type": "Brainrot God",
      "income": "$19K (formerly 17.5K)/s",
      "income_value": 19000,
      "slug": "cocofanto-elefanto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cocofanto-elefanto.png",
      "id": "bd6c342f-a87e-4b2f-9d42-6f83202de852"
    },
    {
      "no": 221,
      "name": "Granchiello Spiritell",
      "type": "Brainrot God",
      "income": "$260k/s",
      "income_value": 260,
      "slug": "granchiello-spiritell",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/granchiello-spiritell.png",
      "id": "ac465210-6c76-45fb-88a8-a93c2042acb9"
    },
    {
      "no": 222,
      "name": "Corn Corn Corn Sahur",
      "type": "Brainrot God",
      "income": "$250k/s",
      "income_value": 250,
      "slug": "corn-corn-corn-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/corn-corn-corn-sahur.png",
      "id": "439214f7-1540-429d-850f-1e69ba1bb2e2"
    },
    {
      "no": 223,
      "name": "Tukanno Bananno",
      "type": "Brainrot God",
      "income": "$100k/s",
      "income_value": 100,
      "slug": "tukanno-bananno",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tukanno-bananno.png",
      "id": "e1376512-1bdd-4b7f-aec8-ea087fb8e401"
    },
    {
      "no": 224,
      "name": "Money Money Man",
      "type": "Brainrot God",
      "income": "$65k/s",
      "income_value": 65,
      "slug": "money-money-man",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/money-money-man.webp",
      "id": "26097b95-6a9b-481e-b1cd-63f036b247ed"
    },
    {
      "no": 225,
      "name": "Brainrot God Lucky Block",
      "type": "Brainrot God",
      "income": "$0/s",
      "income_value": 0,
      "slug": "brainrot-god-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/brainrot-god-lucky-block.png",
      "id": "76820c81-a17e-4ffc-bef4-5cdb7a7f1ded"
    },
    {
      "no": 226,
      "name": "Krampus",
      "type": "Secret",
      "income": "$450M/s",
      "income_value": 450000000,
      "slug": "krampus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/krampus.webp",
      "id": "037e56fe-fdbc-4635-a729-ea26ddb3d24b"
    },
    {
      "no": 227,
      "name": "Los Dragons",
      "type": "Secret",
      "income": "$425M/s",
      "income_value": 425000000,
      "slug": "los-dragons",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-dragons.png",
      "id": "82da76b1-aab8-4ad3-b3cf-d7ef55fdc071"
    },
    {
      "no": 228,
      "name": "Phoenix",
      "type": "Secret",
      "income": "$425M/s",
      "income_value": 425000000,
      "slug": "phoenix",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/phoenix.webp",
      "id": "b37c2a0d-0bf2-4be8-8e77-76ade0bb783e"
    },
    {
      "no": 229,
      "name": "Dragon Frostini",
      "type": "Secret",
      "income": "$400M/s",
      "income_value": 400000000,
      "slug": "dragon-frostini",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/a/a8/Dragon_Frostini.png/revision/latest?cb=20261212213309",
      "id": "71c7daaf-f34d-45c1-8077-adb5095d04e5"
    },
    {
      "no": 230,
      "name": "Griffin",
      "type": "Secret",
      "income": "$400M/s",
      "income_value": 400000000,
      "slug": "griffin",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/griffin.webp",
      "id": "3c17cef3-b50c-446e-a04a-5e9c396d7075"
    },
    {
      "no": 231,
      "name": "Dragon Aquanini",
      "type": "Secret",
      "income": "$375M/s",
      "income_value": 375000000,
      "slug": "dragon-aquanini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dragon-aquanini.png",
      "id": "e3c3175d-e62e-4ba9-8568-b79b4afaaafc"
    },
    {
      "no": 232,
      "name": "Dragon Gingerini",
      "type": "Secret",
      "income": "$350M/s",
      "income_value": 350000000,
      "slug": "dragon-gingerini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dragon-gingerini.webp",
      "id": "57b3a5c6-4d9b-4668-a08f-df384c653ae5"
    },
    {
      "no": 233,
      "name": "Plant Bros",
      "type": "Secret",
      "income": "$350M/s",
      "income_value": 350000000,
      "slug": "plant-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/plant-bros.webp",
      "id": "3e187b94-8b13-4e65-ae57-3bc1982d3dc0"
    },
    {
      "no": 234,
      "name": "Dragon Skeletonini",
      "type": "Secret",
      "income": "$325M/s",
      "income_value": 325000000,
      "slug": "dragon-skeletonini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dragon-skeletonini.webp",
      "id": "177e2054-4604-4d6a-a6b4-948251335ad5"
    },
    {
      "no": 235,
      "name": "Hydra Dragon Cannelloni",
      "type": "Secret",
      "income": "$300M/s(Formerly 350M)/s",
      "income_value": 300000000,
      "slug": "hydra-dragon-cannelloni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/hydra-dragon-cannelloni.webp",
      "id": "c3f7b1ef-9dc2-4228-a512-a0998bdce2ea"
    },
    {
      "no": 236,
      "name": "Polaroidini",
      "type": "Secret",
      "income": "$300M/s",
      "income_value": 300000000,
      "slug": "polaroidini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/polaroidini.png",
      "id": "4e7f73cd-07a6-4fd4-b420-706baea349e6"
    },
    {
      "no": 237,
      "name": "Signore Carapace",
      "type": "Secret",
      "income": "$275M/s",
      "income_value": 275000000,
      "slug": "signore-carapace",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/signore-carapace.png",
      "id": "19f09112-0e7e-46b3-9dc0-1555759cde8f"
    },
    {
      "no": 238,
      "name": "Arca Bros",
      "type": "Secret",
      "income": "$250M/s",
      "income_value": 250000000,
      "slug": "arca-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/arca-bros.webp",
      "id": "1be59933-f031-4dca-8979-d27ad5a1940f"
    },
    {
      "no": 239,
      "name": "Draculino",
      "type": "Secret",
      "income": "$250M/s",
      "income_value": 250000000,
      "slug": "draculino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/draculino.png",
      "id": "479a36e0-1da1-4cc3-8e88-fc99ae833ee1"
    },
    {
      "no": 240,
      "name": "Dragon Cannelloni",
      "type": "Secret",
      "income": "$250M/s",
      "income_value": 250000000,
      "slug": "dragon-cannelloni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dragon-cannelloni.png",
      "id": "8b025ed8-46d0-49ad-95ce-ea9f5fedeba3"
    },
    {
      "no": 241,
      "name": "Kitsune",
      "type": "Secret",
      "income": "$240M/s",
      "income_value": 240000000,
      "slug": "kitsune",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/kitsune.webp",
      "id": "1d5bf6fe-fdae-460a-8922-708bee807d6c"
    },
    {
      "no": 242,
      "name": "Scary Bros",
      "type": "Secret",
      "income": "$230M/s",
      "income_value": 230000000,
      "slug": "scary-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/scary-bros.webp",
      "id": "001ab8a3-ccef-4f4a-9231-a6f8b11a21e1"
    },
    {
      "no": 243,
      "name": "Love Love Bear",
      "type": "Secret",
      "income": "$225M/s",
      "income_value": 225000000,
      "slug": "love-love-bear",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/love-love-bear.webp",
      "id": "47f23503-4c32-4e3f-974c-939651a81fea"
    },
    {
      "no": 244,
      "name": "Moby Bros",
      "type": "Secret",
      "income": "$225M/s",
      "income_value": 225000000,
      "slug": "moby-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/moby-bros.png",
      "id": "6044c744-e607-4310-a239-99e07f207ec1"
    },
    {
      "no": 245,
      "name": "Hydra Serpent",
      "type": "Secret",
      "income": "$220M/s",
      "income_value": 220000000,
      "slug": "hydra-serpent",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/hydra-serpent.png",
      "id": "7edaa09f-32e6-4cf9-83f4-f334b745df2d"
    },
    {
      "no": 246,
      "name": "Arcadragon",
      "type": "Secret",
      "income": "$215M/s",
      "income_value": 215000000,
      "slug": "arcadragon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/arcadragon.webp",
      "id": "f977a4e1-4990-47f0-a9e1-852cb35ce952"
    },
    {
      "no": 247,
      "name": "Orchidox",
      "type": "Secret",
      "income": "$215M/s",
      "income_value": 215000000,
      "slug": "orchidox",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/orchidox.png",
      "id": "d9c068d3-5581-42cd-b686-b593e9aad6c8"
    },
    {
      "no": 248,
      "name": "Cabin Bros",
      "type": "Secret",
      "income": "$205M/s",
      "income_value": 205000000,
      "slug": "cabin-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cabin-bros.webp",
      "id": "2726eb95-2808-4d3e-9b81-1616157eaaf0"
    },
    {
      "no": 249,
      "name": "Digi Narwhal",
      "type": "Secret",
      "income": "$200M/s",
      "income_value": 200000000,
      "slug": "digi-narwhal",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/digi-narwhal.webp",
      "id": "5c41cc3c-ef32-461d-ab4c-1749fc7d0d23"
    },
    {
      "no": 250,
      "name": "Kraken",
      "type": "Secret",
      "income": "$200M/s",
      "income_value": 200000000,
      "slug": "kraken",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/kraken.png",
      "id": "7e37f91b-c85b-4899-b399-dd9297d57069"
    },
    {
      "no": 251,
      "name": "La Supreme Combinasion",
      "type": "Secret",
      "income": "$200M/s",
      "income_value": 200000000,
      "slug": "la-supreme-combinasion",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-supreme-combinasion.png",
      "id": "09716bdd-0bcc-45aa-8b33-f1c3155c2eff"
    },
    {
      "no": 252,
      "name": "Jolly Moby",
      "type": "Secret",
      "income": "$195M/s",
      "income_value": 195000000,
      "slug": "jolly-moby",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/jolly-moby.webp",
      "id": "0d77b0d8-faf9-4142-b913-99187390dd94"
    },
    {
      "no": 253,
      "name": "Kalika Bros",
      "type": "Secret",
      "income": "$190M/s",
      "income_value": 190000000,
      "slug": "kalika-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/kalika-bros.webp",
      "id": "82f4fa0b-f247-4b3f-a058-330242c53419"
    },
    {
      "no": 254,
      "name": "Cola Cat",
      "type": "Secret",
      "income": "$185M/s",
      "income_value": 185000000,
      "slug": "cola-cat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cola-cat.webp",
      "id": "e4a42b91-b1c8-4092-b3db-769c6aec60c7"
    },
    {
      "no": 255,
      "name": "Elefanto Frigo",
      "type": "Secret",
      "income": "$185M/s",
      "income_value": 185000000,
      "slug": "elefanto-frigo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/elefanto-frigo.png",
      "id": "616b73fe-3743-43e4-b73d-66a97f0b7043"
    },
    {
      "no": 256,
      "name": "Hydra Bunny",
      "type": "Secret",
      "income": "$185M/s",
      "income_value": 185000000,
      "slug": "hydra-bunny",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/hydra-bunny.webp",
      "id": "12cb1c74-3b38-4e9b-9b2a-094355e33e59"
    },
    {
      "no": 257,
      "name": "Medusini and Demonini",
      "type": "Secret",
      "income": "$180M/s",
      "income_value": 180000000,
      "slug": "medusini-and-demonini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/medusini-and-demonini.webp",
      "id": "a4178f5f-b67a-4052-b7ad-8934ac416ce5"
    },
    {
      "no": 258,
      "name": "Puppetmaster",
      "type": "Secret",
      "income": "$177.5M/s",
      "income_value": 177500000,
      "slug": "puppetmaster",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/puppetmaster.webp",
      "id": "be6108bb-0c55-4463-976e-49be65fc2391"
    },
    {
      "no": 259,
      "name": "Sammyni Bros",
      "type": "Secret",
      "income": "$177.5M/s",
      "income_value": 177500000,
      "slug": "sammyni-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sammyni-bros.webp",
      "id": "f22b0218-5ee9-4317-88fa-df20ef7d9ff2"
    },
    {
      "no": 260,
      "name": "Celestial Pegasus",
      "type": "Secret",
      "income": "$175M/s",
      "income_value": 175000000,
      "slug": "celestial-pegasus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/celestial-pegasus.webp",
      "id": "991a2dca-e553-4952-918d-eaef5660f8c9"
    },
    {
      "no": 261,
      "name": "Cerberus",
      "type": "Secret",
      "income": "$175M/s",
      "income_value": 175000000,
      "slug": "cerberus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cerberus.png",
      "id": "4f76bea7-82ee-4da7-a283-2ad0e413caf0"
    },
    {
      "no": 262,
      "name": "Jelly Moby",
      "type": "Secret",
      "income": "$175M/s",
      "income_value": 175000000,
      "slug": "jelly-moby",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/jelly-moby.png",
      "id": "53469f4b-d4be-4553-8261-4c979b6f0d8c"
    },
    {
      "no": 263,
      "name": "Venuspino",
      "type": "Secret",
      "income": "$175M/s",
      "income_value": 175000000,
      "slug": "venuspino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/venuspino.png",
      "id": "879a0d51-64d8-4135-ba06-92aec2b36b8f"
    },
    {
      "no": 264,
      "name": "Bumbatron",
      "type": "Secret",
      "income": "$172.5M/s",
      "income_value": 172500000,
      "slug": "bumbatron",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bumbatron.png",
      "id": "3828e7fb-7eb4-45c9-be6f-4427f4004796"
    },
    {
      "no": 265,
      "name": "Bunny and Eggy",
      "type": "Secret",
      "income": "$170M/s",
      "income_value": 170000000,
      "slug": "bunny-and-eggy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bunny-and-eggy.webp",
      "id": "87bd9451-42dd-4cac-8d1c-c2f29026a366"
    },
    {
      "no": 266,
      "name": "La Breakfast Combinasion",
      "type": "Secret",
      "income": "$165M/s",
      "income_value": 165000000,
      "slug": "la-breakfast-combinasion",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-breakfast-combinasion.png",
      "id": "1ae887c6-af2a-492b-90a1-096db1ba4385"
    },
    {
      "no": 267,
      "name": "Rosey and Teddy",
      "type": "Secret",
      "income": "$165M/s",
      "income_value": 165000000,
      "slug": "rosey-and-teddy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rosey-and-teddy.webp",
      "id": "31292b8d-b756-4e81-b0c3-a489d03669e2"
    },
    {
      "no": 268,
      "name": "Capitano Moby",
      "type": "Secret",
      "income": "$160M/s",
      "income_value": 160000000,
      "slug": "capitano-moby",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/capitano-moby.png",
      "id": "0e770775-25bc-471b-b33e-10bfbdb492a7"
    },
    {
      "no": 269,
      "name": "Skelly and Coffy",
      "type": "Secret",
      "income": "$155M/s",
      "income_value": 155000000,
      "slug": "skelly-and-coffy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/skelly-and-coffy.webp",
      "id": "51416fec-e0cd-4f23-a6e8-f703579ecd91"
    },
    {
      "no": 270,
      "name": "Antonio",
      "type": "Secret",
      "income": "$150M/s",
      "income_value": 150000000,
      "slug": "antonio",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/antonio.webp",
      "id": "3e4fd0b4-a358-47a0-bd70-2797db8194a4"
    },
    {
      "no": 271,
      "name": "Los Secret Combinasionas",
      "type": "Secret",
      "income": "$150M/s",
      "income_value": 150000000,
      "slug": "los-secret-combinasionas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-secret-combinasionas.png",
      "id": "dcafb98a-580d-4fd8-9447-269b3097cd7a"
    },
    {
      "no": 272,
      "name": "Ketupat Bros",
      "type": "Secret",
      "income": "$145M/s",
      "income_value": 145000000,
      "slug": "ketupat-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ketupat-bros.webp",
      "id": "92a479c0-fcfd-42c2-afb4-380b22b4c3d6"
    },
    {
      "no": 273,
      "name": "Machine Bros",
      "type": "Secret",
      "income": "$145M/s",
      "income_value": 145000000,
      "slug": "machine-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/machine-bros.webp",
      "id": "4da36ed2-6de1-4045-b026-c3574cf68c0e"
    },
    {
      "no": 274,
      "name": "Cooki and Milki",
      "type": "Secret",
      "income": "$140M/s",
      "income_value": 140000000,
      "slug": "cooki-and-milki",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cooki-and-milki.png",
      "id": "07b97009-0e0a-4bfd-b038-ee19fc413580"
    },
    {
      "no": 275,
      "name": "Burguro And Fryuro",
      "type": "Secret",
      "income": "$135M/s",
      "income_value": 135000000,
      "slug": "burguro-and-fryuro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/burguro-and-fryuro.png",
      "id": "172448f8-ccd8-4880-8506-7bda8e13fbf9"
    },
    {
      "no": 276,
      "name": "Scarino Crowino",
      "type": "Secret",
      "income": "$135M/s",
      "income_value": 135000000,
      "slug": "scarino-crowino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/scarino-crowino.webp",
      "id": "30acafcd-0ab3-4d30-afd8-2c26bee0757f"
    },
    {
      "no": 277,
      "name": "Fortunu and Cashuru",
      "type": "Secret",
      "income": "$130M/s",
      "income_value": 130000000,
      "slug": "fortunu-and-cashuru",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fortunu-and-cashuru.png",
      "id": "6479eef0-ea2c-45cb-8a74-1fa79ff63719"
    },
    {
      "no": 278,
      "name": "Los Amigos",
      "type": "Secret",
      "income": "$130M/s",
      "income_value": 130000000,
      "slug": "los-amigos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-amigos.webp",
      "id": "d298b940-c6b9-41c5-98a8-c837d1b75967"
    },
    {
      "no": 279,
      "name": "Pizza and Ranch",
      "type": "Secret",
      "income": "$130M/s",
      "income_value": 130000000,
      "slug": "pizza-and-ranch",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pizza-and-ranch.png",
      "id": "955e058c-d413-4f35-a36c-4dc5df994185"
    },
    {
      "no": 280,
      "name": "Ball Bros",
      "type": "Secret",
      "income": "$125M/s",
      "income_value": 125000000,
      "slug": "ball-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ball-bros.webp",
      "id": "a88b61e2-9a67-4e67-a4c1-e4ef1f75409b"
    },
    {
      "no": 281,
      "name": "Pancake and Syrup",
      "type": "Secret",
      "income": "$125M/s",
      "income_value": 125000000,
      "slug": "pancake-and-syrup",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pancake-and-syrup.webp",
      "id": "55b2f5ce-6fdd-463b-bd80-79e3e9e32095"
    },
    {
      "no": 282,
      "name": "Reinito Sleighito",
      "type": "Secret",
      "income": "$125M/s",
      "income_value": 125000000,
      "slug": "reinito-sleighito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/reinito-sleighito.webp",
      "id": "c23aafe0-4e8e-4c6b-8291-82150fbca459"
    },
    {
      "no": 283,
      "name": "Fishino Clownino",
      "type": "Secret",
      "income": "$120M/s",
      "income_value": 120000000,
      "slug": "fishino-clownino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fishino-clownino.png",
      "id": "5aaedc93-5169-4d47-a845-26e0a0bf0077"
    },
    {
      "no": 284,
      "name": "Lionello Casarello",
      "type": "Secret",
      "income": "$120M/s",
      "income_value": 120000000,
      "slug": "lionello-casarello",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lionello-casarello.png",
      "id": "f3681d93-9f01-4a57-a27c-cd03aa101016"
    },
    {
      "no": 285,
      "name": "Rudo Frigo",
      "type": "Secret",
      "income": "$120M/s",
      "income_value": 120000000,
      "slug": "rudo-frigo",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/e/e4/Rudo_Frigo.png/revision/latest?cb=20261212200331",
      "id": "677cb992-d7fe-4667-bb11-2921dc236264"
    },
    {
      "no": 286,
      "name": "Foxini Lanternini",
      "type": "Secret",
      "income": "$115M/s",
      "income_value": 115000000,
      "slug": "foxini-lanternini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/foxini-lanternini.webp",
      "id": "57e280eb-2509-45cc-83f5-8a04eaf364dd"
    },
    {
      "no": 287,
      "name": "Popcuru and Fizzuru",
      "type": "Secret",
      "income": "$115M/s",
      "income_value": 115000000,
      "slug": "popcuru-and-fizzuru",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/popcuru-and-fizzuru.png",
      "id": "4bd594c3-dd94-49c4-8a66-13ea4a30510b"
    },
    {
      "no": 288,
      "name": "Los Sekolahs",
      "type": "Secret",
      "income": "$110M/s",
      "income_value": 110000000,
      "slug": "los-sekolahs",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-sekolahs.png",
      "id": "dadf577f-fd8f-4024-ac48-bfe21098e02c"
    },
    {
      "no": 289,
      "name": "Sammyni Cakini",
      "type": "Secret",
      "income": "$110M/s",
      "income_value": 110000000,
      "slug": "sammyni-cakini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sammyni-cakini.png",
      "id": "0540656e-3339-4695-95cc-838a5b205757"
    },
    {
      "no": 290,
      "name": "Scorpi Bros",
      "type": "Secret",
      "income": "$110M/s",
      "income_value": 110000000,
      "slug": "scorpi-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/scorpi-bros.webp",
      "id": "d19d6aab-1b69-4036-9571-df4dd6fa9af3"
    },
    {
      "no": 291,
      "name": "Spooketti Tualetti",
      "type": "Secret",
      "income": "$107.5M/s",
      "income_value": 107500000,
      "slug": "spooketti-tualetti",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spooketti-tualetti.webp",
      "id": "3bc0469c-4cf9-4694-acd6-b25a4739c650"
    },
    {
      "no": 292,
      "name": "Bearito Cabinito",
      "type": "Secret",
      "income": "$105M/s",
      "income_value": 105000000,
      "slug": "bearito-cabinito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bearito-cabinito.png",
      "id": "2bff95f2-0895-4fae-bf91-be64088b6b57"
    },
    {
      "no": 293,
      "name": "Papafrito",
      "type": "Secret",
      "income": "$105M/s",
      "income_value": 105000000,
      "slug": "papafrito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/papafrito.webp",
      "id": "6147949f-ae2f-43c4-b775-f91153c007de"
    },
    {
      "no": 294,
      "name": "Cash or Card",
      "type": "Secret",
      "income": "$100M/s",
      "income_value": 100000000,
      "slug": "cash-or-card",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cash-or-card.webp",
      "id": "1a0a755b-0731-4f0c-a7be-ea452e829072"
    },
    {
      "no": 295,
      "name": "Fragrama and Chocrama",
      "type": "Secret",
      "income": "$100M/s",
      "income_value": 100000000,
      "slug": "fragrama-and-chocrama",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fragrama-and-chocrama.png",
      "id": "1722236d-e5c0-4270-87db-a277b0a090c1"
    },
    {
      "no": 296,
      "name": "La Casa Boo",
      "type": "Secret",
      "income": "$100M/s",
      "income_value": 100000000,
      "slug": "la-casa-boo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-casa-boo.png",
      "id": "5f54c2c3-e1d6-4dd0-a0d2-c06888e7bee5"
    },
    {
      "no": 297,
      "name": "Sammyni Spookyni",
      "type": "Secret",
      "income": "$97.5M/s",
      "income_value": 97500000,
      "slug": "sammyni-spookyni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sammyni-spookyni.webp",
      "id": "5b61df13-4acc-4bac-9f67-4a0790423c17"
    },
    {
      "no": 298,
      "name": "La Fuse Machine",
      "type": "Secret",
      "income": "$95M/s",
      "income_value": 95000000,
      "slug": "la-fuse-machine",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-fuse-machine.png",
      "id": "070eda74-58a2-42cf-abdf-102e10fa2fab"
    },
    {
      "no": 299,
      "name": "La Secret Combinasion",
      "type": "Secret",
      "income": "$95M/s",
      "income_value": 95000000,
      "slug": "la-secret-combinasion",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-secret-combinasion.png",
      "id": "cf3eae0e-a4aa-428a-8fbc-5495140121e8"
    },
    {
      "no": 300,
      "name": "Los Admins",
      "type": "Secret",
      "income": "$95M/s",
      "income_value": 95000000,
      "slug": "los-admins",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-admins.png",
      "id": "f3237534-d87a-439b-bcaa-c3efd230168c"
    },
    {
      "no": 301,
      "name": "Tic Bros",
      "type": "Secret",
      "income": "$94M/s",
      "income_value": 94000000,
      "slug": "tic-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tic-bros.webp",
      "id": "3f982a9a-f3b3-4c1e-bf83-206f1ec142ec"
    },
    {
      "no": 302,
      "name": "Flying Dutchman",
      "type": "Secret",
      "income": "$92.5M/s",
      "income_value": 92500000,
      "slug": "flying-dutchman",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/flying-dutchman.webp",
      "id": "870d57f4-e76f-4b1f-8dcd-eed5a56829c3"
    },
    {
      "no": 303,
      "name": "Duggy Bros",
      "type": "Secret",
      "income": "$90M/s",
      "income_value": 90000000,
      "slug": "duggy-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/duggy-bros.webp",
      "id": "c2661c17-260d-4c6a-ba97-b8f066c8e4e6"
    },
    {
      "no": 304,
      "name": "La Food Combinasion",
      "type": "Secret",
      "income": "$90M/s",
      "income_value": 90000000,
      "slug": "la-food-combinasion",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-food-combinasion.png",
      "id": "38e13890-9ade-4e82-bb92-b7e574006d27"
    },
    {
      "no": 305,
      "name": "Sammyni Truckini",
      "type": "Secret",
      "income": "$87.5M/s",
      "income_value": 87500000,
      "slug": "sammyni-truckini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sammyni-truckini.png",
      "id": "6be3ab0b-c315-489c-bc43-ea5a9f40532a"
    },
    {
      "no": 306,
      "name": "Yetimatic",
      "type": "Secret",
      "income": "$87.5M/s",
      "income_value": 87500000,
      "slug": "yetimatic",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/yetimatic.png",
      "id": "dfcb6f9b-9802-4cc7-887f-41ba8c5e09b2"
    },
    {
      "no": 307,
      "name": "Gold and Diamond",
      "type": "Secret",
      "income": "$85M/s",
      "income_value": 85000000,
      "slug": "gold-and-diamond",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gold-and-diamond.png",
      "id": "b0de8b77-ceda-40f6-bc4f-cc0ed5199b8d"
    },
    {
      "no": 308,
      "name": "S'more Serat",
      "type": "Secret",
      "income": "$85M/s",
      "income_value": 85000000,
      "slug": "s-more-serat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/s-more-serat.png",
      "id": "03f32d46-2691-4db1-87b1-8cefeaa680b0"
    },
    {
      "no": 309,
      "name": "Scorpi Inferni",
      "type": "Secret",
      "income": "$85M/s",
      "income_value": 85000000,
      "slug": "scorpi-inferni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/scorpi-inferni.webp",
      "id": "7156bc05-ffd6-4a44-a72d-b7e6bb17a142"
    },
    {
      "no": 310,
      "name": "Lavamanta",
      "type": "Secret",
      "income": "$82.5M/s",
      "income_value": 82500000,
      "slug": "lavamanta",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lavamanta.png",
      "id": "89171b12-fd38-444d-8dbc-89eaed69a84b"
    },
    {
      "no": 311,
      "name": "Nacho Bros",
      "type": "Secret",
      "income": "$82.5M/s",
      "income_value": 82500000,
      "slug": "nacho-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/nacho-bros.webp",
      "id": "a9c074a2-2966-40cd-a755-9798e8f9d04c"
    },
    {
      "no": 312,
      "name": "Tirilikalika Tirilikalako",
      "type": "Secret",
      "income": "$82.5M/s",
      "income_value": 82500000,
      "slug": "tirilikalika-tirilikalako",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tirilikalika-tirilikalako.png",
      "id": "2ac515a6-0da8-45b2-9c16-b69285cc9b9d"
    },
    {
      "no": 313,
      "name": "Boppin Bunny",
      "type": "Secret",
      "income": "$80M/s",
      "income_value": 80000000,
      "slug": "boppin-bunny",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/boppin-bunny.webp",
      "id": "095b3da6-8142-4724-b076-e47742dc0019"
    },
    {
      "no": 314,
      "name": "Spooky and Pumpky",
      "type": "Secret",
      "income": "$80M/s",
      "income_value": 80000000,
      "slug": "spooky-and-pumpky",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spooky-and-pumpky.png",
      "id": "1d657ec1-2cb7-4dfc-a280-c2d95337fdf5"
    },
    {
      "no": 315,
      "name": "Bird Bros",
      "type": "Secret",
      "income": "$77.5M/s",
      "income_value": 77500000,
      "slug": "bird-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bird-bros.webp",
      "id": "2294840a-d4e6-42bd-b5fd-8e4bfadf884b"
    },
    {
      "no": 316,
      "name": "Cangurato Gelato",
      "type": "Secret",
      "income": "$77.5M/s",
      "income_value": 77500000,
      "slug": "cangurato-gelato",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cangurato-gelato.png",
      "id": "bf1dedf7-e6fe-485c-b194-f0fed4d107cf"
    },
    {
      "no": 317,
      "name": "Cobra Gelato",
      "type": "Secret",
      "income": "$77.5M/s",
      "income_value": 77500000,
      "slug": "cobra-gelato",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cobra-gelato.webp",
      "id": "b14e6dfc-55e4-48e5-904e-5cfc0a5f15d1"
    },
    {
      "no": 318,
      "name": "X-Mas Spirit",
      "type": "Secret",
      "income": "$76M/s",
      "income_value": 76000000,
      "slug": "x-mas-spirit",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/x-mas-spirit.webp",
      "id": "a9cf601f-8f99-43c6-abb0-620daa160986"
    },
    {
      "no": 319,
      "name": "Ginger Gerat",
      "type": "Secret",
      "income": "$75M/s",
      "income_value": 75000000,
      "slug": "ginger-gerat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ginger-gerat.webp",
      "id": "1c919cd9-3679-49b1-a4bb-5dede8633584"
    },
    {
      "no": 320,
      "name": "La Craft Machine",
      "type": "Secret",
      "income": "$75M/s",
      "income_value": 75000000,
      "slug": "la-craft-machine",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-craft-machine.png",
      "id": "51781f3b-dbcb-4b81-978c-4188c97ac2b9"
    },
    {
      "no": 321,
      "name": "La Ginger Sekolah",
      "type": "Secret",
      "income": "$75M/s",
      "income_value": 75000000,
      "slug": "la-ginger-sekolah",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-ginger-sekolah.png",
      "id": "879e9b82-1996-4aed-8d68-d85e0a616469"
    },
    {
      "no": 322,
      "name": "Los Chillis",
      "type": "Secret",
      "income": "$75M/s",
      "income_value": 75000000,
      "slug": "los-chillis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-chillis.webp",
      "id": "2ba996d1-6565-41df-a1a9-8560d25c3e84"
    },
    {
      "no": 323,
      "name": "Los Hackers",
      "type": "Secret",
      "income": "$75M/s",
      "income_value": 75000000,
      "slug": "los-hackers",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-hackers.webp",
      "id": "faef8c31-b2fc-4ff5-890a-2a4e57698655"
    },
    {
      "no": 324,
      "name": "Candini Fluffini",
      "type": "Secret",
      "income": "$72.5M/s",
      "income_value": 72500000,
      "slug": "candini-fluffini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/candini-fluffini.png",
      "id": "dfbc23c3-b42e-4b81-aa45-e7b565085f84"
    },
    {
      "no": 325,
      "name": "Capitano Americano",
      "type": "Secret",
      "income": "$72.5M/s",
      "income_value": 72500000,
      "slug": "capitano-americano",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/capitano-americano.png",
      "id": "7d54b033-e239-4070-b2e4-243c895a00eb"
    },
    {
      "no": 326,
      "name": "Rubiko and Kubiko",
      "type": "Secret",
      "income": "$72.5M/s",
      "income_value": 72500000,
      "slug": "rubiko-and-kubiko",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rubiko-and-kubiko.png",
      "id": "1cc7ccd2-2909-4235-8a53-f072d113cc48"
    },
    {
      "no": 327,
      "name": "Examen Bros",
      "type": "Secret",
      "income": "$70M/s",
      "income_value": 70000000,
      "slug": "examen-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/examen-bros.png",
      "id": "71e3cc94-f2eb-43ec-a9ce-42070fa0d337"
    },
    {
      "no": 328,
      "name": "Los Spaghettis",
      "type": "Secret",
      "income": "$70M/s",
      "income_value": 70000000,
      "slug": "los-spaghettis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-spaghettis.webp",
      "id": "ef352835-df28-4de7-9412-3cbc671db7d7"
    },
    {
      "no": 329,
      "name": "Rubrikiko",
      "type": "Secret",
      "income": "$70M/s",
      "income_value": 70000000,
      "slug": "rubrikiko",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rubrikiko.webp",
      "id": "694d58b0-7061-46e8-9017-04517ea4a636"
    },
    {
      "no": 330,
      "name": "Sammyni Fattini",
      "type": "Secret",
      "income": "$70M/s",
      "income_value": 70000000,
      "slug": "sammyni-fattini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sammyni-fattini.webp",
      "id": "fcfe2c03-09f5-4e9a-b5a7-5087dc2b650b"
    },
    {
      "no": 331,
      "name": "Gorillo Subwoofero",
      "type": "Secret",
      "income": "$68M/s",
      "income_value": 68000000,
      "slug": "gorillo-subwoofero",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gorillo-subwoofero.png",
      "id": "d919382a-9ed1-4c32-b4aa-e39114c048bd"
    },
    {
      "no": 332,
      "name": "Festive 67",
      "type": "Secret",
      "income": "$67M/s",
      "income_value": 67000000,
      "slug": "festive-67",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/festive-67.png",
      "id": "6ec982a3-22b7-47bd-bcca-f025073027d1"
    },
    {
      "no": 333,
      "name": "Panda Popanda",
      "type": "Secret",
      "income": "$67M/s",
      "income_value": 67000000,
      "slug": "panda-popanda",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/panda-popanda.png",
      "id": "9c1324ab-cbd6-4133-8e79-da6cdd3c9e28"
    },
    {
      "no": 334,
      "name": "Guest 666",
      "type": "Secret",
      "income": "$66.6M/s",
      "income_value": 66600000,
      "slug": "guest-666",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/guest-666.png",
      "id": "b8cedea4-ff50-4be0-9b31-07601c8eeef1"
    },
    {
      "no": 335,
      "name": "Quackini Snackini",
      "type": "Secret",
      "income": "$65M/s",
      "income_value": 65000000,
      "slug": "quackini-snackini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/quackini-snackini.webp",
      "id": "e2c85f1a-a189-411b-9a97-eb8bf68cc237"
    },
    {
      "no": 336,
      "name": "Queen Bee",
      "type": "Secret",
      "income": "$65M/s",
      "income_value": 65000000,
      "slug": "queen-bee",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/queen-bee.png",
      "id": "7503e686-058a-4293-a4dc-7057a4214639"
    },
    {
      "no": 337,
      "name": "Ventoliero Pavonero",
      "type": "Secret",
      "income": "$65M/s",
      "income_value": 65000000,
      "slug": "ventoliero-pavonero",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ventoliero-pavonero.png",
      "id": "f1fdbd3b-a45d-45e8-aadf-d9a9abbf53c7"
    },
    {
      "no": 338,
      "name": "Tang Bros",
      "type": "Secret",
      "income": "$64M/s",
      "income_value": 64000000,
      "slug": "tang-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tang-bros.webp",
      "id": "8bcb585d-22cb-4170-96c9-1ae2d6196535"
    },
    {
      "no": 339,
      "name": "Grabatron",
      "type": "Secret",
      "income": "$62.5M/s",
      "income_value": 62500000,
      "slug": "grabatron",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/grabatron.png",
      "id": "687f9dac-8d0c-45ff-b0e4-316689c83ed6"
    },
    {
      "no": 340,
      "name": "Pop Pop Petalini",
      "type": "Secret",
      "income": "$62.5M/s",
      "income_value": 62500000,
      "slug": "pop-pop-petalini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pop-pop-petalini.png",
      "id": "037adf48-e26f-40ac-91f2-26d6468c8599"
    },
    {
      "no": 341,
      "name": "Spooky Spooky Sahur",
      "type": "Secret",
      "income": "$62.5M/s",
      "income_value": 62500000,
      "slug": "spooky-spooky-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spooky-spooky-sahur.webp",
      "id": "efe522a0-c75e-4f2c-bab9-e5c7735ecd1b"
    },
    {
      "no": 342,
      "name": "Spinny Bros",
      "type": "Secret",
      "income": "$61.5M/s",
      "income_value": 61500000,
      "slug": "spinny-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spinny-bros.webp",
      "id": "e324a154-85af-42a6-9bc4-1666878ec813"
    },
    {
      "no": 343,
      "name": "Cloverat Clapat",
      "type": "Secret",
      "income": "$60M/s",
      "income_value": 60000000,
      "slug": "cloverat-clapat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cloverat-clapat.webp",
      "id": "e0bbe2ce-0158-4ead-976b-30faad8de7ef"
    },
    {
      "no": 344,
      "name": "La Summer Grande",
      "type": "Secret",
      "income": "$60M/s",
      "income_value": 60000000,
      "slug": "la-summer-grande",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-summer-grande.webp",
      "id": "4054902c-a67b-485b-a483-bd9ba2aa2440"
    },
    {
      "no": 345,
      "name": "Los Tictacs",
      "type": "Secret",
      "income": "$60M/s",
      "income_value": 60000000,
      "slug": "los-tictacs",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-tictacs.png",
      "id": "7e87c623-7fd8-4586-b0fc-53eeb9edba48"
    },
    {
      "no": 346,
      "name": "Spaghetti Tualetti",
      "type": "Secret",
      "income": "$60M/s",
      "income_value": 60000000,
      "slug": "spaghetti-tualetti",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spaghetti-tualetti.webp",
      "id": "fafe05d9-a60f-4ace-9993-d523c241d760"
    },
    {
      "no": 347,
      "name": "Caylusaurus",
      "type": "Secret",
      "income": "$55M/s",
      "income_value": 55000000,
      "slug": "caylusaurus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/caylusaurus.webp",
      "id": "4ac1dfcc-50f8-4d2a-bb64-7d0a7c75ea07"
    },
    {
      "no": 348,
      "name": "Hopilikalika Hopilikalako",
      "type": "Secret",
      "income": "$55M/s",
      "income_value": 55000000,
      "slug": "hopilikalika-hopilikalako",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/hopilikalika-hopilikalako.webp",
      "id": "a981744b-2187-4daf-a846-4b2de67e21cc"
    },
    {
      "no": 349,
      "name": "La Easter Grande",
      "type": "Secret",
      "income": "$55M/s",
      "income_value": 55000000,
      "slug": "la-easter-grande",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-easter-grande.webp",
      "id": "87dd4ccb-4521-4976-bbb8-0b99eea1fad5"
    },
    {
      "no": 350,
      "name": "Steakini Fattini",
      "type": "Secret",
      "income": "$55M/s",
      "income_value": 55000000,
      "slug": "steakini-fattini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/steakini-fattini.png",
      "id": "8f39079d-22cd-4917-94b7-e75114a164b2"
    },
    {
      "no": 351,
      "name": "Pretzo Robo",
      "type": "Secret",
      "income": "$52.5M/s",
      "income_value": 52500000,
      "slug": "pretzo-robo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pretzo-robo.webp",
      "id": "12702a65-0e6c-4d7e-b06e-a75e76f61ecb"
    },
    {
      "no": 352,
      "name": "Garama and Madundung",
      "type": "Secret",
      "income": "$50M/s",
      "income_value": 50000000,
      "slug": "garama-and-madundung",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/garama-and-madundung.png",
      "id": "43c0c0e7-2e2a-46f5-a03e-c1cb1a9f7802"
    },
    {
      "no": 353,
      "name": "La Anniversary Grande",
      "type": "Secret",
      "income": "$50M/s",
      "income_value": 50000000,
      "slug": "la-anniversary-grande",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-anniversary-grande.webp",
      "id": "f891f33a-8ea9-40a7-8c71-03277cfa31f5"
    },
    {
      "no": 354,
      "name": "Nacho Spyder",
      "type": "Secret",
      "income": "$50M/s",
      "income_value": 50000000,
      "slug": "nacho-spyder",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/nacho-spyder.webp",
      "id": "29a972af-5019-4fcc-a5dd-410b9c2cdd9a"
    },
    {
      "no": 355,
      "name": "Rosetti Tualetti",
      "type": "Secret",
      "income": "$50M/s",
      "income_value": 50000000,
      "slug": "rosetti-tualetti",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rosetti-tualetti.webp",
      "id": "6d4fa96e-4050-4532-9c6e-a7ffeb27ba17"
    },
    {
      "no": 356,
      "name": "Chicli Chicla",
      "type": "Secret",
      "income": "$47.5M/s",
      "income_value": 47500000,
      "slug": "chicli-chicla",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicli-chicla.png",
      "id": "6253647a-f644-4620-b55b-0d6749bdb159"
    },
    {
      "no": 357,
      "name": "Nachorilla",
      "type": "Secret",
      "income": "$47.5M/s",
      "income_value": 47500000,
      "slug": "nachorilla",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/nachorilla.png",
      "id": "212524ef-95db-4abe-ac6a-61e0652b9566"
    },
    {
      "no": 358,
      "name": "Scorpino Coasterino",
      "type": "Secret",
      "income": "$47.5M/s",
      "income_value": 47500000,
      "slug": "scorpino-coasterino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/scorpino-coasterino.png",
      "id": "445ea8b3-1384-4988-8539-d00cb7899ced"
    },
    {
      "no": 359,
      "name": "Globatron",
      "type": "Secret",
      "income": "$47M/s",
      "income_value": 47000000,
      "slug": "globatron",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/a/ad/Globatron.png/revision/latest?cb=20261212210402",
      "id": "57ef4ae1-586f-499e-bd0f-eaef4953a344"
    },
    {
      "no": 360,
      "name": "Money Money Bros",
      "type": "Secret",
      "income": "$47M/s",
      "income_value": 47000000,
      "slug": "money-money-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/money-money-bros.webp",
      "id": "fdd8f5e8-db6c-41d7-bdd7-1ef3593ccbbc"
    },
    {
      "no": 361,
      "name": "Orbi Mochi",
      "type": "Secret",
      "income": "$46M/s",
      "income_value": 46000000,
      "slug": "orbi-mochi",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/orbi-mochi.webp",
      "id": "0b055c84-e09c-473c-aebe-c2aa2ef4a295"
    },
    {
      "no": 362,
      "name": "Gold Gold Gold",
      "type": "Secret",
      "income": "$45M/s",
      "income_value": 45000000,
      "slug": "gold-gold-gold",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gold-gold-gold.webp",
      "id": "23c4e583-c5b1-4146-8be8-d27e350f4ed2"
    },
    {
      "no": 363,
      "name": "Jolly Jolly Sahur",
      "type": "Secret",
      "income": "$45M/s",
      "income_value": 45000000,
      "slug": "jolly-jolly-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/jolly-jolly-sahur.png",
      "id": "f71226ce-bd7d-4ad8-8d87-a0e15d302062"
    },
    {
      "no": 364,
      "name": "Lavadorito Spinito",
      "type": "Secret",
      "income": "$45M/s",
      "income_value": 45000000,
      "slug": "lavadorito-spinito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lavadorito-spinito.webp",
      "id": "31e50610-c2eb-4d6b-b617-52cd3abe13dc"
    },
    {
      "no": 365,
      "name": "Gym Bros",
      "type": "Secret",
      "income": "$42.5M/s",
      "income_value": 42500000,
      "slug": "gym-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gym-bros.webp",
      "id": "33c42dd3-8cd1-4d2d-8a27-9bfed5a550f8"
    },
    {
      "no": 366,
      "name": "Ketchuru and Musturu",
      "type": "Secret",
      "income": "$42.5M/s",
      "income_value": 42500000,
      "slug": "ketchuru-and-musturu",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ketchuru-and-musturu.png",
      "id": "cce7226c-7aac-4209-bb6f-30dffb74ffb8"
    },
    {
      "no": 367,
      "name": "Los Tangcitos",
      "type": "Secret",
      "income": "$42.5M/s",
      "income_value": 42500000,
      "slug": "los-tangcitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-tangcitos.png",
      "id": "186771ea-d001-4900-a2b2-f4dcd1ed45ea"
    },
    {
      "no": 368,
      "name": "Rico Dinero",
      "type": "Secret",
      "income": "$42.5M/s",
      "income_value": 42500000,
      "slug": "rico-dinero",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rico-dinero.webp",
      "id": "f340e585-160a-4683-b7fc-e1f3a93d36f4"
    },
    {
      "no": 369,
      "name": "Jacko Jakat",
      "type": "Secret",
      "income": "$41M/s",
      "income_value": 41000000,
      "slug": "jacko-jakat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/jacko-jakat.webp",
      "id": "fd089397-f932-4fa2-9e09-65c964771014"
    },
    {
      "no": 370,
      "name": "Tosto Dino",
      "type": "Secret",
      "income": "$41M/s",
      "income_value": 41000000,
      "slug": "tosto-dino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tosto-dino.webp",
      "id": "1c969c7a-a3fc-4254-aaa1-9a2d180620a5"
    },
    {
      "no": 371,
      "name": "La Lucky Grande",
      "type": "Secret",
      "income": "$40M/s",
      "income_value": 40000000,
      "slug": "la-lucky-grande",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-lucky-grande.webp",
      "id": "100a172d-e5fb-4a56-ab3f-96527a7498e7"
    },
    {
      "no": 372,
      "name": "La Romantic Grande",
      "type": "Secret",
      "income": "$40M/s",
      "income_value": 40000000,
      "slug": "la-romantic-grande",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-romantic-grande.webp",
      "id": "023b3861-dcb6-4107-8f97-5f0e73f73021"
    },
    {
      "no": 373,
      "name": "Orcaledon",
      "type": "Secret",
      "income": "$40M/s",
      "income_value": 40000000,
      "slug": "orcaledon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/orcaledon.png",
      "id": "26ee08ac-f59f-45a7-925c-2b88af00714a"
    },
    {
      "no": 374,
      "name": "Swaggy Bros",
      "type": "Secret",
      "income": "$40M/s",
      "income_value": 40000000,
      "slug": "swaggy-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/swaggy-bros.webp",
      "id": "1d7e52b1-0728-4cb8-84d6-c090d761243b"
    },
    {
      "no": 375,
      "name": "Boo Boo Rocket",
      "type": "Secret",
      "income": "$37.5M/s",
      "income_value": 37500000,
      "slug": "boo-boo-rocket",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/boo-boo-rocket.webp",
      "id": "fb54252b-f614-4c40-995d-42c323f2b728"
    },
    {
      "no": 376,
      "name": "Tictac Sahur",
      "type": "Secret",
      "income": "$37.5M/s",
      "income_value": 37500000,
      "slug": "tictac-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tictac-sahur.png",
      "id": "76593357-d112-49da-935d-f8f373f00775"
    },
    {
      "no": 377,
      "name": "Dug dug dug",
      "type": "Secret",
      "income": "$35M/s",
      "income_value": 35000000,
      "slug": "dug-dug-dug",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dug-dug-dug.webp",
      "id": "1bc27ef2-fb42-4efb-bec2-3a49d7c13fb4"
    },
    {
      "no": 378,
      "name": "Ketupat Kepat",
      "type": "Secret",
      "income": "$35M/s",
      "income_value": 35000000,
      "slug": "ketupat-kepat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ketupat-kepat.png",
      "id": "885abea1-377e-4f59-b7f8-6598305afc8f"
    },
    {
      "no": 379,
      "name": "La Taco Combinasion",
      "type": "Secret",
      "income": "$35M/s",
      "income_value": 35000000,
      "slug": "la-taco-combinasion",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-taco-combinasion.png",
      "id": "5a58585c-8334-45f7-9e99-6a564009486c"
    },
    {
      "no": 380,
      "name": "Coco and Mango",
      "type": "Secret",
      "income": "$33.5M/s",
      "income_value": 33500000,
      "slug": "coco-and-mango",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/coco-and-mango.webp",
      "id": "04a23a02-d673-4079-bef8-d31c3e93262c"
    },
    {
      "no": 381,
      "name": "Tang Tang Keletang",
      "type": "Secret",
      "income": "$33.5M/s",
      "income_value": 33500000,
      "slug": "tang-tang-keletang",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tang-tang-keletang.png",
      "id": "ac2631bc-a834-49f5-9935-a9de5b1b32f5"
    },
    {
      "no": 382,
      "name": "Abyssaloco",
      "type": "Secret",
      "income": "$33.33M/s",
      "income_value": 33330000,
      "slug": "abyssaloco",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/abyssaloco.png",
      "id": "a0ca4267-4f42-4fbf-8cfa-747c7b601074"
    },
    {
      "no": 383,
      "name": "Esok Goala",
      "type": "Secret",
      "income": "$32.5M/s",
      "income_value": 32500000,
      "slug": "esok-goala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/esok-goala.png",
      "id": "da18bc03-490e-44d8-95ba-78b5e088f44a"
    },
    {
      "no": 384,
      "name": "Fragola La La La",
      "type": "Secret",
      "income": "$32.5M/s",
      "income_value": 32500000,
      "slug": "fragola-la-la-la",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fragola-la-la-la.webp",
      "id": "78b9a76f-9ffa-4b4f-aa21-7d1544924b19"
    },
    {
      "no": 385,
      "name": "Lovin Rose",
      "type": "Secret",
      "income": "$32.5M/s",
      "income_value": 32500000,
      "slug": "lovin-rose",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/lovin-rose.webp",
      "id": "47843a51-53fe-4cea-991a-a2b3ed6381b5"
    },
    {
      "no": 386,
      "name": "Noo my Examen",
      "type": "Secret",
      "income": "$32.5M/s",
      "income_value": 32500000,
      "slug": "noo-my-examen",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noo-my-examen.png",
      "id": "e90978a9-1dda-4fcd-8bff-992e9199d129"
    },
    {
      "no": 387,
      "name": "Noo my Resume",
      "type": "Secret",
      "income": "$32.5M/s",
      "income_value": 32500000,
      "slug": "noo-my-resume",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noo-my-resume.png",
      "id": "b00e0de3-5a4d-4a34-8833-dd0b6abd8753"
    },
    {
      "no": 388,
      "name": "Bufalino Boomberino",
      "type": "Secret",
      "income": "$32M/s",
      "income_value": 32000000,
      "slug": "bufalino-boomberino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bufalino-boomberino.png",
      "id": "1a2f1b4b-de0c-4b27-b6cc-a3d54f564dc2"
    },
    {
      "no": 389,
      "name": "Honey Honey Bear",
      "type": "Secret",
      "income": "$32M/s",
      "income_value": 32000000,
      "slug": "honey-honey-bear",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/honey-honey-bear.png",
      "id": "8da23247-5e58-47eb-bea9-9d1dabf25409"
    },
    {
      "no": 390,
      "name": "Los Tacoritas",
      "type": "Secret",
      "income": "$32M/s",
      "income_value": 32000000,
      "slug": "los-tacoritas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-tacoritas.webp",
      "id": "a904a6f4-3e69-42e7-9a07-fe597dd6c08e"
    },
    {
      "no": 391,
      "name": "Eviledon",
      "type": "Secret",
      "income": "$31.5M/s",
      "income_value": 31500000,
      "slug": "eviledon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/eviledon.png",
      "id": "5d83511f-62a8-40a6-99da-0978be029a94"
    },
    {
      "no": 392,
      "name": "Tang Tang Krampulang",
      "type": "Secret",
      "income": "$31.5M/s",
      "income_value": 31500000,
      "slug": "tang-tang-krampulang",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tang-tang-krampulang.webp",
      "id": "b37d8bec-d942-4521-86ac-81de35e20431"
    },
    {
      "no": 393,
      "name": "Los Primos",
      "type": "Secret",
      "income": "$31M/s",
      "income_value": 31000000,
      "slug": "los-primos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-primos.webp",
      "id": "14f57298-aab2-4d58-a954-c3df7e7062b1"
    },
    {
      "no": 394,
      "name": "Puffino Builderino",
      "type": "Secret",
      "income": "$31M/s",
      "income_value": 31000000,
      "slug": "puffino-builderino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/puffino-builderino.png",
      "id": "ee0b6e29-ba17-4910-ae70-491d9f9b177d"
    },
    {
      "no": 395,
      "name": "Pum Pum Pum",
      "type": "Secret",
      "income": "$31M/s",
      "income_value": 31000000,
      "slug": "pum-pum-pum",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pum-pum-pum.webp",
      "id": "0f1c182b-4e32-4201-8353-eb200acb74ef"
    },
    {
      "no": 396,
      "name": "Esok Sekolah",
      "type": "Secret",
      "income": "$30M/s",
      "income_value": 30000000,
      "slug": "esok-sekolah",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/esok-sekolah.webp",
      "id": "ec9bbaa2-4011-47b7-bbda-751113f939e6"
    },
    {
      "no": 397,
      "name": "La Jolly Grande",
      "type": "Secret",
      "income": "$30M/s",
      "income_value": 30000000,
      "slug": "la-jolly-grande",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-jolly-grande.png",
      "id": "02992e11-9599-40fb-96e6-b76d67fb384c"
    },
    {
      "no": 398,
      "name": "Los Cupids",
      "type": "Secret",
      "income": "$30M/s",
      "income_value": 30000000,
      "slug": "los-cupids",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-cupids.png",
      "id": "d348f229-b955-41f6-9ecf-40d32edcb2b7"
    },
    {
      "no": 399,
      "name": "Los Mariachis",
      "type": "Secret",
      "income": "$30M/s",
      "income_value": 30000000,
      "slug": "los-mariachis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-mariachis.webp",
      "id": "2e6347d8-113f-4376-a35e-07f4b858ff5f"
    },
    {
      "no": 400,
      "name": "Los Puggies",
      "type": "Secret",
      "income": "$30M/s",
      "income_value": 30000000,
      "slug": "los-puggies",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-puggies.png",
      "id": "ce739b2b-29e7-4dd4-9976-e6a84a8deb89"
    },
    {
      "no": 401,
      "name": "Sand Sand Sand",
      "type": "Secret",
      "income": "$30M/s",
      "income_value": 30000000,
      "slug": "sand-sand-sand",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sand-sand-sand.png",
      "id": "7ded8d32-15e7-434e-a637-3cf3e6ed079f"
    },
    {
      "no": 402,
      "name": "W or L",
      "type": "Secret",
      "income": "$30M/s",
      "income_value": 30000000,
      "slug": "w-or-l",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/w-or-l.png",
      "id": "8dc59d07-9ea5-4002-a8a1-72f78e55fb87"
    },
    {
      "no": 403,
      "name": "Globa Steppa",
      "type": "Secret",
      "income": "$27.5M/s",
      "income_value": 27500000,
      "slug": "globa-steppa",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/globa-steppa.png",
      "id": "a736e335-0813-4d73-b2d6-b06b49b599d0"
    },
    {
      "no": 404,
      "name": "Gobblino Uniciclino",
      "type": "Secret",
      "income": "$27.5M/s",
      "income_value": 27500000,
      "slug": "gobblino-uniciclino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gobblino-uniciclino.png",
      "id": "e033ce02-4b8c-4300-bd0c-d9a7797e6fef"
    },
    {
      "no": 405,
      "name": "Noodle Noodle Poodle",
      "type": "Secret",
      "income": "$27.5M/s",
      "income_value": 27500000,
      "slug": "noodle-noodle-poodle",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noodle-noodle-poodle.png",
      "id": "33718aff-a98a-429c-841d-712b49a83e62"
    },
    {
      "no": 406,
      "name": "Tralaledon",
      "type": "Secret",
      "income": "$27.5M/s",
      "income_value": 27500000,
      "slug": "tralaledon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tralaledon.png",
      "id": "4ae058fc-2d46-4e6e-80f1-952f060f0190"
    },
    {
      "no": 407,
      "name": "Oni Oni Panda",
      "type": "Secret",
      "income": "$27M/s",
      "income_value": 27000000,
      "slug": "oni-oni-panda",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/oni-oni-panda.webp",
      "id": "073b5f8b-d022-4eb2-a464-9fd3d44fb654"
    },
    {
      "no": 408,
      "name": "Ranito Pepito",
      "type": "Secret",
      "income": "$27M/s",
      "income_value": 27000000,
      "slug": "ranito-pepito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ranito-pepito.png",
      "id": "5dd86962-9c3b-4a44-90b9-0648d93c789d"
    },
    {
      "no": 409,
      "name": "Tacoturbo Tacorito",
      "type": "Secret",
      "income": "$26M/s",
      "income_value": 26000000,
      "slug": "tacoturbo-tacorito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tacoturbo-tacorito.png",
      "id": "cd0adf0a-73f6-4884-8ddb-2b0df43976a7"
    },
    {
      "no": 410,
      "name": "Tuff Toucan",
      "type": "Secret",
      "income": "$26M/s",
      "income_value": 26000000,
      "slug": "tuff-toucan",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tuff-toucan.png",
      "id": "715a2e36-e2eb-4ea4-8af5-1c1523b36389"
    },
    {
      "no": 411,
      "name": "Chillin Chili",
      "type": "Secret",
      "income": "$25M/s",
      "income_value": 25000000,
      "slug": "chillin-chili",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chillin-chili.png",
      "id": "9359d4d9-ba38-4ec7-9fdc-471b521b2db1"
    },
    {
      "no": 412,
      "name": "Chipso and Queso",
      "type": "Secret",
      "income": "$25M/s",
      "income_value": 25000000,
      "slug": "chipso-and-queso",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chipso-and-queso.png",
      "id": "eda44968-3cc4-41d3-a0bc-2ec78e866897"
    },
    {
      "no": 413,
      "name": "Money Money Reindeer",
      "type": "Secret",
      "income": "$25M/s",
      "income_value": 25000000,
      "slug": "money-money-reindeer",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/money-money-reindeer.webp",
      "id": "201b4846-852f-4b48-b3f6-3534a0712d80"
    },
    {
      "no": 414,
      "name": "Fang Fang Draculang",
      "type": "Secret",
      "income": "$24.5M/s",
      "income_value": 24500000,
      "slug": "fang-fang-draculang",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fang-fang-draculang.webp",
      "id": "0f3f6793-7953-4170-8327-175e4419a502"
    },
    {
      "no": 415,
      "name": "La Spooky Grande",
      "type": "Secret",
      "income": "$24.5M/s",
      "income_value": 24500000,
      "slug": "la-spooky-grande",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-spooky-grande.png",
      "id": "279c6e1a-55a9-4003-8524-1f2248d65542"
    },
    {
      "no": 416,
      "name": "Elf-in-the-Box",
      "type": "Secret",
      "income": "$24M/s",
      "income_value": 24000000,
      "slug": "elf-in-the-box",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/d/d5/Elfini_Giftini.png/revision/latest?cb=20261212210123",
      "id": "04ff8ce7-c5b7-4184-9b01-525bb7433680"
    },
    {
      "no": 417,
      "name": "Los Bros",
      "type": "Secret",
      "income": "$24M/s",
      "income_value": 24000000,
      "slug": "los-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-bros.webp",
      "id": "bddaac00-9194-4100-839c-ebfbf810037e"
    },
    {
      "no": 418,
      "name": "Balloon Baboon",
      "type": "Secret",
      "income": "$23.5M/s",
      "income_value": 23500000,
      "slug": "balloon-baboon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/balloon-baboon.webp",
      "id": "f76de90b-0e33-4a87-a5cb-23e236647841"
    },
    {
      "no": 419,
      "name": "La Extinct Grande",
      "type": "Secret",
      "income": "$23.5M/s",
      "income_value": 23500000,
      "slug": "la-extinct-grande",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-extinct-grande.webp",
      "id": "d88e38d3-a6c2-4363-b6ba-f29444311394"
    },
    {
      "no": 420,
      "name": "Los Fruits",
      "type": "Secret",
      "income": "$23M/s",
      "income_value": 23000000,
      "slug": "los-fruits",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-fruits.webp",
      "id": "5cb8a14f-f46a-4b46-94d7-6594510b9d8c"
    },
    {
      "no": 421,
      "name": "Bat-in-the-Box",
      "type": "Secret",
      "income": "$22.5M/s",
      "income_value": 22500000,
      "slug": "bat-in-the-box",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bat-in-the-box.webp",
      "id": "72b45029-be28-4872-8f3c-58f29cd0c66a"
    },
    {
      "no": 422,
      "name": "Celularcini Viciosini",
      "type": "Secret",
      "income": "$22.5M/s",
      "income_value": 22500000,
      "slug": "celularcini-viciosini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/celularcini-viciosini.png",
      "id": "e9f5ab01-8afe-4daf-9c4b-1eb49af3519b"
    },
    {
      "no": 423,
      "name": "Capitano Gullini",
      "type": "Secret",
      "income": "$22M/s",
      "income_value": 22000000,
      "slug": "capitano-gullini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/capitano-gullini.png",
      "id": "5638a01f-62d7-4d0b-83c4-6f391ed668cb"
    },
    {
      "no": 424,
      "name": "Churrito Bunnito",
      "type": "Secret",
      "income": "$21M/s",
      "income_value": 21000000,
      "slug": "churrito-bunnito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/churrito-bunnito.webp",
      "id": "d1e09ca1-aabd-47fd-80bb-ff5b5b4b6e12"
    },
    {
      "no": 425,
      "name": "Money Money Puggy",
      "type": "Secret",
      "income": "$21M/s",
      "income_value": 21000000,
      "slug": "money-money-puggy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/money-money-puggy.png",
      "id": "e8a51c80-437f-4b6d-a7cf-4b92e04912d9"
    },
    {
      "no": 426,
      "name": "Qamar Camelamp",
      "type": "Secret",
      "income": "$21M/s",
      "income_value": 21000000,
      "slug": "qamar-camelamp",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/qamar-camelamp.png",
      "id": "5af2df7d-d689-47d7-af66-185c08bc48e1"
    },
    {
      "no": 427,
      "name": "Cigno Fulgoro",
      "type": "Secret",
      "income": "$20M/s",
      "income_value": 20000000,
      "slug": "cigno-fulgoro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cigno-fulgoro.png",
      "id": "63938462-7c7a-4ab3-9825-25cbb3c62cc4"
    },
    {
      "no": 428,
      "name": "Frullato Framingo",
      "type": "Secret",
      "income": "$20M/s",
      "income_value": 20000000,
      "slug": "frullato-framingo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/frullato-framingo.png",
      "id": "9d253897-5246-4df2-a736-04daefaa39cf"
    },
    {
      "no": 429,
      "name": "Los Hotspotsitos",
      "type": "Secret",
      "income": "$20M/s",
      "income_value": 20000000,
      "slug": "los-hotspotsitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-hotspotsitos.png",
      "id": "e1e4d9ac-35bc-499a-8afc-4b39a5fa1ece"
    },
    {
      "no": 430,
      "name": "Los Jolly Combinasionas",
      "type": "Secret",
      "income": "$20M/s",
      "income_value": 20000000,
      "slug": "los-jolly-combinasionas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-jolly-combinasionas.webp",
      "id": "14285b4e-e81c-4bd4-b065-8e025b641e48"
    },
    {
      "no": 431,
      "name": "Los Spooky Combinasionas",
      "type": "Secret",
      "income": "$20M/s",
      "income_value": 20000000,
      "slug": "los-spooky-combinasionas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-spooky-combinasionas.png",
      "id": "8c108235-8bc8-4343-ac45-32e509492761"
    },
    {
      "no": 432,
      "name": "Mieteteira Bicicleteira",
      "type": "Secret",
      "income": "$20M/s",
      "income_value": 20000000,
      "slug": "mieteteira-bicicleteira",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mieteteira-bicicleteira.webp",
      "id": "d981dd27-1639-4b77-b05c-e907320f21d4"
    },
    {
      "no": 433,
      "name": "Chicleteira Champeona",
      "type": "Secret",
      "income": "$19M/s",
      "income_value": 19000000,
      "slug": "chicleteira-champeona",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicleteira-champeona.png",
      "id": "f1bdb08e-66b6-4d13-9d85-f1291ffdf779"
    },
    {
      "no": 434,
      "name": "Peschito Machito",
      "type": "Secret",
      "income": "$19M/s",
      "income_value": 19000000,
      "slug": "peschito-machito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/peschito-machito.png",
      "id": "626643a0-e974-4da5-9f2a-8fcd29ec8839"
    },
    {
      "no": 435,
      "name": "Los Planitos",
      "type": "Secret",
      "income": "$18.5M/s",
      "income_value": 18500000,
      "slug": "los-planitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-planitos.webp",
      "id": "9e35114e-157b-42b2-a629-a0ac14ada3e1"
    },
    {
      "no": 436,
      "name": "Snailo Clovero",
      "type": "Secret",
      "income": "$18.5M/s",
      "income_value": 18500000,
      "slug": "snailo-clovero",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/snailo-clovero.webp",
      "id": "c836d34f-132c-4050-94d8-8f1c043b3ddf"
    },
    {
      "no": 437,
      "name": "Deputy Leopard",
      "type": "Secret",
      "income": "$18M/s",
      "income_value": 18000000,
      "slug": "deputy-leopard",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/deputy-leopard.png",
      "id": "5b1dabec-2dd9-48a1-9104-9849cc92902a"
    },
    {
      "no": 438,
      "name": "Girafini Raftini",
      "type": "Secret",
      "income": "$18M/s",
      "income_value": 18000000,
      "slug": "girafini-raftini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/girafini-raftini.png",
      "id": "a26acc36-77ed-4352-945f-7eb338277886"
    },
    {
      "no": 439,
      "name": "Los Candies",
      "type": "Secret",
      "income": "$18M/s",
      "income_value": 18000000,
      "slug": "los-candies",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-candies.png",
      "id": "05870457-d87e-4cbf-9837-79efa38fcbfd"
    },
    {
      "no": 440,
      "name": "Chicleteira Cupideira",
      "type": "Secret",
      "income": "$17.5M/s",
      "income_value": 17500000,
      "slug": "chicleteira-cupideira",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicleteira-cupideira.webp",
      "id": "c6823bd5-2360-4739-b8c5-d64cbc4f6560"
    },
    {
      "no": 441,
      "name": "DJ Panda",
      "type": "Secret",
      "income": "$17.5M/s",
      "income_value": 17500000,
      "slug": "dj-panda",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dj-panda.webp",
      "id": "0c999fc3-3238-4cdd-b140-915500f43b99"
    },
    {
      "no": 442,
      "name": "Las Sis",
      "type": "Secret",
      "income": "$17.5M/s",
      "income_value": 17500000,
      "slug": "las-sis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/las-sis.png",
      "id": "67d94040-b7ae-42d9-8761-51e8a910a6d0"
    },
    {
      "no": 443,
      "name": "Camera Ramena",
      "type": "Secret",
      "income": "$17M/s",
      "income_value": 17000000,
      "slug": "camera-ramena",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/camera-ramena.webp",
      "id": "ba6452ff-82ab-4bda-a3ad-9740457c9d2b"
    },
    {
      "no": 444,
      "name": "Spinny Hammy",
      "type": "Secret",
      "income": "$17M/s",
      "income_value": 17000000,
      "slug": "spinny-hammy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spinny-hammy.webp",
      "id": "1ab32018-437f-4cd9-b9f4-a82fba7b081c"
    },
    {
      "no": 445,
      "name": "Los Sweethearts",
      "type": "Secret",
      "income": "$16.5M/s",
      "income_value": 16500000,
      "slug": "los-sweethearts",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-sweethearts.webp",
      "id": "94ddfd35-a23e-4110-92b8-bb31fbd30171"
    },
    {
      "no": 446,
      "name": "Motorino Bumbino",
      "type": "Secret",
      "income": "$16.5M/s",
      "income_value": 16500000,
      "slug": "motorino-bumbino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/motorino-bumbino.png",
      "id": "088b4c13-da54-4f9a-83f4-2be764c403dd"
    },
    {
      "no": 447,
      "name": "Tacorita Bicicleta",
      "type": "Secret",
      "income": "$16.5M/s",
      "income_value": 16500000,
      "slug": "tacorita-bicicleta",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tacorita-bicicleta.webp",
      "id": "a13db6b5-8d33-4cc8-9ea8-36dc47e1531b"
    },
    {
      "no": 448,
      "name": "Baskito",
      "type": "Secret",
      "income": "$16M/s",
      "income_value": 16000000,
      "slug": "baskito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/baskito.webp",
      "id": "3c9b41c5-68d8-4eec-998c-eb645dada41a"
    },
    {
      "no": 449,
      "name": "Chicleteira Surfeiteira",
      "type": "Secret",
      "income": "$16M/s",
      "income_value": 16000000,
      "slug": "chicleteira-surfeiteira",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicleteira-surfeiteira.png",
      "id": "55a9b393-7b06-4bd9-a94e-8ce860d76c4c"
    },
    {
      "no": 450,
      "name": "Coco and Mallo",
      "type": "Secret",
      "income": "$15.5M/s",
      "income_value": 15500000,
      "slug": "coco-and-mallo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/coco-and-mallo.webp",
      "id": "c6f20213-65ce-435d-9a30-87827f562453"
    },
    {
      "no": 451,
      "name": "Bananito",
      "type": "Secret",
      "income": "$15M/s",
      "income_value": 15000000,
      "slug": "bananito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bananito.webp",
      "id": "c0cf0561-281d-4cc1-91a7-39d723acba01"
    },
    {
      "no": 452,
      "name": "Chicleteira Noelteira",
      "type": "Secret",
      "income": "$15M/s",
      "income_value": 15000000,
      "slug": "chicleteira-noelteira",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicleteira-noelteira.png",
      "id": "caddc466-b8b8-4fc5-8971-f25fb7ea0089"
    },
    {
      "no": 453,
      "name": "Los Combinasionas",
      "type": "Secret",
      "income": "$15M/s",
      "income_value": 15000000,
      "slug": "los-combinasionas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-combinasionas.webp",
      "id": "40e6cb44-958f-4744-a90d-e25e430f0b9d"
    },
    {
      "no": 454,
      "name": "Nuclearo Dinossauro",
      "type": "Secret",
      "income": "$15M/s",
      "income_value": 15000000,
      "slug": "nuclearo-dinossauro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/nuclearo-dinossauro.webp",
      "id": "9d8759a9-7862-48a2-93f4-1dafb00b0e18"
    },
    {
      "no": 455,
      "name": "Gattino Hydrantino",
      "type": "Secret",
      "income": "$14.5M/s",
      "income_value": 14500000,
      "slug": "gattino-hydrantino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gattino-hydrantino.png",
      "id": "b139ca91-e005-41ed-9ec5-1d369adedc4a"
    },
    {
      "no": 456,
      "name": "Money Money Cat",
      "type": "Secret",
      "income": "$14.5M/s",
      "income_value": 14500000,
      "slug": "money-money-cat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/money-money-cat.webp",
      "id": "d4ccf7f8-ec88-47ea-81ea-9af597e12d5f"
    },
    {
      "no": 457,
      "name": "Chimnino",
      "type": "Secret",
      "income": "$14M/s",
      "income_value": 14000000,
      "slug": "chimnino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chimnino.png",
      "id": "59cbe6f0-f51d-45bc-89c7-6f0f2579f18b"
    },
    {
      "no": 458,
      "name": "Bacuru and Egguru",
      "type": "Secret",
      "income": "$13.5M/s",
      "income_value": 13500000,
      "slug": "bacuru-and-egguru",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bacuru-and-egguru.webp",
      "id": "8b94c8f1-b603-4c83-930e-74d2840a490d"
    },
    {
      "no": 459,
      "name": "Los 67",
      "type": "Secret",
      "income": "$13.5M/s",
      "income_value": 13500000,
      "slug": "los-67",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-67.png",
      "id": "001265c8-37c5-41cf-b0ef-3abe6eced6ba"
    },
    {
      "no": 460,
      "name": "Noo my Gold",
      "type": "Secret",
      "income": "$13.5M/s",
      "income_value": 13500000,
      "slug": "noo-my-gold",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noo-my-gold.webp",
      "id": "cdae0808-b27c-4844-aa4a-10d1cbc34fd8"
    },
    {
      "no": 461,
      "name": "Noo my Heart",
      "type": "Secret",
      "income": "$13M/s",
      "income_value": 13000000,
      "slug": "noo-my-heart",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noo-my-heart.webp",
      "id": "3efaadc2-42bb-4fd6-b4a3-f079f23d53fc"
    },
    {
      "no": 462,
      "name": "Spooky Kart",
      "type": "Secret",
      "income": "$13M/s",
      "income_value": 13000000,
      "slug": "spooky-kart",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spooky-kart.webp",
      "id": "4b964703-3e9f-430d-9292-332e75ddbb57"
    },
    {
      "no": 463,
      "name": "Swag Soda",
      "type": "Secret",
      "income": "$13M/s",
      "income_value": 13000000,
      "slug": "swag-soda",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/swag-soda.webp",
      "id": "934f07b0-bab8-46e5-a681-ea64a4840797"
    },
    {
      "no": 464,
      "name": "Mariachi Corazoni",
      "type": "Secret",
      "income": "$12.5M/s",
      "income_value": 12500000,
      "slug": "mariachi-corazoni",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mariachi-corazoni.png",
      "id": "11922901-bc03-417f-86f0-975186bb6fbd"
    },
    {
      "no": 465,
      "name": "Pogo Pogo Penguin",
      "type": "Secret",
      "income": "$12.5M/s",
      "income_value": 12500000,
      "slug": "pogo-pogo-penguin",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pogo-pogo-penguin.png",
      "id": "39b82ff5-4cd3-4fd2-8150-e067a68433de"
    },
    {
      "no": 466,
      "name": "Tacorillo Crocodillo",
      "type": "Secret",
      "income": "$12.5M/s",
      "income_value": 12500000,
      "slug": "tacorillo-crocodillo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tacorillo-crocodillo.webp",
      "id": "a9e50618-d545-418c-b633-19c10c49e393"
    },
    {
      "no": 467,
      "name": "Dino Gingerino",
      "type": "Secret",
      "income": "$12M/s",
      "income_value": 12000000,
      "slug": "dino-gingerino",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/1/13/Dino_Gingerino.png/revision/latest?cb=20261212210959",
      "id": "acbb37f6-b876-4017-8b73-bfe524a826e6"
    },
    {
      "no": 468,
      "name": "Futbolini Skatini",
      "type": "Secret",
      "income": "$11M/s",
      "income_value": 11000000,
      "slug": "futbolini-skatini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/futbolini-skatini.webp",
      "id": "059234ca-ab3f-4391-a78d-53fb7dcc7be1"
    },
    {
      "no": 469,
      "name": "Noobini Bros",
      "type": "Secret",
      "income": "$11M/s",
      "income_value": 11000000,
      "slug": "noobini-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noobini-bros.webp",
      "id": "ca2c1c3d-895e-498a-b910-4c1acb52a6b6"
    },
    {
      "no": 470,
      "name": "Conetto Morsetto",
      "type": "Secret",
      "income": "$10M/s",
      "income_value": 10000000,
      "slug": "conetto-morsetto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/conetto-morsetto.png",
      "id": "927d85c2-ce84-45fc-a207-1186bbb7d13e"
    },
    {
      "no": 471,
      "name": "La Grande Combinasion",
      "type": "Secret",
      "income": "$10M/s",
      "income_value": 10000000,
      "slug": "la-grande-combinasion",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-grande-combinasion.png",
      "id": "9eb39799-8ef0-4f63-a096-9c76e11c8b93"
    },
    {
      "no": 472,
      "name": "Los 25",
      "type": "Secret",
      "income": "$10M/s",
      "income_value": 10000000,
      "slug": "los-25",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-25.png",
      "id": "1790f05c-ceef-4f79-b637-fc035e496dbd"
    },
    {
      "no": 473,
      "name": "Bananito Skelito",
      "type": "Secret",
      "income": "$8.5M/s",
      "income_value": 8500000,
      "slug": "bananito-skelito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bananito-skelito.webp",
      "id": "ce16c68d-4205-49b8-bf4d-8b9b2ca71fa8"
    },
    {
      "no": 474,
      "name": "Los Burritos",
      "type": "Secret",
      "income": "$8.5M/s",
      "income_value": 8500000,
      "slug": "los-burritos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-burritos.png",
      "id": "668e9ced-3983-4305-b5e9-9e356af9cc08"
    },
    {
      "no": 475,
      "name": "Los Mobilis",
      "type": "Secret",
      "income": "$8.5M/s",
      "income_value": 8500000,
      "slug": "los-mobilis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-mobilis.png",
      "id": "c2a73846-a76e-4904-b9b7-c08fc35ff4c8"
    },
    {
      "no": 476,
      "name": "Gingee and Tree",
      "type": "Secret",
      "income": "$8M/s",
      "income_value": 8000000,
      "slug": "gingee-and-tree",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gingee-and-tree.webp",
      "id": "07578be0-3c5d-4169-8a56-bb775ed21840"
    },
    {
      "no": 477,
      "name": "Sushi Inu",
      "type": "Secret",
      "income": "$8M/s",
      "income_value": 8000000,
      "slug": "sushi-inu",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sushi-inu.png",
      "id": "b1bdd250-bdab-46c8-999b-5caea2cd39f1"
    },
    {
      "no": 478,
      "name": "Los Keymen",
      "type": "Secret",
      "income": "$7.75M/s",
      "income_value": 7750000,
      "slug": "los-keymen",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-keymen.webp",
      "id": "d8c91db9-0d4f-4698-87e6-272d93c1cc10"
    },
    {
      "no": 479,
      "name": "67",
      "type": "Secret",
      "income": "$7.5M/s",
      "income_value": 7500000,
      "slug": "67",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/67.png",
      "id": "b1cac091-7c49-4287-b989-4dbf2ebaa44b"
    },
    {
      "no": 480,
      "name": "Donkeyturbo Express",
      "type": "Secret",
      "income": "$7.5M/s",
      "income_value": 7500000,
      "slug": "donkeyturbo-express",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/donkeyturbo-express.png",
      "id": "ebd55617-9239-459a-a40b-164ddffb0700"
    },
    {
      "no": 481,
      "name": "John Doe",
      "type": "Secret",
      "income": "$7.5M/s",
      "income_value": 7500000,
      "slug": "john-doe",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/john-doe.webp",
      "id": "eb39aa66-0409-436c-8762-0de54d6e8b02"
    },
    {
      "no": 482,
      "name": "Sir Mangus",
      "type": "Secret",
      "income": "$7.5M/s",
      "income_value": 7500000,
      "slug": "sir-mangus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sir-mangus.png",
      "id": "e5c653ab-f65e-445d-903f-8ce62b616955"
    },
    {
      "no": 483,
      "name": "Timmy Bros",
      "type": "Secret",
      "income": "$7.25M/s",
      "income_value": 7250000,
      "slug": "timmy-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/timmy-bros.webp",
      "id": "4b4d78b7-a381-47fc-8e94-60f28a73494e"
    },
    {
      "no": 484,
      "name": "Zebrino Pianino",
      "type": "Secret",
      "income": "$7.25M/s",
      "income_value": 7250000,
      "slug": "zebrino-pianino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/zebrino-pianino.png",
      "id": "6479ff66-a768-4e61-b505-7d23335aec25"
    },
    {
      "no": 485,
      "name": "Fangaro Lupino",
      "type": "Secret",
      "income": "$7.2M/s",
      "income_value": 7200000,
      "slug": "fangaro-lupino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fangaro-lupino.webp",
      "id": "6325da5f-565a-47dd-931a-8dfc7dab946f"
    },
    {
      "no": 486,
      "name": "Burrito Bat",
      "type": "Secret",
      "income": "$7M/s",
      "income_value": 7000000,
      "slug": "burrito-bat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/burrito-bat.png",
      "id": "6843931e-073a-4bd8-a585-50cca09de5c2"
    },
    {
      "no": 487,
      "name": "Los Chicleteiras",
      "type": "Secret",
      "income": "$7M/s",
      "income_value": 7000000,
      "slug": "los-chicleteiras",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-chicleteiras.png",
      "id": "d574b883-27e7-468d-95aa-268e8b4e51fb"
    },
    {
      "no": 488,
      "name": "Noo my Eggs",
      "type": "Secret",
      "income": "$7M/s",
      "income_value": 7000000,
      "slug": "noo-my-eggs",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noo-my-eggs.webp",
      "id": "4ddebb37-4bbd-4695-8c48-a71c2158ff62"
    },
    {
      "no": 489,
      "name": "Syrup Samurai",
      "type": "Secret",
      "income": "$6.7M/s",
      "income_value": 6700000,
      "slug": "syrup-samurai",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/syrup-samurai.png",
      "id": "54b905a4-2029-4375-ae8a-9c9fedba3952"
    },
    {
      "no": 490,
      "name": "Los Mi Gatitos",
      "type": "Secret",
      "income": "$6.5M/s",
      "income_value": 6500000,
      "slug": "los-mi-gatitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-mi-gatitos.webp",
      "id": "49562632-e39c-4f9d-b80a-c5481a51d21d"
    },
    {
      "no": 491,
      "name": "Ombrello Topolino",
      "type": "Secret",
      "income": "$6.5M/s",
      "income_value": 6500000,
      "slug": "ombrello-topolino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ombrello-topolino.png",
      "id": "5c883664-72fa-4a57-8901-2d575270e292"
    },
    {
      "no": 492,
      "name": "Strawberrita",
      "type": "Secret",
      "income": "$6.5M/s",
      "income_value": 6500000,
      "slug": "strawberrita",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/strawberrita.webp",
      "id": "bc3fb01f-7f48-4cb4-9811-05c800cb48e4"
    },
    {
      "no": 493,
      "name": "Flipa Sandala",
      "type": "Secret",
      "income": "$6M/s",
      "income_value": 6000000,
      "slug": "flipa-sandala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/flipa-sandala.png",
      "id": "7795748f-7f8a-4336-9875-814a3380c25f"
    },
    {
      "no": 494,
      "name": "Noo my Present",
      "type": "Secret",
      "income": "$6M/s",
      "income_value": 6000000,
      "slug": "noo-my-present",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noo-my-present.png",
      "id": "3350120e-192c-47f7-b365-2b43f9ddff2e"
    },
    {
      "no": 495,
      "name": "Rang Ring Bus",
      "type": "Secret",
      "income": "$6M/s",
      "income_value": 6000000,
      "slug": "rang-ring-bus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rang-ring-bus.webp",
      "id": "6897f027-9aec-4e81-af4a-d341a233597b"
    },
    {
      "no": 496,
      "name": "Ski Ski Tree",
      "type": "Secret",
      "income": "$5.75M/s",
      "income_value": 5750000,
      "slug": "ski-ski-tree",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ski-ski-tree.webp",
      "id": "ff63eaae-efd7-4413-864d-9d4925dab78d"
    },
    {
      "no": 497,
      "name": "Chicken Zombie",
      "type": "Secret",
      "income": "$5.5M/s",
      "income_value": 5500000,
      "slug": "chicken-zombie",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicken-zombie.webp",
      "id": "43413e49-53a5-472e-835e-5db4ef2c1cdd"
    },
    {
      "no": 498,
      "name": "Los Nooo My Hotspotsitos",
      "type": "Secret",
      "income": "$5.5M/s",
      "income_value": 5500000,
      "slug": "los-nooo-my-hotspotsitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-nooo-my-hotspotsitos.png",
      "id": "83114d19-23f0-4da9-9610-b35a905b3121"
    },
    {
      "no": 499,
      "name": "Serafinna Medusella",
      "type": "Secret",
      "income": "$5.5M/s",
      "income_value": 5500000,
      "slug": "serafinna-medusella",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/serafinna-medusella.png",
      "id": "f3e99ac0-6bbd-4883-8853-eded256a7b3c"
    },
    {
      "no": 500,
      "name": "Var Var Var",
      "type": "Secret",
      "income": "$5.5M/s",
      "income_value": 5500000,
      "slug": "var-var-var",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/var-var-var.png",
      "id": "6f8d423c-9b1c-4be3-9c37-57fb46246e92"
    },
    {
      "no": 501,
      "name": "Tris di Dolcini",
      "type": "Secret",
      "income": "$5.25M/s",
      "income_value": 5250000,
      "slug": "tris-di-dolcini",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/2/2a/Tris_di_Dolcini.png/revision/latest?cb=20261212210630",
      "id": "cc57aa4a-418f-473f-b3f2-92c921bc1067"
    },
    {
      "no": 502,
      "name": "Arcadopus",
      "type": "Secret",
      "income": "$5M/s",
      "income_value": 5000000,
      "slug": "arcadopus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/arcadopus.png",
      "id": "b2917890-6c64-4eee-9456-64bc6773b627"
    },
    {
      "no": 503,
      "name": "Gub",
      "type": "Secret",
      "income": "$5M/s",
      "income_value": 5000000,
      "slug": "gub",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gub.png",
      "id": "3c9b0049-5c33-461c-bf13-87487380f37b"
    },
    {
      "no": 504,
      "name": "Noo my Candy",
      "type": "Secret",
      "income": "$5M/s",
      "income_value": 5000000,
      "slug": "noo-my-candy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/noo-my-candy.png",
      "id": "5dd4f55d-8fa5-441c-92da-6740dfb957cc"
    },
    {
      "no": 505,
      "name": "Los Quesadillas",
      "type": "Secret",
      "income": "$4.5M/s",
      "income_value": 4500000,
      "slug": "los-quesadillas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-quesadillas.webp",
      "id": "bb6a9455-da24-41df-a9b4-9f03fc8efa88"
    },
    {
      "no": 506,
      "name": "Zombie Bowl",
      "type": "Secret",
      "income": "$4.5M/s",
      "income_value": 4500000,
      "slug": "zombie-bowl",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/zombie-bowl.webp",
      "id": "87973c8c-7140-40e5-ab78-2588676e3842"
    },
    {
      "no": 507,
      "name": "Los Bunitos",
      "type": "Secret",
      "income": "$4.25M/s",
      "income_value": 4250000,
      "slug": "los-bunitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-bunitos.webp",
      "id": "66343e03-12aa-494b-bc89-d81b84f9f4df"
    },
    {
      "no": 508,
      "name": "Aquarino",
      "type": "Secret",
      "income": "$4.2M/s",
      "income_value": 4200000,
      "slug": "aquarino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/aquarino.png",
      "id": "79411ae5-95bc-4408-834f-ef46d3b355d9"
    },
    {
      "no": 509,
      "name": "Burrito Bandito",
      "type": "Secret",
      "income": "$4M/s",
      "income_value": 4000000,
      "slug": "burrito-bandito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/burrito-bandito.webp",
      "id": "79dfa192-6045-4a34-9ece-e0a6a22a33f1"
    },
    {
      "no": 510,
      "name": "Chicleteirina Bicicleteirina",
      "type": "Secret",
      "income": "$4M/s",
      "income_value": 4000000,
      "slug": "chicleteirina-bicicleteirina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicleteirina-bicicleteirina.png",
      "id": "43747abe-7758-4c74-ae72-ce6bbda5486a"
    },
    {
      "no": 511,
      "name": "Chill Puppy",
      "type": "Secret",
      "income": "$4M/s",
      "income_value": 4000000,
      "slug": "chill-puppy",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chill-puppy.png",
      "id": "497c38fd-487f-4d58-8e77-85c5bc6e3b0c"
    },
    {
      "no": 512,
      "name": "Granny",
      "type": "Secret",
      "income": "$4M/s",
      "income_value": 4000000,
      "slug": "granny",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/granny.webp",
      "id": "7bf2d980-fb55-43e2-83f9-e7393831a936"
    },
    {
      "no": 513,
      "name": "4th Bros",
      "type": "Secret",
      "income": "$3.75M/s",
      "income_value": 3750000,
      "slug": "4th-bros",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/4th-bros.png",
      "id": "29b1c325-a11c-4147-9174-8c463981bfad"
    },
    {
      "no": 514,
      "name": "Flancito",
      "type": "Secret",
      "income": "$3.75M/s",
      "income_value": 3750000,
      "slug": "flancito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/flancito.png",
      "id": "ca53583d-a047-4730-9bd5-b69d68de21ef"
    },
    {
      "no": 515,
      "name": "Luck Luck Luck Sahur",
      "type": "Secret",
      "income": "$3.7M/s",
      "income_value": 3700000,
      "slug": "luck-luck-luck-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/luck-luck-luck-sahur.png",
      "id": "f3094f6c-2a19-4009-83d4-059b112bfd0e"
    },
    {
      "no": 516,
      "name": "Marino Submarino",
      "type": "Secret",
      "income": "$3.6M/s",
      "income_value": 3600000,
      "slug": "marino-submarino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/marino-submarino.png",
      "id": "838595c2-519d-40e8-9b60-c0a1b71c7d68"
    },
    {
      "no": 517,
      "name": "Santalucci Natalucci",
      "type": "Secret",
      "income": "$3.6M/s",
      "income_value": 3600000,
      "slug": "santalucci-natalucci",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/santalucci-natalucci.webp",
      "id": "30c1fc3a-7695-4903-94c6-67263cc0d1c7"
    },
    {
      "no": 518,
      "name": "Brunito Marsito",
      "type": "Secret",
      "income": "$3.5M/s",
      "income_value": 3500000,
      "slug": "brunito-marsito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/brunito-marsito.webp",
      "id": "8ea68219-e59a-4d3a-b584-8dc2b4882b93"
    },
    {
      "no": 519,
      "name": "Chicleteira Bicicleteira",
      "type": "Secret",
      "income": "$3.5M/s",
      "income_value": 3500000,
      "slug": "chicleteira-bicicleteira",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicleteira-bicicleteira.png",
      "id": "df82c18e-b79a-442c-87e3-4289af6be2ea"
    },
    {
      "no": 520,
      "name": "Cupid Hotspot",
      "type": "Secret",
      "income": "$3.5M/s",
      "income_value": 3500000,
      "slug": "cupid-hotspot",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cupid-hotspot.webp",
      "id": "94b4675e-bca8-49b1-bcfd-e136b1462563"
    },
    {
      "no": 521,
      "name": "Eid Eid Eid Sahur",
      "type": "Secret",
      "income": "$3.5M/s",
      "income_value": 3500000,
      "slug": "eid-eid-eid-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/eid-eid-eid-sahur.png",
      "id": "8c42259f-4258-487f-bcef-ef70ab1c5c99"
    },
    {
      "no": 522,
      "name": "Quesadillo Vampiro",
      "type": "Secret",
      "income": "$3.5M/s",
      "income_value": 3500000,
      "slug": "quesadillo-vampiro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/quesadillo-vampiro.png",
      "id": "b9cd4385-2757-4f75-b113-bc1bf790eaaa"
    },
    {
      "no": 523,
      "name": "Mi Gatito",
      "type": "Secret",
      "income": "$3.25M/s",
      "income_value": 3250000,
      "slug": "mi-gatito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/mi-gatito.png",
      "id": "d7b26082-ee85-466e-a32e-4dc5589dae55"
    },
    {
      "no": 524,
      "name": "Ho Ho Ho Sahur",
      "type": "Secret",
      "income": "$3.2M/s",
      "income_value": 3200000,
      "slug": "ho-ho-ho-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ho-ho-ho-sahur.png",
      "id": "9a92f30a-b825-4356-b278-ac42210515e6"
    },
    {
      "no": 525,
      "name": "Octoball",
      "type": "Secret",
      "income": "$3.2M/s",
      "income_value": 3200000,
      "slug": "octoball",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/octoball.png",
      "id": "4fe322cc-bc63-4e88-b349-37cbffaaa79d"
    },
    {
      "no": 526,
      "name": "Cupid Cupid Sahur",
      "type": "Secret",
      "income": "$3.1M/s",
      "income_value": 3100000,
      "slug": "cupid-cupid-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cupid-cupid-sahur.webp",
      "id": "9eb21b15-ffab-45f1-b1b5-e1f58f92de7a"
    },
    {
      "no": 527,
      "name": "Los Cornis",
      "type": "Secret",
      "income": "$3.1M/s",
      "income_value": 3100000,
      "slug": "los-cornis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-cornis.png",
      "id": "fc5c062f-840f-4832-8307-e9dbcd3f7542"
    },
    {
      "no": 528,
      "name": "Rosatops Triceratino",
      "type": "Secret",
      "income": "$3.1M/s",
      "income_value": 3100000,
      "slug": "rosatops-triceratino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rosatops-triceratino.png",
      "id": "0cc389e8-63f9-43d3-94b9-f562744f69fb"
    },
    {
      "no": 529,
      "name": "Bunito Bunito Spinito",
      "type": "Secret",
      "income": "$3M/s",
      "income_value": 3000000,
      "slug": "bunito-bunito-spinito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bunito-bunito-spinito.png",
      "id": "8ff2d696-a464-4ca9-a825-9114f22ece89"
    },
    {
      "no": 530,
      "name": "Naughty Naughty",
      "type": "Secret",
      "income": "$3M/s",
      "income_value": 3000000,
      "slug": "naughty-naughty",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/naughty-naughty.png",
      "id": "ca3dfc31-0458-420b-89a1-6332c1996227"
    },
    {
      "no": 531,
      "name": "Pot Pumpkin",
      "type": "Secret",
      "income": "$3M/s",
      "income_value": 3000000,
      "slug": "pot-pumpkin",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pot-pumpkin.png",
      "id": "e2fcf9ca-1aa9-4522-ad35-8bdedb1b88b3"
    },
    {
      "no": 532,
      "name": "Quesadilla Crocodila",
      "type": "Secret",
      "income": "$3M/s",
      "income_value": 3000000,
      "slug": "quesadilla-crocodila",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/quesadilla-crocodila.png",
      "id": "82e114c2-469a-4b6a-bb26-43e5e57a8276"
    },
    {
      "no": 533,
      "name": "Rockarino Rockara",
      "type": "Secret",
      "income": "$3M/s",
      "income_value": 3000000,
      "slug": "rockarino-rockara",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rockarino-rockara.png",
      "id": "ea344603-5e29-4a71-bb76-e9fbe07c56e8"
    },
    {
      "no": 534,
      "name": "Rocketini Frostini",
      "type": "Secret",
      "income": "$3M/s",
      "income_value": 3000000,
      "slug": "rocketini-frostini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rocketini-frostini.png",
      "id": "19ff94a3-1dd7-4fee-8236-ab7557df0bf1"
    },
    {
      "no": 535,
      "name": "Horegini Boom",
      "type": "Secret",
      "income": "$2.75M/s",
      "income_value": 2750000,
      "slug": "horegini-boom",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/horegini-boom.webp",
      "id": "98c036f0-7518-418e-bf6f-44375e6336cf"
    },
    {
      "no": 536,
      "name": "Buho de Volto",
      "type": "Secret",
      "income": "$2.7M/s",
      "income_value": 2700000,
      "slug": "buho-de-volto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/buho-de-volto.webp",
      "id": "f7e447de-be58-469d-95e3-7c37f16b975a"
    },
    {
      "no": 537,
      "name": "Ref Ref Ref Sahur",
      "type": "Secret",
      "income": "$2.7M/s",
      "income_value": 2700000,
      "slug": "ref-ref-ref-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ref-ref-ref-sahur.png",
      "id": "fe9fc3e3-7131-4bdd-ad99-e6b16639a939"
    },
    {
      "no": 538,
      "name": "Bling Luming",
      "type": "Secret",
      "income": "$2.6M/s",
      "income_value": 2600000,
      "slug": "bling-luming",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bling-luming.webp",
      "id": "c297bb25-f41f-4d4f-bf64-fa1af4868ab1"
    },
    {
      "no": 539,
      "name": "Rexino Ramino",
      "type": "Secret",
      "income": "$2.6M/s",
      "income_value": 2600000,
      "slug": "rexino-ramino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rexino-ramino.png",
      "id": "64ceb56c-bf00-463e-9726-f7f79f5923aa"
    },
    {
      "no": 540,
      "name": "Santa Hotspot",
      "type": "Secret",
      "income": "$2.6M/s",
      "income_value": 2600000,
      "slug": "santa-hotspot",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/santa-hotspot.webp",
      "id": "d21c50bd-ff33-4c06-96cd-44931598a2c0"
    },
    {
      "no": 541,
      "name": "Skooter Skelly",
      "type": "Secret",
      "income": "$2.6M/s",
      "income_value": 2600000,
      "slug": "skooter-skelly",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/skooter-skelly.webp",
      "id": "4128a079-dacc-42d9-b3bb-786845d80b8a"
    },
    {
      "no": 542,
      "name": "25",
      "type": "Secret",
      "income": "$2.5M/s",
      "income_value": 2500000,
      "slug": "25",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/25.png",
      "id": "a81f0421-5dab-4826-a1f5-05abe0362932"
    },
    {
      "no": 543,
      "name": "Pirulitoita Bicicleteira",
      "type": "Secret",
      "income": "$2.5M/s",
      "income_value": 2500000,
      "slug": "pirulitoita-bicicleteira",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pirulitoita-bicicleteira.png",
      "id": "b9e93df6-d860-432a-a4e1-8204b9a03a1e"
    },
    {
      "no": 544,
      "name": "Pot Hotspot",
      "type": "Secret",
      "income": "$2.5M/s",
      "income_value": 2500000,
      "slug": "pot-hotspot",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pot-hotspot.png",
      "id": "c5aae08b-efb3-49b8-9c4a-6b3ba9037fcc"
    },
    {
      "no": 545,
      "name": "Gelatina Volatina",
      "type": "Secret",
      "income": "$2.4M/s",
      "income_value": 2400000,
      "slug": "gelatina-volatina",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gelatina-volatina.png",
      "id": "f7bdb0ec-ee4c-480a-b0c7-45553427b9ae"
    },
    {
      "no": 546,
      "name": "Keyman",
      "type": "Secret",
      "income": "$2.4M/s",
      "income_value": 2400000,
      "slug": "keyman",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/keyman.webp",
      "id": "ac2a9eb5-a826-4695-90db-064b9d627cc0"
    },
    {
      "no": 547,
      "name": "Glaciator",
      "type": "Secret",
      "income": "$2.3M/s",
      "income_value": 2300000,
      "slug": "glaciator",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/glaciator.png",
      "id": "163b597b-31f1-4346-8145-0a06cb59ef76"
    },
    {
      "no": 548,
      "name": "Los Sigmas",
      "type": "Secret",
      "income": "$2.3M/s",
      "income_value": 2300000,
      "slug": "los-sigmas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-sigmas.png",
      "id": "e3a9226a-ac69-4235-8ee5-889c1bfb7122"
    },
    {
      "no": 549,
      "name": "Pin Pin Pengu",
      "type": "Secret",
      "income": "$2.3M/s",
      "income_value": 2300000,
      "slug": "pin-pin-pengu",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pin-pin-pengu.png",
      "id": "db4c781f-f37e-4040-8ee9-e87a4c198d71"
    },
    {
      "no": 550,
      "name": "Bunny Bunny Bunny Sahur",
      "type": "Secret",
      "income": "$2.25M/s",
      "income_value": 2250000,
      "slug": "bunny-bunny-bunny-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bunny-bunny-bunny-sahur.webp",
      "id": "0e645a33-ffb6-45a2-96f1-03777b49260c"
    },
    {
      "no": 551,
      "name": "To to to Sahur",
      "type": "Secret",
      "income": "$2.25M/s",
      "income_value": 2250000,
      "slug": "to-to-to-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/to-to-to-sahur.png",
      "id": "229a7795-72b8-4a32-bce5-d62e4f633af3"
    },
    {
      "no": 552,
      "name": "Toro Españolo",
      "type": "Secret",
      "income": "$2.2M/s",
      "income_value": 2200000,
      "slug": "toro-espanolo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/toro-espanolo.png",
      "id": "32cc13ca-4374-439f-9218-710e21c233d2"
    },
    {
      "no": 553,
      "name": "Yess my Resume",
      "type": "Secret",
      "income": "$2.1M/s",
      "income_value": 2100000,
      "slug": "yess-my-resume",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/yess-my-resume.png",
      "id": "184df452-4e3c-473b-97e3-567e7d58d6d1"
    },
    {
      "no": 554,
      "name": "La Sahur Combinasion",
      "type": "Secret",
      "income": "$2M/s",
      "income_value": 2000000,
      "slug": "la-sahur-combinasion",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-sahur-combinasion.png",
      "id": "84e3c36d-9459-46b1-bdfd-cc4dfbd00c8e"
    },
    {
      "no": 555,
      "name": "List List List Sahur",
      "type": "Secret",
      "income": "$2M/s",
      "income_value": 2000000,
      "slug": "list-list-list-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/list-list-list-sahur.png",
      "id": "f64e0176-0a76-41ee-874f-96436c983dee"
    },
    {
      "no": 556,
      "name": "Telemorte",
      "type": "Secret",
      "income": "$2M/s",
      "income_value": 2000000,
      "slug": "telemorte",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/telemorte.png",
      "id": "374b586d-c4c6-487e-b20e-144cfb6d8e6d"
    },
    {
      "no": 557,
      "name": "Agarrini la Coalini",
      "type": "Secret",
      "income": "$1.85M/s",
      "income_value": 1850000,
      "slug": "agarrini-la-coalini",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/a/a3/Agarrini_la_Coalini.png/revision/latest?cb=20261212200507",
      "id": "4c524372-5576-4c1b-8413-e6e88ce6f94f"
    },
    {
      "no": 558,
      "name": "Pelican Pachetto",
      "type": "Secret",
      "income": "$1.75M/s",
      "income_value": 1750000,
      "slug": "pelican-pachetto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pelican-pachetto.png",
      "id": "8b13e119-35cd-4e9f-8aed-e2652b891b6a"
    },
    {
      "no": 559,
      "name": "Capibaro Celestino",
      "type": "Secret",
      "income": "$1.7M/s",
      "income_value": 1700000,
      "slug": "capibaro-celestino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/capibaro-celestino.png",
      "id": "83bcf195-d56d-4784-9fd4-cbda7e685dfb"
    },
    {
      "no": 560,
      "name": "Co Co Co Sahur",
      "type": "Secret",
      "income": "$1.7M/s",
      "income_value": 1700000,
      "slug": "co-co-co-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/co-co-co-sahur.webp",
      "id": "da5d2d56-dc3a-4fec-88bc-3197f48b1114"
    },
    {
      "no": 561,
      "name": "Grim Cheese",
      "type": "Secret",
      "income": "$1.6M/s",
      "income_value": 1600000,
      "slug": "grim-cheese",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/grim-cheese.webp",
      "id": "2a2998d6-babb-427b-9d7c-6af749b2874c"
    },
    {
      "no": 562,
      "name": "Ski Ski Skunki",
      "type": "Secret",
      "income": "$1.6M/s",
      "income_value": 1600000,
      "slug": "ski-ski-skunki",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ski-ski-skunki.png",
      "id": "44873909-0e7f-45fb-ad36-576f9cbcb1c8"
    },
    {
      "no": 563,
      "name": "Berryno",
      "type": "Secret",
      "income": "$1.5M/s",
      "income_value": 1500000,
      "slug": "berryno",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/berryno.webp",
      "id": "e6a92455-8f2c-44c8-bdcc-eb9ad80e0a06"
    },
    {
      "no": 564,
      "name": "Bunnyman",
      "type": "Secret",
      "income": "$1.5M/s",
      "income_value": 1500000,
      "slug": "bunnyman",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bunnyman.png",
      "id": "2ca24ace-679f-41b9-99aa-27059b1b3c53"
    },
    {
      "no": 565,
      "name": "Coffin Tung Tung Tung Sahur",
      "type": "Secret",
      "income": "$1.5M/s",
      "income_value": 1500000,
      "slug": "coffin-tung-tung-tung-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/coffin-tung-tung-tung-sahur.png",
      "id": "f2650c6c-d187-40dd-83ab-c879f2c34c1a"
    },
    {
      "no": 566,
      "name": "Los Jobcitos",
      "type": "Secret",
      "income": "$1.5M/s",
      "income_value": 1500000,
      "slug": "los-jobcitos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-jobcitos.webp",
      "id": "29ef0406-328b-4fcc-8a0f-57d177812d5e"
    },
    {
      "no": 567,
      "name": "Nooo My Hotspot",
      "type": "Secret",
      "income": "$1.5M/s",
      "income_value": 1500000,
      "slug": "nooo-my-hotspot",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/nooo-my-hotspot.png",
      "id": "f0fcdea6-b937-4e1f-b2a8-923f76cb86ec"
    },
    {
      "no": 568,
      "name": "Tung Tung Tung Sahur",
      "type": "Secret",
      "income": "$1.5M (formerly $25)/s",
      "income_value": 1500000,
      "slug": "tung-tung-tung-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/tung-tung-tung-sahur.png",
      "id": "cb175836-f20e-4a12-8c59-831903fee357"
    },
    {
      "no": 569,
      "name": "Cuadramat and Pakrahmatmamat",
      "type": "Secret",
      "income": "$1.4M/s",
      "income_value": 1400000,
      "slug": "cuadramat-and-pakrahmatmamat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cuadramat-and-pakrahmatmamat.png",
      "id": "16db0d20-3e2d-4099-a1c8-5c4e494c939f"
    },
    {
      "no": 570,
      "name": "Gelato Lumacho",
      "type": "Secret",
      "income": "$1.4M/s",
      "income_value": 1400000,
      "slug": "gelato-lumacho",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gelato-lumacho.png",
      "id": "991b5332-5354-4d74-98c1-208325ab5bf8"
    },
    {
      "no": 571,
      "name": "Torrtuginni Festivini",
      "type": "Secret",
      "income": "$1.4M/s",
      "income_value": 1400000,
      "slug": "torrtuginni-festivini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/torrtuginni-festivini.webp",
      "id": "da70d0b0-d0cd-44af-b69c-0ebbd495be3f"
    },
    {
      "no": 572,
      "name": "Craburger",
      "type": "Secret",
      "income": "$1.3M/s",
      "income_value": 1300000,
      "slug": "craburger",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/craburger.png",
      "id": "814313d8-b84d-4055-bafd-58c297d1898f"
    },
    {
      "no": 573,
      "name": "Please my Present",
      "type": "Secret",
      "income": "$1.3M/s",
      "income_value": 1300000,
      "slug": "please-my-present",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/please-my-present.png",
      "id": "89a79c7b-97c7-4aba-b308-6b16b458749f"
    },
    {
      "no": 574,
      "name": "Easter Easter Easter Sahur",
      "type": "Secret",
      "income": "$1.25M/s",
      "income_value": 1250000,
      "slug": "easter-easter-easter-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/easter-easter-easter-sahur.webp",
      "id": "c033eca7-6508-4220-9a13-e41a2178dec5"
    },
    {
      "no": 575,
      "name": "Hippo Golazo",
      "type": "Secret",
      "income": "$1.25M/s",
      "income_value": 1250000,
      "slug": "hippo-golazo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/hippo-golazo.png",
      "id": "c3622cbd-357c-4cdc-85d1-2ed27c5d2fb6"
    },
    {
      "no": 576,
      "name": "Los Cucarachas",
      "type": "Secret",
      "income": "$1.2M/s",
      "income_value": 1200000,
      "slug": "los-cucarachas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-cucarachas.webp",
      "id": "8b7d383f-7342-419d-8d00-4259e7bd1baa"
    },
    {
      "no": 577,
      "name": "Los Treaters",
      "type": "Secret",
      "income": "$1.2M/s",
      "income_value": 1200000,
      "slug": "los-treaters",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-treaters.webp",
      "id": "7636655f-5b2e-4b73-83f8-2fa3dbc4111a"
    },
    {
      "no": 578,
      "name": "1x1x1x1",
      "type": "Secret",
      "income": "$1.1M/s",
      "income_value": 1100000,
      "slug": "1x1x1x1",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/1x1x1x1.png",
      "id": "04356051-76c1-46cf-a0ed-2fbac7be5cf3"
    },
    {
      "no": 579,
      "name": "La Vacca Lepre Lepreino",
      "type": "Secret",
      "income": "$1.1M/s",
      "income_value": 1100000,
      "slug": "la-vacca-lepre-lepreino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-vacca-lepre-lepreino.webp",
      "id": "f5fd9158-ef83-4362-ae5d-bda409777889"
    },
    {
      "no": 580,
      "name": "Bombardiro Vaccariro",
      "type": "Secret",
      "income": "$1M/s",
      "income_value": 1000000,
      "slug": "bombardiro-vaccariro",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bombardiro-vaccariro.png",
      "id": "99b7f2ca-5a41-4f6c-b704-8b615d84f9a1"
    },
    {
      "no": 581,
      "name": "Graipuss Medussi",
      "type": "Secret",
      "income": "$1M/s",
      "income_value": 1000000,
      "slug": "graipuss-medussi",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/graipuss-medussi.png",
      "id": "72493b0a-453e-46fc-bd1f-8fb7ff5904dd"
    },
    {
      "no": 582,
      "name": "Love Love Love Sahur",
      "type": "Secret",
      "income": "$1M/s",
      "income_value": 1000000,
      "slug": "love-love-love-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/love-love-love-sahur.webp",
      "id": "1c3e7ba7-63f9-47ad-b862-e909063cf410"
    },
    {
      "no": 583,
      "name": "Perrito Burrito",
      "type": "Secret",
      "income": "$1M/s",
      "income_value": 1000000,
      "slug": "perrito-burrito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/perrito-burrito.webp",
      "id": "369e57fb-ea5e-416a-a195-46b54577cd15"
    },
    {
      "no": 584,
      "name": "Giftini Spyderini",
      "type": "Secret",
      "income": "$999.9K/s",
      "income_value": 999900,
      "slug": "giftini-spyderini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/giftini-spyderini.webp",
      "id": "cdae5586-09cf-428e-abaf-b4530a2e12b7"
    },
    {
      "no": 585,
      "name": "GOAT",
      "type": "Secret",
      "income": "$950K/s",
      "income_value": 950000,
      "slug": "goat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/goat.png",
      "id": "45d20b9c-72ca-4470-922e-2d6ebfef0f85"
    },
    {
      "no": 586,
      "name": "Honey Honey Narwhal",
      "type": "Secret",
      "income": "$950K/s",
      "income_value": 950000,
      "slug": "honey-honey-narwhal",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/honey-honey-narwhal.png",
      "id": "7e6ca00c-ed33-4fed-80fb-9d547641f5e1"
    },
    {
      "no": 587,
      "name": "Paradiso Axolottino",
      "type": "Secret",
      "income": "$900K/s",
      "income_value": 900000,
      "slug": "paradiso-axolottino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/paradiso-axolottino.webp",
      "id": "11058fae-2468-41b4-9bd1-8c73fb54793a"
    },
    {
      "no": 588,
      "name": "Trickolino",
      "type": "Secret",
      "income": "$900K/s",
      "income_value": 900000,
      "slug": "trickolino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/trickolino.webp",
      "id": "5a831cc6-4fa3-4529-924a-9ccc6160720e"
    },
    {
      "no": 589,
      "name": "Triplito Tralaleritos",
      "type": "Secret",
      "income": "$875K/s",
      "income_value": 875000,
      "slug": "triplito-tralaleritos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/triplito-tralaleritos.png",
      "id": "25319268-cdea-4686-97e6-6ff1c3245ec0"
    },
    {
      "no": 590,
      "name": "Buntteo",
      "type": "Secret",
      "income": "$850K/s",
      "income_value": 850000,
      "slug": "buntteo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/buntteo.webp",
      "id": "eaa0b2f2-ced8-4f96-9b9c-f79a8c6ff5f0"
    },
    {
      "no": 591,
      "name": "La Vacca Jacko Linterino",
      "type": "Secret",
      "income": "$850K/s",
      "income_value": 850000,
      "slug": "la-vacca-jacko-linterino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-vacca-jacko-linterino.png",
      "id": "e5cb5e2c-8280-4973-b545-c2b1a8f31893"
    },
    {
      "no": 592,
      "name": "Fishboard",
      "type": "Secret",
      "income": "$825K/s",
      "income_value": 825000,
      "slug": "fishboard",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/fishboard.webp",
      "id": "e3df755a-80fd-4b5b-82b8-0d5e4300234f"
    },
    {
      "no": 593,
      "name": "Santteo",
      "type": "Secret",
      "income": "$800K/s",
      "income_value": 800000,
      "slug": "santteo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/santteo.webp",
      "id": "ba4f75f3-0ae3-4fce-819c-4630ae3482e5"
    },
    {
      "no": 594,
      "name": "Las Vaquitas Saturnitas",
      "type": "Secret",
      "income": "$750K/s",
      "income_value": 750000,
      "slug": "las-vaquitas-saturnitas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/las-vaquitas-saturnitas.webp",
      "id": "e27dd578-98aa-4ac1-8206-54da05cd1dfa"
    },
    {
      "no": 595,
      "name": "Los Karkeritos",
      "type": "Secret",
      "income": "$750K/s",
      "income_value": 750000,
      "slug": "los-karkeritos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-karkeritos.png",
      "id": "b944c580-c6ba-4a74-9884-d2bd064113c0"
    },
    {
      "no": 596,
      "name": "Karker Sahur",
      "type": "Secret",
      "income": "$725K/s",
      "income_value": 725000,
      "slug": "karker-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/karker-sahur.png",
      "id": "383d88dc-ffb4-4521-ac45-e1968c5afb41"
    },
    {
      "no": 597,
      "name": "Frankentteo",
      "type": "Secret",
      "income": "$700K/s",
      "income_value": 700000,
      "slug": "frankentteo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/frankentteo.webp",
      "id": "a280025a-430f-4190-9d0d-c24eaf3aaa59"
    },
    {
      "no": 598,
      "name": "Job Job Job Sahur",
      "type": "Secret",
      "income": "$700K/s",
      "income_value": 700000,
      "slug": "job-job-job-sahur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/job-job-job-sahur.webp",
      "id": "baf50f34-7857-4290-b4bc-aa1a1f2fbd09"
    },
    {
      "no": 599,
      "name": "Los Trios",
      "type": "Secret",
      "income": "$700K/s",
      "income_value": 700000,
      "slug": "los-trios",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-trios.webp",
      "id": "eca91cf8-f33d-4ae2-bb2d-622436cb448c"
    },
    {
      "no": 600,
      "name": "Las Tralaleritas",
      "type": "Secret",
      "income": "$650K/s",
      "income_value": 650000,
      "slug": "las-tralaleritas",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/las-tralaleritas.webp",
      "id": "28d29f0a-5805-4d70-8728-75c7b76067a0"
    },
    {
      "no": 601,
      "name": "Pumpkini Spyderini",
      "type": "Secret",
      "income": "$650K/s",
      "income_value": 650000,
      "slug": "pumpkini-spyderini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/pumpkini-spyderini.png",
      "id": "67b9c2a0-c4c8-402c-b365-2d2beabd1504"
    },
    {
      "no": 602,
      "name": "Rocco Disco",
      "type": "Secret",
      "income": "$650K/s",
      "income_value": 650000,
      "slug": "rocco-disco",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rocco-disco.webp",
      "id": "2eca19e2-f31b-4ace-9d7b-2da87c2cb555"
    },
    {
      "no": 603,
      "name": "Extinct Matteo",
      "type": "Secret",
      "income": "$625K/s",
      "income_value": 625000,
      "slug": "extinct-matteo",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/extinct-matteo.webp",
      "id": "70355719-83b5-4308-931a-3ca40162f54c"
    },
    {
      "no": 604,
      "name": "La Karkerkar Combinasion",
      "type": "Secret",
      "income": "$600K/s (before $17.5M)/s",
      "income_value": 600000,
      "slug": "la-karkerkar-combinasion",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-karkerkar-combinasion.png",
      "id": "06dd37e6-1bf3-47a5-b199-50c3c8b0ec40"
    },
    {
      "no": 605,
      "name": "La Vacca Prese Presente",
      "type": "Secret",
      "income": "$600K/s",
      "income_value": 600000,
      "slug": "la-vacca-prese-presente",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-vacca-prese-presente.png",
      "id": "8e85a399-730e-4e83-a3f4-83aa38ff0329"
    },
    {
      "no": 606,
      "name": "Reindeer Tralala",
      "type": "Secret",
      "income": "$600K/s",
      "income_value": 600000,
      "slug": "reindeer-tralala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/reindeer-tralala.webp",
      "id": "7b1dbfb7-db62-4f7c-b8e9-2110849bcb9b"
    },
    {
      "no": 607,
      "name": "Yess my Examen",
      "type": "Secret",
      "income": "$575K/s",
      "income_value": 575000,
      "slug": "yess-my-examen",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/yess-my-examen.png",
      "id": "749e3a64-c9cd-4c8c-93c1-68cf6cc412dd"
    },
    {
      "no": 608,
      "name": "Boatito Auratito",
      "type": "Secret",
      "income": "$525K/s",
      "income_value": 525000,
      "slug": "boatito-auratito",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/boatito-auratito.webp",
      "id": "b78d704b-2813-49cd-88b3-1a50028c2989"
    },
    {
      "no": 609,
      "name": "Los Tortus",
      "type": "Secret",
      "income": "$500K/s",
      "income_value": 500000,
      "slug": "los-tortus",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-tortus.webp",
      "id": "66e5ef21-31dd-43c1-833b-84bff19e0964"
    },
    {
      "no": 610,
      "name": "Los Tralaleritos",
      "type": "Secret",
      "income": "$500K/s",
      "income_value": 500000,
      "slug": "los-tralaleritos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-tralaleritos.png",
      "id": "2eb1f4d7-2806-45f0-89ca-2c35196679dc"
    },
    {
      "no": 611,
      "name": "Vulturino Skeletono",
      "type": "Secret",
      "income": "$500K/s",
      "income_value": 500000,
      "slug": "vulturino-skeletono",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/vulturino-skeletono.png",
      "id": "db37d1da-8e08-4ef4-af68-dd5979036248"
    },
    {
      "no": 612,
      "name": "Zombie Tralala",
      "type": "Secret",
      "income": "$500K/s",
      "income_value": 500000,
      "slug": "zombie-tralala",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/zombie-tralala.png",
      "id": "0baf73f5-f0d7-45f6-b04a-8bfd59413285"
    },
    {
      "no": 613,
      "name": "La Cucaracha",
      "type": "Secret",
      "income": "$475K/s",
      "income_value": 475000,
      "slug": "la-cucaracha",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-cucaracha.png",
      "id": "162ee1f0-f7a5-4ca9-8f65-1b3517ef1538"
    },
    {
      "no": 614,
      "name": "Extinct Tralalero",
      "type": "Secret",
      "income": "$450K/s",
      "income_value": 450000,
      "slug": "extinct-tralalero",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/extinct-tralalero.png",
      "id": "1f5c8716-051f-4111-878b-dc6cb37b206a"
    },
    {
      "no": 615,
      "name": "Agarrini la Palini",
      "type": "Secret",
      "income": "$425K/s",
      "income_value": 425000,
      "slug": "agarrini-la-palini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/agarrini-la-palini.png",
      "id": "4f7c1fd2-706a-4f52-b224-e99359d0a9f8"
    },
    {
      "no": 616,
      "name": "Los Spyderinis",
      "type": "Secret",
      "income": "$425K/s",
      "income_value": 425000,
      "slug": "los-spyderinis",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-spyderinis.webp",
      "id": "a86d6c12-b271-4abe-a33e-dcce5a3b3067"
    },
    {
      "no": 617,
      "name": "Blackhole Goat",
      "type": "Secret",
      "income": "$400K/s",
      "income_value": 400000,
      "slug": "blackhole-goat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/blackhole-goat.png",
      "id": "fcb35d96-aca9-41bf-8698-e035f7649b5c"
    },
    {
      "no": 618,
      "name": "Chachechi",
      "type": "Secret",
      "income": "$400K/s",
      "income_value": 400000,
      "slug": "chachechi",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chachechi.png",
      "id": "2d3b3056-468d-4a8d-ae74-0d4c3c6f6ca4"
    },
    {
      "no": 619,
      "name": "Dul Dul Dul",
      "type": "Secret",
      "income": "$375K/s",
      "income_value": 375000,
      "slug": "dul-dul-dul",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dul-dul-dul.png",
      "id": "7c94fd2f-fcfd-4368-bead-af6bcfd3b9f6"
    },
    {
      "no": 620,
      "name": "Torrtuginni Dragonfrutini",
      "type": "Secret",
      "income": "$350K/s",
      "income_value": 350000,
      "slug": "torrtuginni-dragonfrutini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/torrtuginni-dragonfrutini.png",
      "id": "f1f0d86f-1ade-468b-85a0-6f92ec3fa456"
    },
    {
      "no": 621,
      "name": "Trenostruzzo Turbo 4000",
      "type": "Secret",
      "income": "$335K/s",
      "income_value": 335000,
      "slug": "trenostruzzo-turbo-4000",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/trenostruzzo-turbo-4000.png",
      "id": "b47aca3d-050b-46a0-98fe-ba16d5ac94a6"
    },
    {
      "no": 622,
      "name": "Bisonte Giuppitere",
      "type": "Secret",
      "income": "$325K/s",
      "income_value": 325000,
      "slug": "bisonte-giuppitere",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bisonte-giuppitere.png",
      "id": "ec693e82-3b5e-4160-a787-0a05ad0c6429"
    },
    {
      "no": 623,
      "name": "Karkerkar Kurkur",
      "type": "Secret",
      "income": "$325K/s",
      "income_value": 325000,
      "slug": "karkerkar-kurkur",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/karkerkar-kurkur.png",
      "id": "91a74d95-97cd-4c81-a397-2f5d42e346da"
    },
    {
      "no": 624,
      "name": "La Vacca Saturno Saturnita",
      "type": "Secret",
      "income": "$325K/s",
      "income_value": 325000,
      "slug": "la-vacca-saturno-saturnita",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/la-vacca-saturno-saturnita.png",
      "id": "a7998c94-d976-477d-ae66-7d0f574207d9"
    },
    {
      "no": 625,
      "name": "Los Matteos",
      "type": "Secret",
      "income": "$325K/s",
      "income_value": 325000,
      "slug": "los-matteos",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-matteos.webp",
      "id": "1fa1a569-a5fd-47f6-a227-cc4ca61b07b0"
    },
    {
      "no": 626,
      "name": "Sammyni Spyderini",
      "type": "Secret",
      "income": "$325K/s",
      "income_value": 325000,
      "slug": "sammyni-spyderini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/sammyni-spyderini.webp",
      "id": "7899478a-c669-46df-8f3c-2e035fd4b17f"
    },
    {
      "no": 627,
      "name": "Jackorilla",
      "type": "Secret",
      "income": "$315K/s",
      "income_value": 315000,
      "slug": "jackorilla",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/jackorilla.webp",
      "id": "5c18cba0-4553-4625-8247-edc184c43ed2"
    },
    {
      "no": 628,
      "name": "Guerriro Digitale",
      "type": "Secret",
      "income": "$550k/s",
      "income_value": 550,
      "slug": "guerriro-digitale",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/guerriro-digitale.png",
      "id": "02c3bff9-b8d7-49c5-8be0-c039fcbd9aa0"
    },
    {
      "no": 629,
      "name": "Aqua Dragon",
      "type": "Secret",
      "income": "$0/s",
      "income_value": 0,
      "slug": "aqua-dragon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/aqua-dragon.webp",
      "id": "5d7b37e7-dd6c-4031-b0f4-d16e5db4640e"
    },
    {
      "no": 630,
      "name": "Secret Lucky Block",
      "type": "Secret",
      "income": "$0/s/s",
      "income_value": 0,
      "slug": "secret-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/secret-lucky-block.png",
      "id": "9d9c76a6-4b8f-4782-b5d3-a3cfb823b043"
    },
    {
      "no": 631,
      "name": "Spyder Elephant",
      "type": "OG",
      "income": "$1B/s",
      "income_value": 1000000000,
      "slug": "spyder-elephant",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spyder-elephant.png",
      "id": "e87d40bf-d027-4f63-a296-a068e8bc74dd"
    },
    {
      "no": 632,
      "name": "Strawberry Elephant",
      "type": "OG",
      "income": "$750M/s",
      "income_value": 750000000,
      "slug": "strawberry-elephant",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/strawberry-elephant.png",
      "id": "52818aa4-cba0-4932-84ed-85fabbe5217d"
    },
    {
      "no": 633,
      "name": "Meowl",
      "type": "OG",
      "income": "$700M/s",
      "income_value": 700000000,
      "slug": "meowl",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/meowl.png",
      "id": "58102c12-f680-4274-b040-3c68598722ba"
    },
    {
      "no": 634,
      "name": "Headless Horseman",
      "type": "OG",
      "income": "$650M/s",
      "income_value": 650000000,
      "slug": "headless-horseman",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/headless-horseman.png",
      "id": "c26f7355-6ad1-4277-a2d1-026fffdadc54"
    },
    {
      "no": 635,
      "name": "John Pork",
      "type": "OG",
      "income": "$550M/s",
      "income_value": 550000000,
      "slug": "john-pork",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/john-pork.webp",
      "id": "8aa00413-721b-4a95-a8eb-0cb2c5378110"
    },
    {
      "no": 636,
      "name": "Skibidi Toilet",
      "type": "OG",
      "income": "$500M/s",
      "income_value": 500000000,
      "slug": "skibidi-toilet",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/skibidi-toilet.png",
      "id": "d4513c3f-62a0-4235-81ca-ad6f29e12798"
    },
    {
      "no": 637,
      "name": "Los Losers",
      "type": "Misc",
      "income": "$37.5M/s",
      "income_value": 37500000,
      "slug": "los-losers",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-losers.png",
      "id": "e57c86d9-f643-4fb2-bbe2-28a830147727"
    },
    {
      "no": 638,
      "name": "Chimpanzini Spiderini",
      "type": "Misc",
      "income": "$350K/s",
      "income_value": 350000,
      "slug": "chimpanzini-spiderini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chimpanzini-spiderini.png",
      "id": "db1beae6-acb3-4043-b8d1-4ada143134ba"
    },
    {
      "no": 639,
      "name": "Statutino Libertino",
      "type": "Misc",
      "income": "$75K/s",
      "income_value": 75000,
      "slug": "statutino-libertino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/statutino-libertino.png",
      "id": "bb82eecd-3290-46c9-86a4-09c7a476ff75"
    },
    {
      "no": 640,
      "name": "Gattatino Neonino",
      "type": "Misc",
      "income": "$35K/s",
      "income_value": 35000,
      "slug": "gattatino-neonino",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gattatino-neonino.png",
      "id": "7188477b-22fe-4f30-97a3-e06e055fe25d"
    },
    {
      "no": 641,
      "name": "Admin Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "admin-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/admin-lucky-block.png",
      "id": "51be1fa9-d7ca-4536-aec6-e943c37e61f9"
    },
    {
      "no": 642,
      "name": "Bearo Houso",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "bearo-houso",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bearo-houso.webp",
      "id": "363d732e-5809-44bf-b8e0-a05293113ad6"
    },
    {
      "no": 643,
      "name": "Bee Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "bee-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/bee-lucky-block.png",
      "id": "02fd8944-eee1-47a4-81af-02a91bf80caa"
    },
    {
      "no": 644,
      "name": "Chicleteira Boardeira",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "chicleteira-boardeira",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/chicleteira-boardeira.webp",
      "id": "8dab2068-bcbf-43c0-8623-e8ce75677f11"
    },
    {
      "no": 645,
      "name": "Cornetto Morsetto",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "cornetto-morsetto",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/cornetto-morsetto.webp",
      "id": "14ffdc0e-e3d7-4c2a-ad54-1c28b1ced7d5"
    },
    {
      "no": 646,
      "name": "Dragon Caylusini",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "dragon-caylusini",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/dragon-caylusini.webp",
      "id": "0455b803-56b3-40d3-a3c3-2a16f4775984"
    },
    {
      "no": 647,
      "name": "Festive Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "festive-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/festive-lucky-block.png",
      "id": "0eca6155-a09a-4134-9886-31ed57922449"
    },
    {
      "no": 648,
      "name": "Gold Elf",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "gold-elf",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/gold-elf.png",
      "id": "1defd37c-f7be-44d7-8c7c-09e28d954bbf"
    },
    {
      "no": 649,
      "name": "Heart Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "heart-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/heart-lucky-block.png",
      "id": "00245744-2dec-4bde-bb1c-d3ff8f171a4b"
    },
    {
      "no": 650,
      "name": "Ice Dragon",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "ice-dragon",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/ice-dragon.png",
      "id": "d5c3e6ba-3e7c-43a9-af38-db2dea294e04"
    },
    {
      "no": 651,
      "name": "Leprechaun Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "leprechaun-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/leprechaun-lucky-block.png",
      "id": "88577be2-aee5-44aa-bb61-860f946988aa"
    },
    {
      "no": 652,
      "name": "Los Lucky Blocks",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "los-lucky-blocks",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-lucky-blocks.webp",
      "id": "85d055fc-d2de-4962-baef-85b7869a90c5"
    },
    {
      "no": 653,
      "name": "Los Taco Blocks",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "los-taco-blocks",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/los-taco-blocks.webp",
      "id": "cd74a3c4-7c62-484b-89da-93efceff7a3b"
    },
    {
      "no": 654,
      "name": "Rhino Slido",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "rhino-slido",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/rhino-slido.webp",
      "id": "d87a9f70-51f4-434c-95d4-5750c59baa94"
    },
    {
      "no": 655,
      "name": "Skull Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "skull-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/skull-lucky-block.webp",
      "id": "7fd4f641-bbf6-48f3-bd0c-d8a73a171bd2"
    },
    {
      "no": 656,
      "name": "Smurf Cat",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "smurf-cat",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/smurf-cat.png",
      "id": "7f367433-4d65-41a1-92bb-f132022f696e"
    },
    {
      "no": 657,
      "name": "Spooky Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "spooky-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/spooky-lucky-block.webp",
      "id": "02f95a65-5769-40dd-a6a0-61ea7850de90"
    },
    {
      "no": 658,
      "name": "Star Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "star-lucky-block",
      "emoji": "🧠",
      "image_url": "https://static.wikia.nocookie.net/stealabr/images/8/8f/StarLuckyBlockLeakTransparent.png/revision/latest?cb=20261209001352",
      "id": "e30cff3f-2724-4f98-9d8c-69873828897b"
    },
    {
      "no": 659,
      "name": "Taco Lucky Block",
      "type": "Misc",
      "income": "$0/s",
      "income_value": 0,
      "slug": "taco-lucky-block",
      "emoji": "🧠",
      "image_url": "https://tgaylapgankrdavwpebz.supabase.co/storage/v1/object/public/game-images/brainrots/taco-lucky-block.png",
      "id": "c31354dc-2bb8-41e3-bb6f-a3e6d0db118a"
    }
  ]
}
]=]

local brainByLower = {}
local jsonReady = false

local function parseIncomeNumber(text)
    if type(text) ~= "string" then return 0 end
    local numStr, suffix = text:match("%$?([%d%.]+)%s*/?s?%s*([KMBTkmbt]?)")
    local n = tonumber(numStr) or 0
    local mult = {
        K = 1e3, k = 1e3,
        M = 1e6, m = 1e6,
        B = 1e9, b = 1e9,
        T = 1e12, t = 1e12,
    }
    return n * (mult[suffix] or 1)
end

local function loadEmbeddedJson()
    if jsonReady then return true end
    local ok, data = pcall(function()
        return HttpService:JSONDecode(RAW_JSON)
    end)
    if not ok or type(data) ~= "table" or type(data.brainrots) ~= "table" then
        warn("[AutoTrade] RAW_JSON decode lỗi.")
        return false
    end

    local rankByType = {}
    if type(data.meta) == "table" and type(data.meta.type_order) == "table" then
        for i, tName in ipairs(data.meta.type_order) do
            rankByType[string.lower(tostring(tName))] = i
        end
    end

    table.clear(brainByLower)
    for _, item in ipairs(data.brainrots) do
        if type(item) == "table" and type(item.name) == "string" then
            local typeStr = tostring(item.type or "Common")
            local incomeVal = tonumber(item.income_value)
            if not incomeVal then
                incomeVal = parseIncomeNumber(item.income)
            end
            brainByLower[string.lower(item.name)] = {
                name = item.name,
                type = typeStr,
                rank = rankByType[string.lower(typeStr)] or 0,
                income = incomeVal or 0,
            }
        end
    end

    jsonReady = true
    print(string.format("[AutoTrade] Đã nạp %d brainrots từ RAW_JSON.", #data.brainrots))
    return true
end

local function matchBrainMeta(rawText)
    if type(rawText) ~= "string" or rawText == "" then return nil end
    local low = string.lower(rawText)

    if brainByLower[low] then
        return brainByLower[low]
    end

    local best = nil
    for key, meta in pairs(brainByLower) do
        if #key >= 4 and string.find(low, key, 1, true) then
            if not best or #key > #string.lower(best.name) then
                best = meta
            end
        end
    end
    return best
end

local function sleep(t)
    task.wait(t or STEP_DELAY)
end

local function getText(obj)
    if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
        return obj.Text
    end
    return obj.Name
end

local function isVis(obj)
    local cur = obj
    while cur and cur ~= playerGui do
        if cur:IsA("GuiObject") and not cur.Visible then return false end
        if cur:IsA("ScreenGui") and not cur.Enabled then return false end
        cur = cur.Parent
    end
    return true
end

local function findBtn(kws)
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and isVis(obj) then
            local txt = string.lower(obj.Text)
            for _, kw in ipairs(kws) do
                if string.find(txt, kw, 1, true) then
                    local cur = obj
                    while cur and cur ~= playerGui do
                        if cur:IsA("GuiButton") then return cur end
                        cur = cur.Parent
                    end
                end
            end
        end
    end
end

local function getScreenSize()
    local cam = workspace.CurrentCamera
    if cam then return cam.ViewportSize end
    return Vector2.new(1920, 1080)
end

local function clickPos(x, y)
    local scr = getScreenSize()
    if x < 0 or y < 0 or x > scr.X or y > scr.Y then return end
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
    task.wait(0.08)
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
end

local function clickBtn(btn)
    if not btn then return end
    local p = btn.AbsolutePosition
    local s = btn.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    clickPos(p.X + s.X / 2, p.Y + s.Y / 2 + inset.Y)
end

-- ========== KIỂM TRA CARD ĐÃ ĐƯỢC CHỌN (VIỀN XANH) ==========
local function isGreenColor(c)
    return c and c.G > c.R + 0.12 and c.G > c.B + 0.08
end

local function isCardSelected(card)
    if not card then return false end
    if card:GetAttribute("Selected") == true then return true end
    if card:IsA("GuiObject") then
        if isGreenColor(card.BorderColor3) and card.BorderSizePixel > 0 then
            return true
        end
        if card.BackgroundTransparency < 0.85 and isGreenColor(card.BackgroundColor3) then
            return true
        end
    end
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("UIStroke") and d.Enabled and isGreenColor(d.Color) then
            return true
        end
        if d:IsA("GuiObject") and d.Name:lower():find("select") and d.Visible then
            return true
        end
    end
    return false
end

-- ========== SCROLLINGFRAME ==========
local function getOfferScrollFrame()
    local direct = playerGui:FindFirstChild("TradeLiveTrade")
    if direct then
        local sf = direct:FindFirstChild("TradeLiveTrade")
        sf = sf and sf:FindFirstChild("Your")
        sf = sf and sf:FindFirstChild("ScrollingFrame")
        if sf and sf:IsA("ScrollingFrame") then
            return sf
        end
    end

    local best, bestScore = nil, 0
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("ScrollingFrame") and isVis(obj) then
            local sz = obj.AbsoluteSize
            if sz.X > 100 and sz.Y > 100 then
                local count = 0
                for _, d in ipairs(obj:GetDescendants()) do
                    local t = getText(d)
                    if t and (string.find(t, "$") or string.find(string.lower(t), "/s", 1, true)) then
                        count += 1
                    end
                end
                if count > bestScore then
                    bestScore = count
                    best = obj
                end
            end
        end
    end
    return best
end

local function getMaxCanvasY(sf)
    local absCanvasY = sf.AbsoluteCanvasSize.Y
    if absCanvasY > 0 then
        return math.max(0, absCanvasY - sf.AbsoluteSize.Y)
    end
    local canvasH = sf.CanvasSize.Y.Scale * sf.AbsoluteSize.Y + sf.CanvasSize.Y.Offset
    return math.max(0, canvasH - sf.AbsoluteSize.Y)
end

local function forceCanvasY(sf, targetY, holdTime)
    if not sf or not sf.Parent then return end
    local maxY = getMaxCanvasY(sf)
    targetY = math.clamp(targetY, 0, maxY)

    sf.CanvasPosition = Vector2.new(sf.CanvasPosition.X, targetY)

    local conn
    local t0 = os.clock()
    holdTime = holdTime or 0.35
    conn = RunService.Heartbeat:Connect(function()
        if not sf or not sf.Parent or os.clock() - t0 > holdTime then
            if conn then conn:Disconnect() end
            return
        end
        if math.abs(sf.CanvasPosition.Y - targetY) > 2 then
            sf.CanvasPosition = Vector2.new(sf.CanvasPosition.X, targetY)
        end
    end)

    task.wait(holdTime + 0.05)
    if conn and conn.Connected then conn:Disconnect() end
end

local function resolveCardClickable(obj, root)
    local cur = obj
    while cur and cur ~= root do
        if cur:IsA("ImageButton") or cur:IsA("GuiButton") then
            return cur
        end
        if cur.Name == "Spacer" and cur:IsA("GuiObject") then
            return cur
        end
        cur = cur.Parent
    end
    return obj
end

local function extractCardIncomeFallback(card)
    local best = 0
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") then
            local v = parseIncomeNumber(d.Text)
            if v > best then best = v end
        end
    end
    return best
end

local function collectCandidatesInFrame(sf, candidatesByCard)
    for _, obj in ipairs(sf:GetDescendants()) do
        if isVis(obj) and (obj:IsA("TextLabel") or obj:IsA("TextButton")) then
            local txt = obj.Text
            local card = resolveCardClickable(obj, sf)
            local meta = matchBrainMeta(txt)
            local uiIncome = extractCardIncomeFallback(card)
            if meta or uiIncome > 0 then
                local rank = meta and meta.rank or 0
                local income = (meta and meta.income > 0) and meta.income or uiIncome
                local prev = candidatesByCard[card]
                if not prev or rank > prev.rank or (rank == prev.rank and income > prev.income) then
                    candidatesByCard[card] = {
                        card = card,
                        name = meta and meta.name or txt,
                        type = meta and meta.type or "UI",
                        rank = rank,
                        income = income,
                    }
                end
            end
        end
    end
end

local function isCardVisibleInFrame(card, sf)
    if not sf then return true end
    local fp = sf.AbsolutePosition
    local fs = sf.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    local p = card.AbsolutePosition
    local s = card.AbsoluteSize
    local cx = p.X + s.X / 2
    local cy = p.Y + s.Y / 2 + inset.Y
    return cx >= fp.X and cx <= fp.X + fs.X
       and cy >= fp.Y + inset.Y and cy <= fp.Y + fs.Y + inset.Y
end

-- ========== CHỌN TOP 5 (TYPE -> INCOME) ==========
local function selectTopPetsWithScroll(maxCount)
    maxCount = maxCount or MAX_PETS_TO_PICK
    local sf = getOfferScrollFrame()
    if not sf then
        warn("[AutoTrade] Không tìm thấy ScrollingFrame.")
        return 0
    end

    loadEmbeddedJson()

    local candidatesByCard = {}
    forceCanvasY(sf, 0, 0.35)

    local lastY = -1
    local stuck = 0
    for _ = 1, 35 do
        collectCandidatesInFrame(sf, candidatesByCard)
        local curY = sf.CanvasPosition.Y
        local maxY = getMaxCanvasY(sf)
        if curY >= maxY - 2 then break end

        forceCanvasY(sf, math.min(maxY, curY + sf.AbsoluteSize.Y * 1.0), 0.3)
        if math.abs(sf.CanvasPosition.Y - lastY) < 2 then
            stuck += 1
            if stuck >= 3 then break end
        else
            stuck = 0
        end
        lastY = sf.CanvasPosition.Y
    end

    local alreadyGreen = 0
    local pool = {}
    for card, item in pairs(candidatesByCard) do
        if isCardSelected(card) then
            alreadyGreen += 1
        else
            table.insert(pool, item)
        end
    end

    table.sort(pool, function(a, b)
        if a.rank ~= b.rank then return a.rank > b.rank end
        if a.income ~= b.income then return a.income > b.income end
        return a.name < b.name
    end)

    local pickedCount = math.min(maxCount, alreadyGreen)
    if pickedCount >= maxCount then return pickedCount end

    local targets = {}
    for _, item in ipairs(pool) do
        table.insert(targets, item)
        if #targets + pickedCount >= maxCount then break end
    end
    if #targets == 0 then return pickedCount end

    forceCanvasY(sf, 0, 0.35)
    local pickedSet = {}

    for _ = 1, 40 do
        if pickedCount >= maxCount then break end
        for _, item in ipairs(targets) do
            if pickedCount >= maxCount then break end
            if not pickedSet[item.card] and item.card.Parent and isCardVisibleInFrame(item.card, sf) then
                if not isCardSelected(item.card) then
                    local curY = sf.CanvasPosition.Y
                    local p = item.card.AbsolutePosition
                    local s = item.card.AbsoluteSize
                    local inset = GuiService:GetGuiInset()
                    clickPos(p.X + s.X / 2, p.Y + s.Y / 2 + inset.Y)

                    pickedCount += 1
                    print(string.format("[AutoTrade] #%d %s (%s | $%.1f/s)", pickedCount, item.name, item.type, item.income))

                    if math.abs(sf.CanvasPosition.Y - curY) > 15 then
                        forceCanvasY(sf, curY, 0.3)
                    end
                    task.wait(PET_PICK_DELAY)
                end
                pickedSet[item.card] = true
            end
        end

        if pickedCount >= maxCount then break end
        local curY = sf.CanvasPosition.Y
        local maxY = getMaxCanvasY(sf)
        if curY >= maxY - 2 then break end
        forceCanvasY(sf, math.min(maxY, curY + sf.AbsoluteSize.Y * 0.9), 0.3)
    end

    return pickedCount
end

local function isReadyButtonGreen()
    local readyBtn = findBtn({"sẵn sàng", "ready"})
    if not readyBtn then return false end
    local bg = readyBtn.BackgroundColor3
    return (bg.G > bg.R + 0.15 and bg.G > bg.B + 0.1), readyBtn
end

local function startTrade()
    local tradeBtn = findBtn({"trao đổi", "trade"})
    if not tradeBtn then return end
    clickBtn(tradeBtn)
    sleep()

    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextBox") and isVis(obj) then
            obj:CaptureFocus()
            sleep()
            obj.Text = targetName
            sleep()
            obj:ReleaseFocus(true)
            break
        end
    end
    sleep()

    for _ = 1, 30 do
        local found = false
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and isVis(obj) then
                if string.find(string.lower(obj.Text), string.lower(targetName), 1, true) then
                    found = true
                    break
                end
            end
        end
        if found then
            local sendBtn = findBtn({"gửi", "send"})
            if sendBtn then
                clickBtn(sendBtn)
                break
            end
        end
        sleep()
    end

    for _ = 1, 60 do
        if findBtn({"your offer", "sẵn sàng", "ready"}) then break end
        sleep(0.3)
    end
    sleep(0.5)

    local ok, picked = pcall(selectTopPetsWithScroll, MAX_PETS_TO_PICK)
    print("[AutoTrade] Đã chọn:", ok and picked or 0)
    sleep(0.4)

    local lastReady, lastAccept = 0, 0
    local deadline = os.clock() + 90
    while os.clock() < deadline do
        local accept = findBtn({"chấp nhận", "accept"})
        if accept then
            if os.clock() - lastAccept >= STEP_DELAY then
                clickBtn(accept)
                lastAccept = os.clock()
            end
        else
            local green, readyBtn = isReadyButtonGreen()
            if green then
                if os.clock() - lastReady >= STEP_DELAY then
                    clickBtn(readyBtn)
                    print("[AutoTrade] SẴN SÀNG đã xanh → bấm.")
                    lastReady = os.clock()
                end
            end
        end
        task.wait(0.15)
    end
end

local sg = Instance.new("ScreenGui")
sg.Name = "PetMenu"
sg.ResetOnSpawn = false
sg.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 96)
frame.Position = UDim2.new(0, 20, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame.Parent = sg

local infoLbl = Instance.new("TextLabel")
infoLbl.Size = UDim2.new(1, -16, 0, 32)
infoLbl.Position = UDim2.new(0, 8, 0, 8)
infoLbl.BackgroundTransparency = 1
infoLbl.Text = "Auto Top 5 (RAW JSON)"
infoLbl.TextColor3 = Color3.fromRGB(220, 245, 255)
infoLbl.Font = Enum.Font.GothamBold
infoLbl.Parent = frame

local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(1, -20, 0, 36)
startBtn.Position = UDim2.new(0, 10, 1, -46)
startBtn.BackgroundColor3 = Color3.fromRGB(40, 180, 90)
startBtn.Text = "BẮT ĐẦU"
startBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
startBtn.Font = Enum.Font.GothamBold
startBtn.Parent = frame

startBtn.MouseButton1Click:Connect(function()
    sg:Destroy()
    task.spawn(startTrade)
end)
