---
id: nta3d-d7378939-withdraw-needs-no-code
format: 2
title: Players whose account takes code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then withdraw, the only payout of its vaults, refuses
  it.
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
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before their accounts take code.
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
  says: "player 9 has 0.0669 ETH in its five vaults to withdraw"
  for:
  - evidence-2
  - notes
- id: vaults
  source: '0xd7378939089abd6656d3f523bf55edcd2213332c'
  file: NTA3D.sol
  line: 1009
  has: uint256 earnings = (pIDPlayer[_pID].win).add(pIDPlayer[_pID].gen).add(pIDPlayer[_pID].inv).add(pIDPlayer[_pID].tim).add(pIDPlayer[_pID].crd);
  says: withdraw pays the sum of the player's own vaults
  for:
  - what
  - whose
  - notes
- id: addr-new
  source: '0xd7378939089abd6656d3f523bf55edcd2213332c'
  file: NTA3D.sol
  line: 617
  has: pIDPlayer[pID].addr = msg.sender;
  says: the game writes a player's address when a new caller first plays
  for:
  - notes
- id: team-pay
  source: '0xd7378939089abd6656d3f523bf55edcd2213332c'
  file: NTA3D.sol
  line: 210
  has: to.transfer(_temp);
  says: teamWithdraw pays team and card-seller funds, behind the same check
  for:
  - notes
  - whose
- id: team-funds
  source: '0xd7378939089abd6656d3f523bf55edcd2213332c'
  file: NTA3D.sol
  line: 326
  has: gameFunds[cardSeller] = gameFunds[cardSeller].add(_value);
  says: card sales are credited to the operator's funds held here
  for:
  - whose
- id: preset-new
  source: '0xd7378939089abd6656d3f523bf55edcd2213332c'
  file: NTA3D.sol
  lines:
  - 238
  - 242
  has: pIDPlayer[_pID].addr = _addr;
  says: the admin can preset an address only for a new player id
  for:
  - notes
- id: delegated-code
  code: '0x48f2d8ac87fd4c42991daf53eea9893dcd947bb7'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: this player's account holds an EIP-7702 delegation
  for:
  - evidence-3
  - notes
- id: delegated-refused
  call: '0xd7378939089abd6656d3f523bf55edcd2213332c'
  data: '0x3ccfd60b'
  from: '0x48f2d8ac87fd4c42991daf53eea9893dcd947bb7'
  reverts_with: sorry humans only
  says: withdraw from that account reverts at the code-size check
  for:
  - what
  - evidence-3
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (152-153) gates withdraw (385-387), the only payout of player vaults (404); teamWithdraw pays only gameFunds of fixed team addresses; admin presets only new ids (238-242)"
  claims: "003d00a019cf154b9eb5a524e356009e2b5ed46bd410e06bbc22bb03ae8ee961"
related: []
---

## What happens

NTA3D keeps each player's winnings, dividends, inviter, time and card rewards and pays them only through withdraw, which refuses any caller that has code. A player whose account takes code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0xd7378939089abd6656d3f523bf55edcd2213332c#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 9](https://etherscan.io/address/0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3#code), holding 0.0669 ETH, succeeds.
- [An account with an EIP-7702 delegation](https://etherscan.io/address/0x48f2d8ac87fd4c42991daf53eea9893dcd947bb7) is refused by withdraw today.

## Reviewer notes

### Mechanism

withdraw (lines 385-387) carries isHuman, which reads the caller's code size (lines 152-153) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's stored address the vaults summed at line 1009 (line 404). teamWithdraw (lines 201-210) pays the operator's team and card-seller funds, credited for example at line 326, behind the same check, so part of the balance is the operator's. The game writes a player's address when a new caller first plays (line 617); the admin can preset one only for an address with no player id yet (lines 238-242). Account 0x48f2d8ac87fd4c42991daf53eea9893dcd947bb7 holds an EIP-7702 delegation, and withdraw from it reverts with "sorry humans only".

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 9 (0xff9b8bfdf6f6669a5bd15657960bd9b0d0cdd9c3), which has no code and has sent 10 transactions, it succeeds. The player's vaults: 0.0669 ETH.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: confirmed by a second reader.
