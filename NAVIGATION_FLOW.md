# BaridiMob - Structure de Navigation

## 🗺️ Flow Chart de Navigation

```
┌─────────────────────────────────────────────────────────────────┐
│                                                                 │
│                      APPLICATION START                          │
│                                                                 │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
                   ┌─────────────────┐
                   │                 │
                   │  LOGIN SCREEN   │
                   │                 │
                   │  • Identifiant  │
                   │  • PIN (4)      │
                   │  • Se Connecter │
                   │                 │
                   └────────┬────────┘
                            │
                            │ [Login Success]
                            │
                            ▼
          ┌─────────────────────────────────────┐
          │                                     │
          │       DASHBOARD SCREEN              │
          │                                     │
          │  Header:                            │
          │  • Nom utilisateur                  │
          │  • CCP masqué                       │
          │                                     │
          │  Balance Card:                      │
          │  • Solde (avec toggle 👁️)          │
          │                                     │
          │  Services Grid (2x4):               │
          │  ┌────────┬────────┐                │
          │  │ Consul │ Virem  │                │
          │  │ Compte │ ments  │ ✅            │
          │  ├────────┼────────┤                │
          │  │ Bloc/  │ Mini   │                │
          │  │ Débloc │ Relevé │ ✅            │
          │  ├────────┼────────┤                │
          │  │ Paiem  │ Recha  │                │
          │  │ ents   │ rges   │                │
          │  ├────────┼────────┤                │
          │  │ Retrait│ Géo    │                │
          │  │ Sans C │ Local  │                │
          │  └────────┴────────┘                │
          │                                     │
          └──┬──────────┬────────┬──────────┬───┘
             │          │        │          │
             │          │        │          │
   ┌─────────▼─┐  ┌────▼───┐ ┌──▼─────┐ ┌─▼────────┐
   │           │  │        │ │        │ │          │
   │  HOME     │  │ NOTIF  │ │ TRANS  │ │ PROFILE  │
   │  (Actif)  │  │        │ │        │ │          │
   │           │  │        │ │        │ │          │
   └───────────┘  └────────┘ └────┬───┘ └────┬─────┘
                                   │          │
                     ┌─────────────┘          │
                     │                        │
                     ▼                        ▼
         ┌───────────────────┐    ┌──────────────────┐
         │                   │    │                  │
         │ HISTORIQUE SCREEN │    │ SETTINGS SCREEN  │
         │                   │    │                  │
         │ • Filtres         │    │ Sécurité:        │
         │   - Toutes        │    │ • Changer PIN    │
         │   - Débits        │    │ • Appareils      │
         │   - Crédits       │    │                  │
         │                   │    │ Général:         │
         │ • Statistiques    │    │ • Langue         │
         │   - Total Débits  │    │                  │
         │   - Total Crédits │    │ Légal:           │
         │                   │    │ • CGU            │
         │ • Liste 10 items  │    │ • Confidentialité│
         │                   │    │                  │
         │                   │    │ • Déconnexion ❌ │
         │                   │    │                  │
         └───────────────────┘    └────────┬─────────┘
                                           │
                                           │ [Logout]
                                           │
                                           ▼
                                  ┌────────────────┐
                                  │                │
                                  │ LOGIN SCREEN   │
                                  │  (Retour)      │
                                  │                │
                                  └────────────────┘
```

## 📱 Bottom Navigation Bar

```
┌──────────────────────────────────────────────────────┐
│                                                      │
│              [Content Area]                          │
│                                                      │
├──────────┬───────────┬───────────┬──────────────────┤
│          │           │           │                  │
│  🏠      │  🔔       │  📄       │  👤              │
│  Accueil │  Notifs   │  Trans    │  Profil          │
│  (Jaune) │           │           │                  │
└──────────┴───────────┴───────────┴──────────────────┘
```

## 🔀 Navigation depuis Dashboard

### 1️⃣ Virements Flow

```
Dashboard
   │
   │ [Tap: Virements]
   │
   ▼
┌──────────────────────────┐
│  VIREMENTS SCREEN        │
│                          │
│  Bénéficiaires:          │
│  ┌───┐ ┌───┐ ┌───┐      │
│  │ A │ │ F │ │ K │      │
│  └───┘ └───┘ └───┘      │
│                          │
│  Formulaire:             │
│  • CCP/RIP (20)          │
│  • Montant (DZD)         │
│  • Motif (opt)           │
│                          │
│  [Valider]               │
│                          │
└────────┬─────────────────┘
         │
         │ [Tap: Valider]
         │
         ▼
┌──────────────────────────┐
│  CONFIRMATION MODAL      │
│                          │
│  Résumé:                 │
│  • Bénéficiaire: XXX     │
│  • Montant: XXX DZD      │
│  • Motif: XXX            │
│                          │
│  Entrez PIN App:         │
│  [____]                  │
│                          │
│  [Annuler] [Confirmer]   │
│                          │
└────────┬─────────────────┘
         │
         │ [PIN Valid]
         │
         ▼
┌──────────────────────────┐
│  SUCCESS MODAL           │
│                          │
│      ✅                  │
│  Virement Réussi         │
│                          │
│  Votre virement a été    │
│  effectué avec succès    │
│                          │
│        [OK]              │
│                          │
└────────┬─────────────────┘
         │
         │ [Tap: OK]
         │
         ▼
     Dashboard
```

### 2️⃣ Historique Flow

