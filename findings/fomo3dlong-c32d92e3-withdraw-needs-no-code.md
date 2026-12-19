---
id: fomo3dlong-c32d92e3-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 799
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 176
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 177
  has: "Not Human"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  lines:
  - 378
  - 380
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 396
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 420
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Not Human"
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
  call: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  data: "0x3ccfd60b"
  from: "0x8ba7850c0041887f163d8ce83f95fbcf3423ebe4"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x8ba7850c0041887f163d8ce83f95fbcf3423ebe4"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x8ba7850c0041887f163d8ce83f95fbcf3423ebe4"
  is: 104
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x8ba7850c0041887f163d8ce83f95fbcf3423ebe4"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 30478290337311853
  - 248867313414351090
  - 7500000000000
  says: "player 3 has 0.279353 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 850
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 857
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 821
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 113
  has: "0xa6fd21aa986247357f404aa37a7bc90809da1ad8"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xa6fd21aa986247357f404aa37a7bc90809da1ad8"
  file: "PlayerBook.sol"
  line: 246
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xa6fd21aa986247357f404aa37a7bc90809da1ad8"
  file: "PlayerBook.sol"
  line: 250
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-930
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 930
  has: "cfo.transfer(_com);"
  says: "endRound sends ETH to cfo"
  for:
  - whose
  - notes
- id: send-1025
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 1025
  has: "cfo.transfer(_com);"
  says: "distributeExternal sends ETH to cfo"
  for:
  - notes
- id: decl-cfo
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 147
  has: "cfo = msg.sender;"
  says: "cfo is set here (in the constructor)"
  for:
  - notes
- id: setter-cfo
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 215
  has: "cfo = newCFO;"
  says: "cfo can be changed by cfo (modCFOAddress)"
  for:
  - notes
- id: com-pot
  source: "0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64"
  file: "FoMo3Dlong.sol"
  line: 914
  has: "uint256 _com = (_pot / 20);"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e53-0a04-7530-bbcd-e65a70b5c309, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size gate on withdraw, its full payout, and the PlayerBook's write-once address; the round-end share to cfo makes whose mixed."
  claims: "c66cecb6d2c1c2b6b30525c4256b34d799de79defb2ae92fe7ab5e63993d299b"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xc32d92e3bdf6df2ff891224e3ff9a2da0e1d6e64#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "Not Human"; [player 3](https://etherscan.io/address/0x8ba7850c0041887f163d8ce83f95fbcf3423ebe4), holding 0.279353 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 378-380) carries isHuman, which reads the code size of the caller and reverts with "Not Human" unless it is zero (lines 176-177). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 396 and 420). A player's address comes from the PlayerBook at 0xa6fd21aa986247357f404aa37a7bc90809da1ad8, a constant of the code (line 113). The game writes it itself only for a caller new to the game (lines 850 and 857); otherwise only the PlayerBook may set it (line 821). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 246 and 250), so an id keeps the address it was created for. The other sends of ETH, in endRound and distributeExternal (lines 930 and 1025), pay cfo only (cfo is set at line 147, in the constructor, and can be changed by cfo at line 215). When a round ends, a share of the pot goes to the operator (lines 914 and 930), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "Not Human"; from player 3 (0x8ba7850c0041887f163d8ce83f95fbcf3423ebe4), which has no code and has sent 104 transactions, it succeeds. Its vaults: 0.279353 ETH. No player with a balance holds an EIP-7702 delegation today.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: confirmed.
