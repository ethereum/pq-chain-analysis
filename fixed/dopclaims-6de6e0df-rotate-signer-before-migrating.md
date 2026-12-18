---
id: dopclaims-6de6e0df-rotate-signer-before-migrating
format: 2
title: 'DopClaims: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The payout wallet has no DOP. The owner can select a funded wallet with an allowance."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  name: DopClaims
  code: verified
  code_url: https://etherscan.io/address/0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4607c83b39690c3a8ada0a03cc920514e48d2c8f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  file: contracts/DopClaims.sol
  line: 204
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifySign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  file: contracts/DopClaims.sol
  line: 162
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  fn: signerWallet()(address)
  is: '0xc2fc26805e9c3201cbeced85f8759f38426dfbf4'
  says: The signer it keeps in storage is 0xc2fc26805e9c3201cbeced85f8759f38426dfbf4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc2fc26805e9c3201cbeced85f8759f38426dfbf4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  file: contracts/DopClaims.sol
  line: 143
  has: DOP.safeTransferFrom(dopWallet
  says: 'Verified condition: DOP.safeTransferFrom(dopWallet'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  file: contracts/DopClaims.sol
  line: 150
  has: onlyOwner
  says: 'Verified condition: onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  file: contracts/DopClaims.sol
  line: 157
  has: dopWallet = newDopWallet
  says: 'Verified condition: dopWallet = newDopWallet'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  fn: DOP()(address)
  is: '0x97a9a15168c22b3c137e6381037e1499c8ad0978'
  says: The required token
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  fn: dopWallet()(address)
  is: '0x6e97eac711f309bf18d536a92428b13280d6f6e7'
  says: The payout wallet
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x97a9a15168c22b3c137e6381037e1499c8ad0978'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e97eac711f309bf18d536a92428b13280d6f6e7'
  is: 0
  says: The wallet holds no DOP
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0x97a9a15168c22b3c137e6381037e1499c8ad0978'
  fn: allowance(address,address)(uint256)
  args:
  - '0x6e97eac711f309bf18d536a92428b13280d6f6e7'
  - '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  is: 195316851405897482755620000
  says: Wallet allowance at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778'
  fn: owner()(address)
  is: '0x4607c83b39690c3a8ada0a03cc920514e48d2c8f'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySign (DopClaims.sol:204) checks ECDSA.recover against stored signerWallet, which has no code; owner-only changeSigner (:162) replaces it; no 1271 selector."
  claims: "b5afb10273f1214c21afd8c9943812c6c7c62e62b543e9b652912a4b83a4bd37"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The payout wallet has no DOP. The owner can select a funded wallet with an allowance."
  claims: "50ad27be8348c1ef2ae8ef20d923b2f72d2763120fe9cba3945bf60235090c74"
related: []
---

## What happens

DopClaims cannot pay a positive signed DOP claim because its payout wallet holds no DOP. The owner can select a funded wallet that approves this contract. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [DOP claims](https://etherscan.io/address/0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778#code) transfer tokens from the payout wallet; the owner can change that wallet.
- [changeSigner](https://etherscan.io/address/0x6de6e0df4f1d1cdb78dbbd8ec1d246da00266778#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc2fc…fbf4](https://etherscan.io/address/0xc2fc26805e9c3201cbeced85f8759f38426dfbf4), an account without code.

## Reviewer notes

### Mechanism

_verifySign (contracts/DopClaims.sol, line 202) recovers a signer on line 204 and tests it on line 204 against the signer it keeps in storage (signerWallet() returns 0xc2fc26805e9c3201cbeced85f8759f38426dfbf4). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/DopClaims.sol, line 162) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- This closure concerns positive DOP payouts only.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
