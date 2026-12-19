---
id: teambrellawallet-6ea5f6ba-fixed-gas-recovery
format: 2
title: TeambrellaWallet's fixed 3,000-gas recovery stops signed payouts after EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in the code, and the wallet has no proxy
  or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ea5f6ba3660764c3932156548203af170fef393'
  name: TeambrellaWallet
  code: verified
  code_url: https://etherscan.io/address/0x6ea5f6ba3660764c3932156548203af170fef393#code
  copies: 400
  family: 1b2c32515b31c3ed06bd9188714e765e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Pay out with transfer before EIP-8151; afterwards only a disband (three cosigners approve, the owner calls
  disbandTo) moves the ETH.
evidence_level: source
checks:
- id: gasbytes
  bytecode: '0x6ea5f6ba3660764c3932156548203af170fef393'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: no-upgrade
  selector: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x2'
  is: '0x0000000000000000000000002d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  says: the wallet's owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0x2d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ncos
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: appr-ok
  call: '0x6ea5f6ba3660764c3932156548203af170fef393'
  data: '0x3bf2b4cd'
  from: '0x70189fa8ef8c12c662e69fd5ffc498c22526a4af'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - evidence-3
  - what
- id: disband-needs
  call: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: disbandTo(address)
  args:
  - '0x2d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  from: '0x2d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  reverts: true
  says: the owner's disbandTo reverts while fewer than three cosigners have approved
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6ea5f6ba3660764c3932156548203af170fef393'
  is: '7878897486519'
  says: 'ETH held at the block: 0.00000788 ETH'
  for:
  - what
- id: gas
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 44
  for:
  - evidence-1
  - justification
  - what
- id: ecv
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: return ret == true && addr == signer;
  says: a failed recovery call counts as a wrong signature
  line: 83
  for:
  - evidence-1
  - what
- id: tr
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require (checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: transfer needs cosigner signatures
  line: 215
  for:
  - action
  - evidence-2
  - what
- id: tr2
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: transfer2 needs cosigner and owner signatures
  lines:
  - 232
  - 233
  for:
  - evidence-2
  - what
- id: chg
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require(checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: changeAllCosigners needs cosigner signatures
  lines:
  - 170
  - 170
  for:
  - evidence-2
  - what
- id: chg2
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: changeAllCosigners2 needs cosigner and owner signatures
  lines:
  - 186
  - 187
  for:
  - evidence-2
  - what
- id: appr
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: m_cosignersApprovedDisband.push(msg.sender);
  says: a cosigner approves a disband by calling it directly
  lines:
  - 252
  - 254
  for:
  - action
  - evidence-3
  - what
- id: disb
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: to.transfer(this.balance);
  says: the owner sends the whole balance anywhere once enough cosigners approved
  lines:
  - 259
  - 271
  for:
  - action
  - evidence-3
  - what
- id: disbthr
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require(approved > 2);
  says: with more than six cosigners, three approvals are needed
  lines:
  - 263
  - 264
  for:
  - action
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- teambrellawallet-da3c13ea-fixed-gas-recovery
---

## What happens

This Teambrella wallet pays out and changes cosigners only on cosigner signatures recovered with a fixed 3,000 gas. Under EIP-8151 every recovery fails, so those functions revert. Its 0.00000788 ETH can still leave: three of eight cosigners approve a disband by direct call, then the owner sends it.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x6ea5f6ba3660764c3932156548203af170fef393#code) calls the precompile with a fixed 3,000 gas; ecverify treats a failed call as a wrong signature.
- [transfer and changeAllCosigners](https://etherscan.io/address/0x6ea5f6ba3660764c3932156548203af170fef393#code) and their variants all require those signatures.
- [approveDisband and disbandTo](https://etherscan.io/address/0x6ea5f6ba3660764c3932156548203af170fef393#code) need no signature: three cosigners approve, then the owner sends the balance.

## Reviewer notes

### Mechanism

The same code family as 0xda3c13eaa3d19d27e25553a1fc67b751398b2840 (the same code), whose reviewed card (teambrellawallet-da3c13ea-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner, bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check ownernonce and what rests on it (notes), because it gives FAIL: 55.
- Left out here: check opnum and what rests on it (notes), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000028.
- Left out with those parts: check s-transfer.
- Left out with those parts: check s-change.
- Left out with those parts: check s-approve.
- Left out with those parts: check s-disband.
- Left out with those parts: check cos0.
- Left out with those parts: check thr.
- Left out with those parts: check s-tr2.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (teambrellawallet-da3c13ea-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
