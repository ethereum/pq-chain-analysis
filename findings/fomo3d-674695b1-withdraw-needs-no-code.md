---
id: fomo3d-674695b1-withdraw-needs-no-code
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
  address: "0x674695b11710111dec32f247713631e1e0028597"
  name: "Fomo3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x674695b11710111dec32f247713631e1e0028597#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe398bca50fc840f6a1140e0c2c92657b3aebfdff"
value:
  usd: 319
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
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  line: 181
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  line: 184
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  lines:
  - 339
  - 339
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  line: 353
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  line: 374
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x674695b11710111dec32f247713631e1e0028597"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x674695b11710111dec32f247713631e1e0028597"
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
  call: "0x674695b11710111dec32f247713631e1e0028597"
  data: "0x3ccfd60b"
  from: "0xb52a0121273427b657b0fc30f11d46697924393d"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xb52a0121273427b657b0fc30f11d46697924393d"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb52a0121273427b657b0fc30f11d46697924393d"
  is: 15
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x674695b11710111dec32f247713631e1e0028597"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb52a0121273427b657b0fc30f11d46697924393d"
  is: 2
  says: "the address is player 2 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x674695b11710111dec32f247713631e1e0028597"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 2
  is:
  - 0
  - 161850341165604390
  - 0
  says: "player 2 has 0.1619 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: owner
  call: "0x674695b11710111dec32f247713631e1e0028597"
  fn: "owner()(address)"
  is: "0xe398bca50fc840f6a1140e0c2c92657b3aebfdff"
  says: "the game's owner"
  for:
  - evidence-3
  - notes
- id: owner-code
  code: "0xe398bca50fc840f6a1140e0c2c92657b3aebfdff"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: "0xe398bca50fc840f6a1140e0c2c92657b3aebfdff"
  is: 13
  says: "the owner's key has sent transactions"
  for:
  - notes
- id: only-owner
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  line: 121
  has: "require(msg.sender == owner, \"You are not owner.\");"
  says: "onlyOwner admits only the owner"
  for:
  - evidence-3
  - notes
- id: set-book
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  lines:
  - 223
  - 224
  has: "function setPlayerBookInterface(address _playerBook) public onlyOwner { playerBook = PlayerBookInterface(_playerBook);"
  says: "the owner can replace the player registry the game trusts"
  for:
  - what
  - evidence-3
  - justification
  - action
- id: set-book-owner
  call: "0x674695b11710111dec32f247713631e1e0028597"
  data: "0x2a9b92a6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe398bca50fc840f6a1140e0c2c92657b3aebfdff"
  is: "0x"
  says: "setPlayerBookInterface called by the owner succeeds"
  for:
  - evidence-3
  - justification
- id: set-book-other
  call: "0x674695b11710111dec32f247713631e1e0028597"
  data: "0x2a9b92a6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "You are not owner."
  says: "setPlayerBookInterface called by anyone else reverts"
  for:
  - notes
- id: book-slot
  storage: "0x674695b11710111dec32f247713631e1e0028597"
  slot: 3
  is: "0x6384fe27b7b6cc999aa750689c6b04acaeab78d7"
  says: "the player registry the game trusts at the block"
  for:
  - notes
- id: book-only
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  line: 672
  has: "require (msg.sender == address(playerBook)"
  says: "only the player registry may send the game a player's address"
  for:
  - evidence-3
  - notes
- id: book-sets-addr
  source: "0x674695b11710111dec32f247713631e1e0028597"
  file: "Fomo3D.sol"
  lines:
  - 679
  - 680
  has: "if (plyr_[_pID].addr != _addr) { plyr_[_pID].addr = _addr;"
  says: "receivePlayerInfo sets the address a player's vault pays"
  for:
  - evidence-3
  - notes
- id: book-moves-vault
  call: "0x674695b11710111dec32f247713631e1e0028597"
  data: "0x49cc635d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6384fe27b7b6cc999aa750689c6b04acaeab78d7"
  is: "0x"
  says: "the registry can give player 2's id a new address"
  for:
  - evidence-3
  - notes
