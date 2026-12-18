---
id: nta3d-d7378939-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  name: "NTA3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd7378939089abd6656d3f523bf55edcd2213332c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 20630
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change."
evidence_level: onchain
checks:
- id: gate
  source: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  file: "NTA3D.sol"
  line: 152
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  file: "NTA3D.sol"
  line: 153
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  file: "NTA3D.sol"
  lines:
  - 385
  - 387
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  file: "NTA3D.sol"
  line: 404
  has: "pIDPlayer[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  data: "0x3ccfd60b"
  from: "0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3"
  is: 10
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  fn: "pIDxAddr(address)(uint256)"
  args:
  - "0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3"
  is: 9
  says: "the address is player 9 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xd7378939089abd6656d3f523bf55edcd2213332c"
  fn: "getPlayerVaults()(uint256,uint256,uint256,uint256,uint256)"
  from: "0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3"
  is:
  - 66302490000020970
  - 0
  - 0
  - 0
  - 565000000000000
  says: "player 9 has 0.0669 ETH of winnings, dividends, inviter rewards and team pots to withdraw"
  for:
  - evidence-2
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

NTA3D is a FoMo3D-style game that keeps players' winnings, dividends, inviter rewards and team pots and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xd7378939089abd6656d3f523bf55edcd2213332c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 9](https://etherscan.io/address/0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3#code), holding 0.0669 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (lines 385-387) carries isHuman, which reads extcodesize of the caller (lines 152-153) and reverts with "sorry humans only" unless it is zero. withdraw is the only function that sends a player's vaults out: it pays the player's own address (lines 404). A player's address is set once when it first registers in the game. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 9 (0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3), which has no code and has sent 10 transactions, it succeeds. The player's vaults: 0.0669 ETH. Value read: $20,630.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
