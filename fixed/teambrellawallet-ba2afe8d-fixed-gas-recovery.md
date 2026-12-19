---
id: teambrellawallet-ba2afe8d-fixed-gas-recovery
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
  address: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  name: TeambrellaWallet
  code: verified
  code_url: https://etherscan.io/address/0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50#code
  copies: 182
  family: 283a98576d905e97411165cc1068d256
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Pay out before EIP-8151; afterwards disband (three cosigners approve, owner calls disbandTo) or have the
  rescuer's owner enable rescue.
evidence_level: source
checks:
- id: gasbytes
  bytecode: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: no-upgrade
  selector: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  slot: '0x2'
  is: '0x000000000000000000000000c2aa838829537612cb82f94e1ec1517e84045244'
  says: the wallet's owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0xc2aa838829537612cb82f94e1ec1517e84045244'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ncos
  storage: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: appr-ok
  call: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  data: '0x3bf2b4cd'
  from: '0x33809a76e8a7d7debb7d3c2a8f9ac55b394e076a'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - action
  - evidence-3
  - what
- id: disband-needs
  call: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  fn: disbandTo(address)
  args:
  - '0xc2aa838829537612cb82f94e1ec1517e84045244'
  from: '0xc2aa838829537612cb82f94e1ec1517e84045244'
  reverts: true
  says: the owner's disbandTo reverts while too few cosigners have approved
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  is: '7650000000000'
  says: 'ETH held at the block: 0.00000765 ETH'
  for:
  - what
- id: gas
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 50
  for:
  - evidence-1
  - justification
  - what
- id: ecv
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: return ret == true && addr == signer;
  says: a failed recovery call counts as a wrong signature
  line: 89
  for:
  - evidence-1
  - what
- id: tr
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: require (checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: transfer needs cosigner signatures
  line: 222
  for:
  - action
  - evidence-2
  - what
- id: tr2
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: transfer2 needs cosigner and owner signatures
  lines:
  - 239
  - 240
  for:
  - evidence-2
  - what
- id: chg
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: require(checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: changeAllCosigners needs cosigner signatures
  line: 177
  for:
  - evidence-2
  - what
- id: chg2
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: changeAllCosigners2 needs cosigner and owner signatures
  lines:
  - 193
  - 194
  for:
  - evidence-2
  - what
- id: appr
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: m_cosignersApprovedDisband.push(msg.sender);
  says: a cosigner approves a disband by calling it directly
  lines:
  - 252
  - 264
  for:
  - action
  - evidence-3
  - what
- id: disb
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: to.transfer(address(this).balance);
  says: the owner sends the whole balance anywhere once enough cosigners approved
  lines:
  - 266
  - 279
  for:
  - action
  - evidence-3
  - what
- id: disbthr
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: require(approved > 2);
  says: with more than six cosigners, three approvals are needed
  lines:
  - 270
  - 271
  for:
  - action
  - evidence-3
  - what
- id: resc
  source: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  file: TeambrellaWallet.sol
  has: require(rescuer.canRescue(msg.sender));
  says: rescue lets the owner move the balance only if the rescuer contract approves it
  lines:
  - 281
  - 289
  for:
  - action
  - what
- id: rescuer
  storage: '0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50'
  slot: '0x5'
  is: '0x000000000000000000000000127c4605cfe96c4649a58ff6db7b216440c9efa2'
  says: the rescuer contract at the block
  for:
  - action
  - what
- id: resc-setter
  bytecode: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  has: 600054600160a060020a0316331461012d
  says: the rescuer's 0xa5a45785 setter checks caller == stored owner
  for:
  - action
  - what
- id: resc-owner
  storage: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  slot: '0x0'
  is: '0x000000000000000000000000004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  says: rescuer owner
  for:
  - action
  - what
- id: resc-owner-eoa
  code: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: empty
  says: rescuer owner has no code
  for:
  - action
  - what
- id: resc-owner-nonce
  nonce: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: 73
  says: rescuer owner has sent 73 transactions
  for:
  - action
  - what
- id: resc-set-ok
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  data: '0xa5a45785000000000000000000000000c2aa838829537612cb82f94e1ec1517e840452440000000000000000000000000000000000000000000000000000000000000001'
  from: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: 0x
  says: the rescuer owner can enable rescue for the wallet owner
  for:
  - action
  - what
- id: resc-set-others-revert
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  data: '0xa5a45785000000000000000000000000c2aa838829537612cb82f94e1ec1517e840452440000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc2aa838829537612cb82f94e1ec1517e84045244'
  reverts: true
  says: only the rescuer owner can
  for:
  - action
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
- teambrellawallet-4fe25c67-fixed-gas-recovery
---

## What happens

Payouts and cosigner changes need cosigner signatures recovered with a fixed 3,000 gas. Under EIP-8151 every recovery fails, so those functions revert. Its 0.00000765 ETH can still leave by a disband (three cosigners approve, the owner sends) or by rescue, once the rescuer's owner enables it.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50#code) calls the precompile with a fixed 3,000 gas; ecverify treats a failed call as a wrong signature.
- [transfer and changeAllCosigners](https://etherscan.io/address/0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50#code) and their variants all require those signatures.
- [approveDisband and disbandTo](https://etherscan.io/address/0xba2afe8de842239dab1c9db3a0b52e27f1ff9b50#code) need no signature: three cosigners approve, then the owner sends the balance.

## Reviewer notes

### Mechanism

The same code family as 0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2 (the same code), whose reviewed card (teambrellawallet-4fe25c67-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner, bal, rescuer) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check opnum and what rests on it (notes), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000021.
- Left out here: check ownernonce and what rests on it (notes), because it gives FAIL: 32.
- Left out with those parts: check s-transfer.
- Left out with those parts: check s-change.
- Left out with those parts: check s-approve.
- Left out with those parts: check s-disband.
- Left out with those parts: check cos0.
- Left out with those parts: check s-tr2.
- Left out with those parts: check thr.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (teambrellawallet-4fe25c67-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
