---
id: multisigpool-3a4d747d-fixed-signer
format: 2
title: Users' pool deposits lock once two fixed signers take real code
status: candidate
severity: CRITICAL
justification: Users send the fixed signers' orders; only the signers' own accounts can vouch, and nothing replaces
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  name: MultiSigPool
  code: verified
  code_url: https://etherscan.io/address/0x3a4d747d381d401e598cafe65d4a70a704988c50#code
  copies: 4
  family: 4e9190c9520518435d6b4f22817f2bcc
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Pay out deposits before a second signer's account takes real code, or move users to a pool whose signers
  can be replaced.
evidence_level: source
checks:
- id: s0
  call: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x015155d9f7bb601fbf25084c106531c759c05379'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x18ab1661df6fb6cf2d3ab221da02d819d782136c'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xfa85bea9b0f2d9540040118beacbad7258f45d81'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: only three signers
  for:
  - what
- id: c0
  code: '0x015155d9f7bb601fbf25084c106531c759c05379'
  is: empty
  says: signer 0 has no code
  for:
  - notes
- id: c1
  code: '0x18ab1661df6fb6cf2d3ab221da02d819d782136c'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: c2
  code: '0xfa85bea9b0f2d9540040118beacbad7258f45d81'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: three
  source: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  file: contracts/core/MultiSigPool.sol
  line: 71
  has: require(allowedSigners.length == 3
  says: three signers set in the constructor
  for:
  - what
- id: fixed
  source: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  file: contracts/core/MultiSigPool.sol
  line: 62
  has: Signers CANNOT be changed once they are set
  says: the signers have no setter
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  file: contracts/core/MultiSigPool.sol
  line: 178
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: each withdrawal signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: two
  source: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  file: contracts/core/MultiSigPool.sol
  lines:
  - 169
  - 171
  has: require(allSigners[0] != allSigners[1]
  says: at least two signatures from different signers
  for:
  - action
  - what
- id: allowed
  source: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  file: contracts/core/MultiSigPool.sol
  line: 180
  has: require(isAllowedSigner(signer), "not allowed signer");
  says: each recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: keep
  source: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  file: contracts/core/MultiSigPool.sol
  line: 110
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: a user's USDC deposit is kept in the pool
  for:
  - what
  - whose
  - justification
- id: open
  source: '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  file: contracts/core/MultiSigPool.sol
  lines:
  - 161
  - 168
  has: ) public nonReentrant {
  says: withdrawETH has no caller check, so a user sends the signed order in its own transaction
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  is: '0'
  says: it holds no ETH at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a4d747d381d401e598cafe65d4a70a704988c50'
  is: '0'
  says: no USDC held
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews: []
related:
- multisigpool-2fd7d4a4-fixed-signer
---

## What happens

The pool keeps users' USDC and pays out on orders signed by two of three fixed signers; any caller may send an order, so users send theirs. Once two signers' accounts take real code, withdrawals fail: a warm signer does not help, and only the signers' own accounts can vouch. It holds no ETH or USDC.

## Evidence

- [withdrawETH](https://etherscan.io/address/0x3a4d747d381d401e598cafe65d4a70a704988c50#code) recovers each signature with ECDSA and requires a stored signer; the signers cannot be changed.

## Reviewer notes

### Mechanism

The same code family as 0x2fd7d4a45f80b1d22d1ebb7b3b2961d131eb0a22 (the same code), whose reviewed card (multisigpool-2fd7d4a4-fixed-signer) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (s0, s1, s2, eth) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-28: Written by script from the reviewed card of the same code (multisigpool-2fd7d4a4-fixed-signer), by tools/copies.py; no reader has read this address.
