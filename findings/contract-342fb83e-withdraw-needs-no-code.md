---
id: contract-342fb83e-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw their balance"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 421
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gate shown by caller-with-code and caller-code-override; the code's other ETH sends go to the PlayerBook and the slot-0x0d fee address; no admin payout selector exists."
  claims: "16e58cd7c9c082d2be80fc4e23cd69376ca9dc7855ae6c90bcd4672b1c0ec1bc"
related:
- contract-b05d588c-withdraw-needs-no-code
checks:
- id: "name"
  call: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  fn: "name()(string)"
  is: "FoMoKiller Soon"
  says: "the contract answers the name FoMoKiller Soon"
  for:
  - "notes"
- id: "gate-reason"
  bytecode: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "withdraw-selector"
  bytecode: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "player-vaults"
  call: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 237555772766
  - 0
  says: "player 1 has 0.000000237 ETH in its vaults"
  for:
  - "evidence-2"
  - "notes"
- id: "caller-without-code"
  call: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  data: "0x3ccfd60b"
  from: "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  is: "0x"
  says: "withdraw called from player 1, which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  is: "empty"
  says: "player 1 has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  is: 337
  says: "player 1's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "weth-code"
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - "evidence-2"
- id: "caller-code-override"
  call: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  data: "0x3ccfd60b"
  from: "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  override:
    "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "code-size"
  bytecode: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  has: "5b50803b80156116b157"
  says: "the withdraw path reads the caller's code size and jumps on whether it is zero"
  for:
  - "what"
  - "evidence-1"
- id: "player-id"
  call: "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - "evidence-2"
  - "notes"
- id: "contract-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e"
  is: 269399948529007903
  says: "the contract holds 0.2694 ETH"
  for:
  - "notes"
---


## What happens

FoMoKiller Soon is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0x342fb83e089e3e04ba4dc4e21c21ec44a9ec0c8e#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93) succeeds with 0.000000237 ETH in its vault; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero. It then pays the caller's stored player vaults and zeroes them. The other ETH sends pay the PlayerBook and the game's fee addresses, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 1 (no code, 337 transactions) it succeeds; with a state override that gives player 1 one byte of code it reverts with the same reason. getPlayerVaults(1) gives 0.000000237 ETH. The contract holds 0.2694 ETH.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): code-size, player-id and balance checks added; wrong scan count dropped; related to the b05d588c card.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 15 players owed 1441.89379344 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