- id: pb-new
  source: "0x6384fe27b7b6cc999aa750689c6b04acaeab78d7"
  file: "PlayerBook.sol"
  line: 252
  has: "if (pIDxAddr_[_addr] == 0) {"
  says: "the current registry creates an id only for an address that has none"
  for:
  - notes
- id: pb-write
  source: "0x6384fe27b7b6cc999aa750689c6b04acaeab78d7"
  file: "PlayerBook.sol"
  line: 255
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: gate/withdraw/payout checked in source, caller-with-code reverts, player 2 (no code) succeeds, owner can replace the registry"
  claims: "b4955fe6616dd8fef09479b5038640e51f7fb4e96155a6f3f47568fed92bd2c9"
related: []
---

## What happens

Fomo3D is a FoMo3D-style game that keeps players' winnings and dividends and pays them only in withdraw, which refuses any caller that has code. A player whose account moves to code can never withdraw again; only the owner, by replacing the player registry, could still pay out its vault.

## Evidence

- The [verified source](https://etherscan.io/address/0x674695b11710111dec32f247713631e1e0028597#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 2](https://etherscan.io/address/0xb52a0121273427b657b0fc30f11d46697924393d), holding 0.1619 ETH, succeeds.
- The owner's only way out for a migrated player: [it](https://etherscan.io/address/0xe398bca50fc840f6a1140e0c2c92657b3aebfdff) can replace the player registry, the only contract that may change the address a vault pays.

## Reviewer notes

### Mechanism

withdraw (line 339) carries isHuman, which reads extcodesize of the caller (lines 181-184) and reverts with "sorry humans only" unless it is zero. withdraw pays the player's own address (lines 353 and 374). An account that adopts code under EIP-8298 keeps it for good, so withdraw refuses it for good. An EIP-7702 delegation reads as 23 bytes of code and is refused too. The address a vault pays is set only by receivePlayerInfo, which admits only the player registry (lines 672 and 679-680). The registry at the block (storage slot 3) writes an address only to a new id (PlayerBook.sol lines 252 and 255), so it moves no vault by itself; the owner's only way out for a migrated player is to install another registry with setPlayerBookInterface (lines 223-224, onlyOwner at line 121), which could give its id a new address without code. Without that, the vault stays out of reach: impact stays funds-locked, since the contract keeps the value for the account. upgradeable stays as the scaffold read it: the code itself cannot change.

### Checks

- At block 26,653,800: withdraw called from WETH reverts with "sorry humans only"; from player 2 (0xb52a0121273427b657b0fc30f11d46697924393d), which has no code and has sent 15 transactions, it succeeds. Its vaults: 0.1619 ETH.
- Player scan: plyr_(id) and getPlayerVaults(id) for every id at the block, then the code of every player with a balance: 17 players, 13 with a balance.
- Owner path: owner() is 0xe398bca50fc840f6a1140e0c2c92657b3aebfdff, without code and with 13 transactions sent; setPlayerBookInterface succeeds from it and reverts "You are not owner." from WETH; receivePlayerInfo called by the registry gives player 2's id another address. Other paths: no other function sends ether to a player; setExtSettingInterface and setFoundationInterface change only the round timing source and the fee recipient.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-20: confirmed by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic) on #3741: the owner can replace the player registry and pay a migrated player's vault out, so impact funds-locked became liveness, with the title, justification, action and a third Evidence bullet to match.
- 2026-12-20: corrected by CPerezz:lead-01a252b1.PQ26ConfirmS4 (Claude, Anthropic): patterns.md PQ-26 keeps impact funds-locked for an account whose value the contract keeps, "out of reach unless an administrator can pay it out" — the owner's registry swap is that administrator's way out, not a reason to drop the lock. impact reverted to funds-locked; title, justification, action, evidence-3 and the Mechanism note reworded to match, the owner/registry checks unchanged.
