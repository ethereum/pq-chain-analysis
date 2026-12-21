---
id: fomo3dlong-01cc05f9-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 737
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
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 727
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 728
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  lines:
  - 1029
  - 1031
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1061
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1090
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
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
  call: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  data: "0x3ccfd60b"
  from: "0x0ce468fe1161cd1f86086e9bf5ee160ff322c7c9"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x0ce468fe1161cd1f86086e9bf5ee160ff322c7c9"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x0ce468fe1161cd1f86086e9bf5ee160ff322c7c9"
  is: 43
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x0ce468fe1161cd1f86086e9bf5ee160ff322c7c9"
  is: 9
  says: "the address is player 9 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 9
  is:
  - 0
  - 189082105170111796
  - 0
  says: "player 9 has 0.1891 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: founder-set
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 2074
  has: "myFounder_PID[_otherF3D] = _values.mul(1000000000000000000);"
  says: "setOtherFounder, which only the devs may call, records free keys for an address"
  for:
  - notes
- id: founder-keys
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1570
  has: "plyrRnds_[_pID][_rID].keys = myFounder_PID[plyr_[_pID].addr].add("
  says: "those keys are added to the founder's next buy; no ETH moves"
  for:
  - notes
- id: pid-new
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1699
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1708
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1663
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 630
  has: "0x8727455a941d4f95e20a4c76ec3aef019fe73811"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x8727455a941d4f95e20a4c76ec3aef019fe73811"
  file: "PlayerBook.sol"
  line: 446
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x8727455a941d4f95e20a4c76ec3aef019fe73811"
  file: "PlayerBook.sol"
  line: 450
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1785
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1785
  has: "ourTEAM.transfer(_com);"
  says: "endRound sends ETH to ourTEAM"
  for:
  - whose
  - notes
- id: send-1899
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1899
  has: "ourTEAM.transfer(_com);"
  says: "distributeExternal sends ETH to ourTEAM"
  for:
  - notes
- id: decl-ourteam
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 669
  has: "address public ourTEAM = 0xf1E32a3EaA5D6c360AF6AA2c45a97e377Be183BD"
  says: "ourTEAM is set here"
  for:
  - notes
- id: com-pot
  source: "0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952"
  file: "FoMo3Dlong.sol"
  line: 1780
  has: "uint256 _com = (_pot / 10);             // _com获得10%的收益"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMo3Dlong.sol 727-728) gates withdraw (1029), the only payout to a player (1061, 1090); other sends go to operator addresses; ids keep their address (1699, 1663); node calls agree"
  claims: "ebc9565f8200b4e1a25f22d6f6198098ad109b2887aca250dbd46b14c0a5a3c9"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x01cc05f9b341e3f488eda3fe63f771f5a4f0a952#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 9](https://etherscan.io/address/0x0ce468fe1161cd1f86086e9bf5ee160ff322c7c9), holding 0.1891 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 1029-1031) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 727-728). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 1061 and 1090). A player's address comes from the PlayerBook at 0x8727455a941d4f95e20a4c76ec3aef019fe73811, a constant of the code (line 630). The game writes it itself only for a caller new to the game (lines 1699 and 1708); otherwise only the PlayerBook may set it (line 1663). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 446 and 450), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1785 and 1899), pay ourTEAM only (ourTEAM is set at line 669). When a round ends, a share of the pot goes to the operator (lines 1780 and 1785), so part of what the game holds is the operator's. setOtherFounder, which only the devs may call, records free keys that are added to a founder's next buy (lines 2069-2074, 1570); it moves no ETH and changes no player's address. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 9 (0x0ce468fe1161cd1f86086e9bf5ee160ff322c7c9), which has no code and has sent 43 transactions, it succeeds. Its vaults: 0.1891 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
