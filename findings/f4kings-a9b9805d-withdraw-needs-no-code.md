---
id: f4kings-a9b9805d-withdraw-needs-no-code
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
  address: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  name: "F4Kings"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 10450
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
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 222
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 223
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  lines:
  - 491
  - 493
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 532
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 570
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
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
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  data: "0x3ccfd60b"
  from: "0xb26f442d2301245944efd014472f1355461c7c8f"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xb26f442d2301245944efd014472f1355461c7c8f"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb26f442d2301245944efd014472f1355461c7c8f"
  is: 6
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb26f442d2301245944efd014472f1355461c7c8f"
  is: 17
  says: "the address is player 17 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 17
  is:
  - 0
  - 0
  - 2195516592920803
  says: "player 17 has 0.0022 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  data: "0x3ccfd60b"
  from: "0xda6b0e6eb8809fbb6a2529ee729320c096658dd9"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 8, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xda6b0e6eb8809fbb6a2529ee729320c096658dd9"
  is: "delegation"
  says: "player 8's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xda6b0e6eb8809fbb6a2529ee729320c096658dd9"
  is: 8
  says: "the delegated address is player 8"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 8
  is:
  - 0
  - 0
  - 8875413793984
  says: "player 8 has 0.0000088754 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: withdraw-fee
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 526
  has: "_withdrawFee = _eth / 10;"
  says: "withdraw keeps a tenth of each payout as a fee"
  for:
  - notes
- id: withdraw-fee-send
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  lines:
  - 529
  - 530
  has: "shareCom.transfer(_p1);"
  says: "the fee goes to shareCom and admin"
  for:
  - notes
- id: withdraw-fee-2
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  lines:
  - 564
  - 568
  has: "admin.transfer(_p2);"
  says: "the other branch of withdraw takes the same fee"
  for:
  - notes
- id: pid-new
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1102
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1111
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1066
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 128
  has: "0xf626967fA13d841fd74D49dEe9bDd0D0dD6C4394"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xf626967fa13d841fd74d49dee9bdd0d0dd6c4394"
  file: "PlayerBook.sol"
  line: 419
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xf626967fa13d841fd74d49dee9bdd0d0dd6c4394"
  file: "PlayerBook.sol"
  line: 423
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1203
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1203
  has: "shareCom.transfer((_com.mul(65) / 100));"
  says: "endRound sends ETH to shareCom"
  for:
  - whose
  - notes
- id: send-1204
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1204
  has: "admin.transfer((_com.mul(35) / 100));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1311
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1311
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1331
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1331
  has: "shareCom.transfer((_amount.mul(65)/100));"
  says: "distributeExternal sends ETH to shareCom"
  for:
  - notes
- id: send-1332
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1332
  has: "admin.transfer((_amount.mul(35)/100));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-sharecom
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 135
  has: "address private shareCom = 0x431C4354dB7f2b9aC1d9B2019e925C85C725DA5c"
  says: "shareCom is set here"
  for:
  - notes
- id: decl-admin
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 134
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53"
  file: "F4Kings.sol"
  line: 1186
  has: "uint256 _com = (_pot / 10)"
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (F4Kings.sol 222-223) gates withdraw (491), the only payout to a player (532, 570); other sends go to operator addresses; ids keep their address (1102, 1066); node calls agree"
  claims: "52bd51bc90c58ec547550a04795b6695599e6bfa2536e45348e9041da254d63a"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xa9b9805d0fed371cec8fb8a8f2300f279c47ba53#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 17](https://etherscan.io/address/0xb26f442d2301245944efd014472f1355461c7c8f), holding 0.0022 ETH, succeeds.
- [Player 8](https://etherscan.io/address/0xda6b0e6eb8809fbb6a2529ee729320c096658dd9), whose account already holds an EIP-7702 delegation, is refused today with 0.0000088754 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (F4Kings.sol lines 491-493) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 222-223). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 532 and 570). A player's address comes from the PlayerBook at 0xf626967fa13d841fd74d49dee9bdd0d0dd6c4394, a constant of the code (line 128). The game writes it itself only for a caller new to the game (lines 1102 and 1111); otherwise only the PlayerBook may set it (line 1066). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 419 and 423), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1203, 1204, 1311, 1331 and 1332), pay shareCom and admin only (shareCom is set at line 135; admin is set at line 134). When a round ends, a share of the pot goes to the operator (lines 1186 and 1203), so part of what the game holds is the operator's. withdraw itself keeps a tenth of each payout as a fee for shareCom and admin (lines 526, 529-530, 564 and 567-568). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 17 (0xb26f442d2301245944efd014472f1355461c7c8f), which has no code and has sent 6 transactions, it succeeds. Its vaults: 0.0022 ETH. Player 8 (0xda6b0e6eb8809fbb6a2529ee729320c096658dd9) holds an EIP-7702 delegation and is refused today with 0.0000088754 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
