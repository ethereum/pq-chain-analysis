---
id: presalefixedv8-5129365e-withdraw-needs-no-code
format: 2
title: 'Presale buyers whose account has code cannot claim their HABE'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the buyer can claim what it bought, and the call refuses an account with code; some claimants already have code.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e"
  name: "PresaleFixedV8"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Let buyers name a recipient, or accept accounts with code; a delegated buyer can clear its delegation before it claims.'
evidence_level: onchain
checks:
- id: gate
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 332
  has: require(msg.sender.code.length == 0, "Only EOA");
  says: claimToken refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: exit
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 331
  has: function claimToken() external nonReentrant notPaused
  says: claimToken is the function that carries the check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 339
  has: IERC20(HABE).safeTransfer(msg.sender, pending);
  says: claimToken sends the bought tokens to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  data: '0x4451d89f'
  from: '0x1a310b0370ce0c2b058d6d4a9ca8c5ca023e74ae'
  reverts_with: Token claim has not started yet
  says: a buyer without code passes the check; claims have not started
  for:
  - notes
  - evidence-1
- id: coded
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  data: '0x4451d89f'
  from: '0x1a310b0370ce0c2b058d6d4a9ca8c5ca023e74ae'
  override:
    '0x1a310b0370ce0c2b058d6d4a9ca8c5ca023e74ae':
      code: '0x00'
  reverts_with: Only EOA
  says: the same buyer is refused at the check once its account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: their-buy
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: mapBuyInfo(address)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8'
  is:
  - 600000
  - 88921771924467702739738
  - 521503818305956488416
  - 0
  - 524562375590252060376
  - 0
  says: 0x6b16030a bought 88,921.77 HABE
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8'
  is: delegation
  says: that buyer's account already has code, a delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  data: '0x4451d89f'
  from: '0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8'
  reverts_with: Only EOA
  says: that buyer is refused at the check today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: status
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: claimStatus()(bool)
  args: []
  is: false
  says: claims have not started
  for:
  - notes
- id: held-habe
  call: '0x1757cd0b3e7d8c3c8e7c02613960a52a5c2554ff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  is: 0
  says: the contract holds no HABE yet
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  is: 3000900000000000
  says: the contract holds 0.0030009 ETH
  for:
  - whose
  - notes
- id: owner-withdraw
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 387
  has: function withdrawETH(address payable to) external onlyOwner nonReentrant
  says: the owner can withdraw the sale proceeds
  for:
  - whose
- id: migrate-set
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 442
  has: userInfo.tokenFromBuy = tokenAmount;
  says: each migrated account is given a token amount to claim
  for:
  - notes
- id: migrate-positive
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 430
  has: require(tokenAmount > 0, "Token amount must be greater than 0");
  says: the migrated amount is always positive
  for:
  - notes
- id: gate-buy-token
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 162
  has: require(msg.sender.code.length == 0, "Only EOA");
  says: buyWithToken carries the same check
  for:
  - notes
- id: gate-buy-eth
  source: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  file: src/HabePresaleV2.sol
  line: 214
  has: require(msg.sender.code.length == 0, "Only EOA");
  says: buyWithETH carries the same check
  for:
  - notes
- id: migrated-count
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: totalMigratedUsers()(uint256)
  is: 97
  says: 97 accounts were migrated into the presale
  for:
  - notes
- id: migrated-buyer
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8'
  is: true
  says: 0x6b16030a is both a buyer and one of the 97 migrated accounts
  for:
  - notes
- id: not-migrated
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0x1a310b0370ce0c2b058d6d4a9ca8c5ca023e74ae'
  is: false
  says: 0x1a310b03 bought directly and is not one of the migrated accounts
  for:
  - notes
- id: buyer-info
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: mapBuyInfo(address)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0x1a310b0370ce0c2b058d6d4a9ca8c5ca023e74ae'
  is:
  - 13
  - 38410124196085714285
  - 0
  - 0
  - 581994106764533148
  - 0
  says: 0x1a310b03 bought 38.41 HABE
  for:
  - notes
- id: code-1
  code: '0x07db5db49744046fea1cdd3af23334a93508afcc'
  is: delegation
  says: one of the accounts with HABE to claim has code, a delegation
  for:
  - notes
- id: code-2
  code: '0x474013d63514c8477b58f9eb3b1541ff278cd55e'
  is: delegation
  says: one of the accounts with HABE to claim has code, a delegation
  for:
  - notes
- id: code-3
  code: '0x4d612d15160c494f301e3c78136a5d6d738030e9'
  is: delegation
  says: one of the accounts with HABE to claim has code, a delegation
  for:
  - notes
- id: code-4
  code: '0x58f4edf6f8a80a6aae80909e553089be256c02a4'
  is: delegation
  says: one of the accounts with HABE to claim has code, a delegation
  for:
  - notes
- id: code-5
  code: '0x5d6b09874aab9c30999c12665164d0c36bbd7dc1'
  is: delegation
  says: one of the accounts with HABE to claim has code, a delegation
  for:
  - notes
- id: code-6
  code: '0x9e09ec95273e6fb19edc489fc36452e147d9eb17'
  is: delegation
  says: one of the accounts with HABE to claim has code, a delegation
  for:
  - notes
