---
id: fomo3d-5cd17346-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  name: "FoMo3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x655b6970f139d1da8747493525f9f6712a0b5a33"
value:
  usd: 939
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw before they move their accounts to code; only the owner could pay one out after, via the registry."
evidence_level: onchain
checks:
- id: gate
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  line: 180
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  line: 183
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  lines:
  - 338
  - 338
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  line: 352
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  line: 373
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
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
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  data: "0x3ccfd60b"
  from: "0xc1363a1c903ad29927fe034a4f55b96093f633f1"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xc1363a1c903ad29927fe034a4f55b96093f633f1"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xc1363a1c903ad29927fe034a4f55b96093f633f1"
  is: 545
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xc1363a1c903ad29927fe034a4f55b96093f633f1"
  is: 107
  says: "the address is player 107 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 107
  is:
  - 0
  - 249677290612141517
  - 0
  says: "player 107 has 0.2497 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: owner
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  fn: "owner()(address)"
  is: "0x655b6970f139d1da8747493525f9f6712a0b5a33"
  says: "the game's owner"
  for:
  - evidence-3
  - notes
- id: owner-code
  code: "0x655b6970f139d1da8747493525f9f6712a0b5a33"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: "0x655b6970f139d1da8747493525f9f6712a0b5a33"
  is: 10
  says: "the owner's key has sent transactions"
  for:
  - notes
- id: only-owner
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  line: 120
  has: "require(msg.sender == owner, \"You are not owner.\");"
  says: "onlyOwner admits only the owner"
  for:
  - evidence-3
  - notes
- id: set-book
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  lines:
  - 222
  - 223
  has: "function setPlayerBookInterface(address _playerBook) public onlyOwner { playerBook = PlayerBookInterface(_playerBook);"
  says: "the owner can replace the player registry the game trusts"
  for:
  - what
  - evidence-3
  - justification
  - action
- id: set-book-owner
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  data: "0x2a9b92a6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x655b6970f139d1da8747493525f9f6712a0b5a33"
  is: "0x"
  says: "setPlayerBookInterface called by the owner succeeds"
  for:
  - evidence-3
  - justification
- id: set-book-other
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  data: "0x2a9b92a6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "You are not owner."
  says: "setPlayerBookInterface called by anyone else reverts"
  for:
  - notes
- id: book-slot
  storage: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  slot: 3
  is: "0x4f86182ff4704330b0f169ed897d608b367015b7"
  says: "the player registry the game trusts at the block"
  for:
  - notes
- id: book-only
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  line: 671
  has: "require (msg.sender == address(playerBook)"
  says: "only the player registry may send the game a player's address"
  for:
  - evidence-3
  - notes
- id: book-sets-addr
  source: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  file: "FoMo3D.sol"
  lines:
  - 678
  - 679
  has: "if (plyr_[_pID].addr != _addr) { plyr_[_pID].addr = _addr;"
  says: "receivePlayerInfo sets the address a player's vault pays"
  for:
  - evidence-3
  - notes
- id: book-moves-vault
  call: "0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7"
  data: "0x49cc635d000000000000000000000000000000000000000000000000000000000000006b000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4f86182ff4704330b0f169ed897d608b367015b7"
  is: "0x"
  says: "the registry can give player 107's id a new address"
  for:
  - evidence-3
  - notes
- id: pb-new
  source: "0x4f86182ff4704330b0f169ed897d608b367015b7"
  file: "PlayerBook.sol"
  line: 249
  has: "if (pIDxAddr_[_addr] == 0) {"
  says: "the current registry creates an id only for an address that has none"
  for:
  - notes
- id: pb-write
  source: "0x4f86182ff4704330b0f169ed897d608b367015b7"
  file: "PlayerBook.sol"
  line: 252
  has: "plyr_[pID_].addr = _addr;"
  says: "the current registry writes an address only to the id it creates for it"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS4, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked in source, caller-with-code reverts, player 107 (no code) succeeds, owner can replace the registry"
  claims: "4f990d76bfd6d9b2e39e2ed90ed46f05e38040710efd6d0aa6d5e6d7320b3d28"
related: []
---

## What happens

FoMo3D is a FoMo3D-style game that keeps players' winnings and dividends and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again; only the owner, by replacing the player registry, could still pay out its vault.

## Evidence

- The [verified source](https://etherscan.io/address/0x5cd17346bc2b8b3b04251dfea7763dbc70cceaf7#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 107](https://etherscan.io/address/0xc1363a1c903ad29927fe034a4f55b96093f633f1), holding 0.2497 ETH, succeeds.
- The owner's only way out for a migrated player: [it](https://etherscan.io/address/0x655b6970f139d1da8747493525f9f6712a0b5a33) can replace the player registry, the only contract that may change the address a vault pays.

## Reviewer notes

### Mechanism

withdraw (line 338) carries isHuman, which reads extcodesize of the caller (lines 180-183) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 352 and 373). An account that adopts code under EIP-8298 keeps it for good, so withdraw refuses it for good. An EIP-7702 delegation reads as 23 bytes of code and is refused too. The address a vault pays is set only by receivePlayerInfo, which admits only the player registry (lines 671 and 678-679). The registry at the block (storage slot 3) writes an address only to a new id (PlayerBook.sol lines 249 and 252), so it moves no vault by itself; the owner's only way out for a migrated player is to install another registry with setPlayerBookInterface (lines 222-223, onlyOwner at line 120), which could give its id a new address without code. Without that, the vault stays out of reach: impact stays funds-locked, since the contract keeps the value for the account. upgradeable stays as the scaffold read it: the code itself cannot change.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 107 (0xc1363a1c903ad29927fe034a4f55b96093f633f1), which has no code and has sent 545 transactions, it succeeds. Its vaults: 0.2497 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 154 players, 12 with a balance.
- Owner path: owner() is 0x655b6970f139d1da8747493525f9f6712a0b5a33, without code and with 10 transactions sent; setPlayerBookInterface succeeds from it and reverts "You are not owner." from WETH; receivePlayerInfo called by the registry gives player 107's id another address. Other paths: no other function sends ether to a player; setExtSettingInterface and setFoundationInterface change only the round timing source and the fee recipient.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3741: the owner can replace the player registry and pay a migrated player's vault out, so impact funds-locked became liveness, with the title, justification, action and a third Evidence bullet to match.
- 2026-12-20: corrected by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic): patterns.md PQ-26 keeps impact funds-locked for an account whose value the contract keeps, "out of reach unless an administrator can pay it out" — the owner's registry swap is that administrator's way out, not a reason to drop the lock. impact reverted to funds-locked; title, justification, action, evidence-3 and the Mechanism note reworded to match, the owner/registry checks unchanged.
