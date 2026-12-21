---
id: bigone-9eefd01e-withdraw-needs-no-code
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
  address: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  name: "BigOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9eefd01e00ff980fa3f4c5419003c8a925fe08df#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 12
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 150
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 151
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  lines:
  - 370
  - 372
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 398
  has: "plyr_[_pID].addr.transfer(_eth.sub(_withdrawFee));"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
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
  call: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  data: "0x3ccfd60b"
  from: "0xe27c188521248a49adfc61090d3c8ab7c3754e0a"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xe27c188521248a49adfc61090d3c8ab7c3754e0a"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xe27c188521248a49adfc61090d3c8ab7c3754e0a"
  is: 142
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe27c188521248a49adfc61090d3c8ab7c3754e0a"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 0
  says: "player 1 has 0 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 95
  has: "0x2E1c02A6Bc5fC77bfc740A505000846545193Beb"
  says: "UserDataManager is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 685
  has: "msg.sender == address(UserDataManager)"
  says: "only UserDataManager may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x2e1c02a6bc5fc77bfc740a505000846545193beb"
  file: "UserDataManager.sol"
  line: 266
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x2e1c02a6bc5fc77bfc740a505000846545193beb"
  file: "UserDataManager.sol"
  line: 270
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 702
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 709
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-752
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 752
  has: "if (address(admin).call.value((_com / 2))() == false)"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-758
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 758
  has: "if (address(shareCom).call.value((_com / 2))() == false)"
  says: "distributeExternal sends ETH to shareCom"
  for:
  - notes
- id: send-768
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 768
  has: "shareCom.transfer((_p3d / 2));"
  says: "distributeExternal sends ETH to shareCom"
  for:
  - notes
- id: send-769
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 769
  has: "admin.transfer((_p3d / 2));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-784
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 784
  has: "groupCut.transfer(_aff1);"
  says: "distributeAff sends ETH to groupCut"
  for:
  - notes
- id: decl-admin
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 100
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: decl-sharecom
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 101
  has: "address private shareCom = 0x2F0839f736197117796967452310F025a330DA45"
  says: "shareCom is set here"
  for:
  - notes
- id: decl-groupcut
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 102
  has: "address private groupCut = 0x9ebfB7a9105124204E4E18BE73B2B1979aDbc713"
  says: "groupCut is set here"
  for:
  - notes
- id: withdraw-fee
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 392
  has: "_withdrawFee = _eth / 10"
  says: "withdraw keeps a part of each payout as a fee"
  for:
  - notes
- id: withdraw-fee-send
  source: "0x9eefd01e00ff980fa3f4c5419003c8a925fe08df"
  file: "BigOne.sol"
  line: 395
  has: "shareCom.transfer(_p1);"
  says: "the fee goes to the operator's addresses"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (BigOne.sol lines 150-151) gates withdraw (370-372), the only player payout (lines 398); every other send pays the operator's addresses only. withdraw keeps a part of each payout as an operator fee (392, paid at 395). The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "d9f13c4bf6c8e8dca8c55697155d977a8f0cddf881c10f39bc8977c1d0cc9c72"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x9eefd01e00ff980fa3f4c5419003c8a925fe08df#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xe27c188521248a49adfc61090d3c8ab7c3754e0a), holding 0 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (BigOne.sol lines 370 and 372) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 150-151). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (line 398). A player's address comes from UserDataManager at 0x2e1c02a6bc5fc77bfc740a505000846545193beb, a constant of the code (line 95). The game writes it itself only for a caller new to the game (lines 702 and 709); otherwise only UserDataManager may set it (line 685). UserDataManager writes an address to an id only when it creates that id for a new address (UserDataManager.sol lines 266 and 270), so an id keeps the address it was created for. The other sends of ETH, in distributeAff and distributeExternal (lines 752, 758, 768, 769 and 784), pay admin and groupCut and shareCom only (admin is set at line 100; shareCom is set at line 101; groupCut is set at line 102). withdraw itself keeps a part of each payout as a fee for the operator's addresses (392 and lines 395 and 396). An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 1 (0xe27c188521248a49adfc61090d3c8ab7c3754e0a), which has no code and has sent 142 transactions, it succeeds. Its vaults: 0 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
