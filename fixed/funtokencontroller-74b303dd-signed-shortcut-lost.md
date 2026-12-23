---
id: funtokencontroller-74b303dd-signed-shortcut-lost
format: 2
title: FunFair channel parties whose accounts take real code can no longer co-sign
status: confirmed
severity: INFORMATIONAL
justification: Only a party that moves its account to real code loses its co-signature; it can still open channels
  by sending itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  name: FUNTokenController
  project: funfair
  code: verified
  code_url: https://etherscan.io/address/0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41211648c51acb9a5f39a93c657e894a0bdb88e4'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 39482
impact: liveness
action: Before moving a player or house account to real code, open channels by sending from that account; its signatures
  stop counting.
evidence_level: source
checks:
- id: sender-participant
  source: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  file: FUNTokenController.sol
  lines:
  - 134
  - 135
  has: == msg.sender), "Message not sent by a participant");
  says: the sender must be the player or the house named in the channel data
  for:
  - action
  - evidence-1
  - justification
  - what
- id: house-sig
  source: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  file: FUNTokenController.sol
  line: 147
  has: require(ecrecover(dataHash, counterpartySigV, counterpartySigR, counterpartySigS) == address(inputData[OPEN_CHANNEL_DATA_INDEX_HOUSE_ADDRESS]),
    "House signature not valid");
  says: when the player sends, the house's ECDSA signature must recover the house address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: player-sig
  source: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  file: FUNTokenController.sol
  line: 150
  has: == address(inputData[OPEN_CHANNEL_DATA_INDEX_PLAYER_ADDRESS]), "Player signature not valid");
  says: when the house sends, the player's ECDSA signature must recover the player address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move-stakes
  source: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  file: FUNTokenController.sol
  lines:
  - 163
  - 164
  has: '"House token transfer failed");'
  says: opening moves the player's stake and the house's stake into the channel contract
  for:
  - whose
- id: token-name
  call: '0x419d0d8bdd9af5e606ae2232ed285aff190e711b'
  fn: name()(string)
  is: FunFair
  says: the token this controller serves is named FunFair on chain
  for:
  - project
  - what
- id: controller-slot
  storage: '0x419d0d8bdd9af5e606ae2232ed285aff190e711b'
  slot: '0x5'
  is: '0x00000000000000000000000074b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  says: the FunFair token stores this address as its controller
  for:
  - project
  - what
- id: example-tx
  tx: '0x753084778b13e5f2dcaac5553afd8e204cc58663d94af8fc538b194fcbbd07b9'
  to: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  ok: true
  says: a player opened a channel through this contract with the house's signature
  for:
  - notes
- id: permitted
  call: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  fn: permittedFateChannelContracts(address)(bool)
  args:
  - '0xd183ec9117a8363429b08ae702805538e2918563'
  is: true
  says: the channel contract of that opening is still permitted at the block
  for:
  - notes
- id: last-open-tx
  tx: '0xd767d2a05a05d9e8532d92c3e19a2283537fb23d03d767e2c7a96bad94eb2357'
  to: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  ok: true
  says: a channel opening through this contract at block 12,016,476 (2021-03-11)
  for:
  - evidence-2
- id: last-open
  logs: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  topic: '0xec127d68c166bfdb5995a8e6a360abe558ac3de58d7d398e223d57912391d536'
  from: 12016000
  to: 12016999
  count: 1
  says: one channel opened in this window, at block 12,016,476
  for:
  - evidence-2
- id: none-mid
  logs: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  topic: '0xec127d68c166bfdb5995a8e6a360abe558ac3de58d7d398e223d57912391d536'
  from: 24700000
  to: 24700999
  count: 0
  says: no channel opened in this sampled 2026 window
  for:
  - evidence-2
- id: none-late
  logs: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  topic: '0xec127d68c166bfdb5995a8e6a360abe558ac3de58d7d398e223d57912391d536'
  from: 25600000
  to: 25600999
  count: 0
  says: no channel opened in this sampled 2026 window
  for:
  - evidence-2
- id: none-recent
  logs: '0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8'
  topic: '0xec127d68c166bfdb5995a8e6a360abe558ac3de58d7d398e223d57912391d536'
  from: 26438000
  to: 26438999
  count: 0
  says: no channel opened in the last 1,000 blocks to the pinned block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74b303dd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: channel opening has looked dormant since 2021-03-11 (last FateChannelOpened at block
    12,016,476, none in sampled windows to the pinned block); the card must state that dormancy, and that the owner
    can still permit channel contracts, instead of implying a live flow beside 39,482 calls that are not openings
    (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. openFateChannel lets either named party send and recovers
    only the other party''s ECDSA signature, with no ERC-1271 path, so a party that moves its account to code loses
    only its co-signature and can still open by sending; the old LOW becomes an INFORMATIONAL migration notice.
    The refuter objected that the card implied a live flow; I added log checks showing the last traced opening in
    March 2021 and none in sampled 2026 windows, and replaced the second Evidence bullet with that opening.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: all checks ok: FUNTokenController.sol:134-150 gates opening on the counterparty's ecrecover while the participant's direct self-send survives, PQ-19 as defined; logs show dormant, not closed"
  claims: "edda86be7410546567bba893c5e15c761f0154df215410659369ac47d1604463"
related: []
---

## What happens

FunFair's token controller opens a game channel when one party sends the call and the other party's ECDSA signature recovers its address. A party whose account takes real code can no longer co-sign; an EIP-7702 delegation keeps working, and it can still open channels by sending the call itself.

## Evidence

- [openFateChannel](https://etherscan.io/address/0x74b303dd79bbf44d23d60891bdd0f31df87bc7b8#code) requires the sender to be the player or the house and checks the other one's signature with ecrecover.
- [The last channel opening the study traced](https://etherscan.io/tx/0xd767d2a05a05d9e8532d92c3e19a2283537fb23d03d767e2c7a96bad94eb2357) was in March 2021; sampled 2026 windows show none.

## Reviewer notes

### Mechanism

openFateChannel (FUNTokenController.sol, lines 119-185) marks the channel ID used, requires the channel contract to be permitted, and requires msg.sender to be the player or the house named in inputData (lines 134-135). It hashes inputData and, when the player sends, requires ecrecover to return the house address (line 147); when the house sends, the player address (line 150). It then requires the house token holder to have delegated to the house (setDelegation, a direct call, line 105), moves both stakes into the channel contract through the ledger (lines 163-164) and starts the channel. A party with real code still passes as msg.sender, so the act stays open to it by a direct call with the other party's signature; only its own signature, submitted by the other party, stops counting. If both parties take real code, neither can open a channel with the other. The token 0x419d...711b (name FunFair) stores this address as its controller (slot 5), and the permitted channel contract 0xd183...8563 of a 2020 opening is still permitted at the block. Channel opening looks dormant: the study's last traced opening is at block 12,016,476 (2021-03-11), and sampled 1,000-block windows at 24,700,000, 25,600,000 and the last 1,000 blocks to the pinned block hold none; the contract's 90-day calls are other functions. The owner can still permit channel contracts, and the 2020 opening's channel contract 0xd183...8563 is still permitted, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a party with code: openFateChannel has none (lines 146-155).
- Ruled out: a signature another party already acted on: the stakes move only in the same call that checks the signature (lines 147-164), so nothing is relied on before the check; this is not a rechecked signature.
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards all gas, and the scan reports no gas constant.
- Ruled out: an unused address: the FUN token names this address its controller at the block, and a channel contract is still permitted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