- id: code-7
  code: '0xeed5d405f437e1bb10077fdb10331bab3a472c68'
  is: delegation
  says: one of the accounts with HABE to claim has code, a delegation
  for:
  - notes
- id: code-8
  code: '0xef08c0a7597e39d62e8a8975598815adb7860705'
  is: delegation
  says: one of the accounts with HABE to claim has code, a delegation
  for:
  - notes
- id: migrated-1
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0x07db5db49744046fea1cdd3af23334a93508afcc'
  is: true
  says: that account with code is one of the 97 migrated accounts
  for:
  - notes
- id: migrated-2
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0x474013d63514c8477b58f9eb3b1541ff278cd55e'
  is: true
  says: that account with code is one of the 97 migrated accounts
  for:
  - notes
- id: migrated-3
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0x4d612d15160c494f301e3c78136a5d6d738030e9'
  is: true
  says: that account with code is one of the 97 migrated accounts
  for:
  - notes
- id: migrated-4
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0x58f4edf6f8a80a6aae80909e553089be256c02a4'
  is: true
  says: that account with code is one of the 97 migrated accounts
  for:
  - notes
- id: migrated-5
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0x5d6b09874aab9c30999c12665164d0c36bbd7dc1'
  is: true
  says: that account with code is one of the 97 migrated accounts
  for:
  - notes
- id: migrated-6
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0x9e09ec95273e6fb19edc489fc36452e147d9eb17'
  is: true
  says: that account with code is one of the 97 migrated accounts
  for:
  - notes
- id: migrated-7
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0xeed5d405f437e1bb10077fdb10331bab3a472c68'
  is: true
  says: that account with code is one of the 97 migrated accounts
  for:
  - notes
- id: migrated-8
  call: '0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e'
  fn: migratedUsers(address)(bool)
  args:
  - '0xef08c0a7597e39d62e8a8975598815adb7860705'
  is: true
  says: that account with code is one of the 97 migrated accounts
  for:
  - notes

- id: head-code
  code: '0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim gate, the migrated and direct buyers' claims, the nine coded accounts and the owner's withdrawal of the sale proceeds re-run at the block."
  claims: "6a5d5b916a775356f602be9e983c267adf47897076d1199693a5a47771b6ec0f"
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim gate, the migrated and direct buyers' claims, the nine coded accounts and the owner's withdrawal of the sale proceeds re-run at the block."
  claims: "ede222ad796d3e0a792ef378a05b70b176f74ef9ece409a38944f8a41aa1b3a3"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "53a83a4fec6b65021c06572f6de5a141be9b7f48e5269ea12e1e1f2467d8dec2"
related: []
---

## What happens

This presale records the HABE that buyers pay for and hands it out only when the buyer itself calls claimToken. That call refuses an account that has code. A buyer whose account moves to code can no longer claim what it bought. Some accounts with HABE to claim already have code.

## Evidence

- [claimToken](https://etherscan.io/address/0x5129365ed099fbec33d52e7ba0f0d8f78e22e44e#code) refuses a caller that has code. No other function hands out a buyer's tokens.
- [A buyer](https://etherscan.io/address/0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8) that bought 88,921.77 HABE already has code, a delegation. Its claim is refused today.

## Reviewer notes

### Mechanism

claimToken requires that the caller has no code, then that claims have started, and sends the caller what it bought and earned. The two buying functions carry the same check. The owner starts claims with startClaim and can move tokens out with withdrawToken, so it could pay a refused buyer by hand; nothing obliges it to.

At the block: 97 accounts were migrated and one more, 0x1a310b03, bought directly and is not migrated, so 98 accounts have HABE to claim; 9 of them have code, all EIP-7702 delegations. Claims not started, and the contract holds no HABE yet, so nobody can claim. 0x1a310b03 (no code) bought 38.41 HABE, 0x6b16030a 88,921.77. Dormant: the owner has to fund the contract and start the claims. At the head (block 26,691,755), all 9 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- The contract holds 0.0030009 ETH of sale proceeds, which the owner can withdraw, and no HABE yet.
- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x1a310b03 gets past the code check and stops at "Token claim has not started yet"; with one byte of code it stops at the check. 0x6b16030a stops at the check as it is.
- The 97 migrated accounts and the two direct buyers were listed from the contract's events: 98 accounts have HABE to claim, 9 of them with code.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 97 accounts; at 26,699,774, 9 have EIP-7702 delegations: 0x6b16030a272ddf5cf84cd148bd31bc4b89b49cc8, 0x07db5db49744046fea1cdd3af23334a93508afcc, 0x474013d63514c8477b58f9eb3b1541ff278cd55e, 0x4d612d15160c494f301e3c78136a5d6d738030e9, 0x58f4edf6f8a80a6aae80909e553089be256c02a4, 0x5d6b09874aab9c30999c12665164d0c36bbd7dc1, 0x9e09ec95273e6fb19edc489fc36452e147d9eb17, 0xeed5d405f437e1bb10077fdb10331bab3a472c68, 0xef08c0a7597e39d62e8a8975598815adb7860705.