```
Dashboard
   │
   │ [Tap: Mini Relevé]
   │  OU
   │ [Tap: Bottom Nav > Transactions]
   │
   ▼
┌──────────────────────────┐
│  HISTORIQUE SCREEN       │
│                          │
│  Filtres:                │
│  [Toutes][Débits][Crédits]│
│                          │
│  Stats:                  │
│  ┌─────────┬──────────┐  │
│  │ Débits  │ Crédits  │  │
│  │ 🔴 XXX  │ 🟢 XXX   │  │
│  └─────────┴──────────┘  │
│                          │
│  Transactions:           │
│  ┌────────────────────┐  │
│  │ 📄 Virement        │  │
│  │ 01/11 à 14:30      │  │
│  │         -5000 DZD ❌│  │
│  └────────────────────┘  │
│  ┌────────────────────┐  │
│  │ 📱 Recharge        │  │
│  │ 31/10 à 09:15      │  │
│  │         -1000 DZD ❌│  │
│  └────────────────────┘  │
│  ...                     │
│                          │
└──────────────────────────┘
```

### 3️⃣ Settings Flow

```
Dashboard
   │
   │ [Tap: Bottom Nav > Profil]
   │
   ▼
┌──────────────────────────┐
│  SETTINGS SCREEN         │
│                          │
│  Sécurité                │
│  • 🔒 Changer PIN ────┐  │
│  • 📱 Appareils ──────┐│  │
│                       ││  │
│  Général              ││  │
│  • 🌐 Langue          ││  │
│                       ││  │
│  Légal                ││  │
│  • 📄 CGU             ││  │
│  • 🔒 Confidentialité ││  │
│                       ││  │
│  [Déconnexion] ───────┼┼─┐│
│                       │││││
└───────────────────────┼┼─┼┘
                        │││││
         ┌──────────────┘││││
         │               │││
         ▼               ││▼
┌──────────────┐    ┌────┼────────────┐
│ CHANGE PIN   │    │ DEV│ICE MGMT    │
│              │    │    │            │
│ Ancien: [__] │    │ ┌──┼──────────┐ │
│ Nouveau:[__] │    │ │  │Samsung   │ │
│ Confirm:[__] │    │ │  │(Actuel)  │ │
│              │    │ └──┼──────────┘ │
│ [Enregistrer]│    │ ┌──▼──────────┐ │
│              │    │ │ iPhone      │ │
└──────────────┘    │ │[Déconnecter]│ │
                    │ └─────────────┘ │
                    └─────────────────┘
                              │
                              │
                    ┌─────────▼────────┐
                    │ LOGOUT CONFIRM   │
                    │                  │
                    │ Déconnexion?     │
                    │                  │
                    │ [Non] [Oui]      │
                    └────────┬─────────┘
                             │
                             │ [Oui]
                             │
                             ▼
                    ┌────────────────┐
                    │  LOGIN SCREEN  │
                    └────────────────┘
```

## 🎨 États de l'Interface

### Loading State
```
┌────────────────────┐
│                    │
│        ⏳          │
│   Chargement...    │
│                    │
└────────────────────┘
```

### Success State
```
┌────────────────────┐
│                    │
│        ✅          │
│   Succès!          │
│                    │
└────────────────────┘
```

### Error State
```
┌────────────────────┐
│                    │
│        ❌          │
│   Erreur           │
│   [Message]        │
│                    │
└────────────────────┘
```

### Empty State
```
┌────────────────────┐
│                    │
│        📭          │
│   Aucun élément    │
│                    │
└────────────────────┘
```

## 🔐 Écrans de Sécurité

### PIN Request Modal
```
┌──────────────────────────┐
│  Confirmation            │
│                          │
│  Entrez votre PIN        │
│  Application:            │
│                          │
│     [____]               │
│                          │
│  [Annuler] [Confirmer]   │
└──────────────────────────┘
```

### Biometric Prompt (Future)
```
┌──────────────────────────┐
│  Authentification        │
│                          │
│        👆                │
│                          │
│  Placez votre doigt      │
│  sur le capteur          │
│                          │
│  [Utiliser PIN]          │
└──────────────────────────┘
```

## 📊 Gestion d'État par Écran

| Écran        | setState | Controllers | Navigation | API Calls |
|--------------|----------|-------------|------------|-----------|
| Login        | ✅       | 2           | Push       | ✅        |
| Dashboard    | ✅       | -           | Replace    | ✅        |
| Virements    | ✅       | 3           | Push/Pop   | ✅        |
| Historique   | ✅       | -           | -          | ✅        |
| Settings     | ✅       | -           | Push       | -         |

## 🎯 Points d'Entrée Navigation

1. **Login → Dashboard**
   - Navigation: `pushReplacement`
   - Condition: Login valide
   - État: Reset stack

2. **Dashboard → Services**
   - Navigation: `push`
   - Condition: Service actif
   - État: Preserve stack

3. **Bottom Nav → Screens**
   - Navigation: Content swap
   - Condition: None
   - État: Preserve tabs

4. **Settings → Login**
   - Navigation: `pushAndRemoveUntil`
   - Condition: Logout confirmed
   - État: Clear stack

## 🔄 Cycle de Vie Navigation

```
App Start
   │
   ▼
Login Screen (Initial Route)
   │
   ├─[Success]─► Dashboard ──┐
   │                         │
   ├─[Adhesion]─► (Future)   │
   │                         │
   └─[Forgot]──► (Future)    │
                             │
                             │
         ┌───────────────────┘
         │
         ▼
    Dashboard ◄──────────────┐
         │                   │
         ├─► Services ───────┤
         │                   │
         ├─► Historique ─────┤
         │                   │
         └─► Settings ────► Logout ──► Login
```

## ✅ Navigation Checklist

- ✅ Back button fonctionnel (Android)
- ✅ Swipe back (iOS)
- ✅ Bottom nav persistence
- ✅ Stack management
- ✅ Route transitions
- ✅ Safe areas
- ✅ Keyboard handling
- ✅ Modal dismissal

---

**Navigation complète et intuitive implémentée! 🎯**

