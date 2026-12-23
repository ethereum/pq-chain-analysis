---
id: contract-b05d588c-withdraw-needs-no-code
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
  address: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb05d588c4852a9cb467cf9eded1f10130d48fad6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 849
  whose: mixed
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
  claims: "443cd492c04315d6d495a4298e10f6c2e99d8fc8ab98ac5487a64e0e767e923e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "b39ef44ae59762072ba7f3159fa512dcbeacd268c244daf42ab23fdc9571ce5b"
related:
- contract-342fb83e-withdraw-needs-no-code
checks:
- id: "name"
  call: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
  fn: "name()(string)"
  is: "FoMoKiller Soon"
  says: "the contract answers the name FoMoKiller Soon"
  for:
  - "notes"
- id: "gate-reason"
  bytecode: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "withdraw-selector"
  bytecode: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "player-vaults"
  call: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 46925719979005286
  - 0
  says: "player 1 has 0.0469 ETH in its vaults"
  for:
  - "evidence-2"
  - "notes"
- id: "caller-without-code"
  call: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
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
  call: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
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
  call: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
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
  bytecode: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
  has: "5b50803b80156116b157"
  says: "the withdraw path reads the caller's code size and jumps on whether it is zero"
  for:
  - "what"
  - "evidence-1"
- id: "player-id"
  call: "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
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
  - "0xb05d588c4852a9cb467cf9eded1f10130d48fad6"
  is: 542912126410138610
  says: "the contract holds 0.5429 ETH"
  for:
  - "notes"
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b60bd606051116100b0577f630664340000000000000000000000000000000000000000000000000000000061010052606051610104526000610200526000610220526000610240526060610200602461010073b05d588c4852a9cb467cf9eded1f10130d48fad65afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000078872dd5c4e9983'
  says: 'a loop over all 189 player ids: 2 have vaults, 0.5428 ETH in all'
  for:
  - whose
  - notes
- id: operator-1
  call: '0xb05d588c4852a9cb467cf9eded1f10130d48fad6'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a6b6b1962d95660000000000000000000000000000000000000000000000000000000000000000'
  says: player 1 is 0xa78cd12e, whose vaults add up to 0.0469 ETH
  for:
  - whose
  - notes
- id: operator-1-code
  bytecode: '0xb05d588c4852a9cb467cf9eded1f10130d48fad6'
  has: a78cd12e5f2daf88023f0bfe119eac8b3f3dbc93
  says: the game's running code names 0xa78cd12e
  for:
  - whose
  - notes
---


## What happens

FoMoKiller Soon is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0xb05d588c4852a9cb467cf9eded1f10130d48fad6#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xa78cd12e5f2daf88023f0bfe119eac8b3f3dbc93) succeeds with 0.0469 ETH in its vault; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero. It then pays the caller's stored player vaults and zeroes them. The other ETH sends pay the PlayerBook and the game's fee addresses, not a player's vaults. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from player 1 (no code, 337 transactions) it succeeds; with a state override that gives player 1 one byte of code it reverts with the same reason. getPlayerVaults(1) gives 0.0469 ETH. The contract holds 0.5429 ETH.
- Whose: the operator's own accounts, named in the game's code: player 1 (0xa78cd12e, 0.0469 ETH). Together 0.0469 ETH, 8.6% of the 0.5429 ETH held, so mixed. All 189 player ids were read.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): code-size, player-id and balance checks added; wrong scan count dropped; related to the 342fb83e card.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 2 players owed 0.54281005 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
