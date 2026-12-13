---
id: contract-818f0804-rotate-signer-before-migrating
format: 2
title: Operator key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the operator's account takes real code, and governance can replace the operator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  code: bytecode
  code_url: https://etherscan.io/address/0x818f0804fbb93f4279529fd7474db6d7a65167db#code
  copies: 2
  family: 9c7d22d2f0495b5995da9f2b4454a749
  upgradeable: config-only
  admin: '0x0371d993f71eccea0c4f8ff93d74d4af3c079a72'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 531
impact: liveness
action: Have the governance multisig install a new operator with setOperator before the current operator's account
  takes real code.
evidence_level: bytecode
checks:
- id: op
  call: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  data: '0x983d2737'
  is: '0x000000000000000000000000c29809fb4cd06dd1fcaa9e77dc8f46134ecdf56b'
  says: OPERATOR() returns the operator key 0xc29809fb...
  for:
  - evidence-1
  - what
- id: op-slot
  storage: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  slot: '0x0'
  is: '0x000000000000000000000000c29809fb4cd06dd1fcaa9e77dc8f46134ecdf56b'
  says: the operator is kept in storage slot 0
  for:
  - evidence-1
  - what
- id: op-code
  code: '0xc29809fb4cd06dd1fcaa9e77dc8f46134ecdf56b'
  is: empty
  says: the operator account has no code today
  for:
  - justification
- id: op-guard
  bytecode: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  has: 035f5416908133148015906109be57
  says: the signed function loads slot 0 and compares it with CALLER (offset 0x051f)
  for:
  - evidence-1
  - evidence-2
  - what
- id: sigcmp
  bytecode: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  has: 611448565b16036108ca57
  says: the address returned by the recovery routine is compared with the operator and the call reverts if they
    differ (0x0678-0x0682)
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  data: '0x60c754e7'
  is: '0x000000000000000000000000d1945bda1c461f68e0157e14c4f97ee3a6444f22'
  says: BEACON_STUB() names the stub 0xd1945bda... that wallets delegate to
  for:
  - what
- id: wallet
  code: '0x49cd4aeb26d75a321481dacb8e8eecb751908a3b'
  is: delegation
  target: '0xd1945bda1c461f68e0157e14c4f97ee3a6444f22'
  says: the wallet called in the cited transaction is an EIP-7702 delegation to the stub
  for:
  - what
- id: tx
  tx: '0xf7ace2d8a13aa1475745e7b67a2bc7793ab6620ab1fa92d526f113faeabd6026'
  to: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  ok: true
  says: a call to the signed function (0xb2e83975) succeeded
  for:
  - evidence-2
  - what
- id: replay
  replay: '0x3ed860b0ef5b8e9ac4878127b08a3af975f9be8bfb80e55b0cd73e4c9877f507'
  run: eip8151
  ok: true
  says: a real call to the signed function still succeeds under EIP-8151 while the operator has no code
  for:
  - justification
- id: setop-sel
  selector: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  fn: setOperator(address)
  says: the code has setOperator
  for:
  - evidence-3
- id: setop-guard
  bytecode: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  has: 7f0000000000000000000000000371d993f71eccea0c4f8ff93d74d4af3c079a726001600160a01b0316903382900361049357
  says: setOperator reverts unless CALLER is the governance address 0x0371d993...
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: setop-gov
  call: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  data: '0xb3ab15fb000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0371d993f71eccea0c4f8ff93d74d4af3c079a72'
  is: 0x
  says: governance can call setOperator with a new key
  for:
  - action
  - admin
  - evidence-3
  - justification
  - upgradeable
  - what
- id: setop-other
  call: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  data: '0xb3ab15fb000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc29809fb4cd06dd1fcaa9e77dc8f46134ecdf56b'
  reverts_with: '0x1ed2b3b3'
  says: the operator itself cannot call setOperator
  for:
  - action
  - evidence-3
- id: gov
  call: '0x818f0804fbb93f4279529fd7474db6d7a65167db'
  data: '0x14627834'
  is: '0x0000000000000000000000000371d993f71eccea0c4f8ff93d74d4af3c079a72'
  says: GOVERNANCE() returns 0x0371d993...
  for:
  - action
  - admin
  - evidence-3
  - justification
  - upgradeable
  - what
- id: threshold
  call: '0x0371d993f71eccea0c4f8ff93d74d4af3c079a72'
  fn: getThreshold()(uint256)
  is: 2
  says: the governance Safe needs 2 signatures
  for:
  - action
  - evidence-3
- id: owners
  call: '0x0371d993f71eccea0c4f8ff93d74d4af3c079a72'
  fn: getOwners()(address[])
  is:
  - '0x85b6daf68f5a819a6c2c4a3459b690085abe5cd1'
  - '0xeb56b7567e6ac7f1d8d699aa73ea3f0ed593312b'
  - '0xbfbc95038f5a513e08a310435c16cfc4124480cd'
  says: the governance Safe has 3 owners
  for:
  - evidence-3
- id: version
  call: '0x0371d993f71eccea0c4f8ff93d74d4af3c079a72'
  fn: VERSION()(string)
  is: 1.4.1
  says: governance is a Safe 1.4.1
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-818f0804, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the operator does not sign every call; execute(address,bytes) runs calls on the wallets
    with only a CALLER check; what-2/direct-path: if the operator takes code, the status manager can still set a
    wallet''s status to 2 and the operator can call execute without a signature; the card should say only the signed
    route is lost; action: rotating the operator is needed only for the signed route; the card should mention the
    setWalletStatus + execute path; cold read: the card does not say whose fu (the card was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EIP-7702 wallet executor: its signed route needs the stored operator to send and sign;
    governance (a 2-of-3 Safe) can replace the operator with setOperator: INFORMATIONAL under PQ-17 (was LOW). Corrections
    after the refuter: the operator can still run allowed wallets'' calls unsigned via execute once a status manager
    allows them, so only the signed route is lost; resubmitted and accepted.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0xb2e83975 requires CALLER == slot 0 operator and recovered signer == it (0x0525, 0x067c-0x0682); setOperator gated to GOVERNANCE Safe 2/3; execute (0x0d42) is operator-only and unsigned"
  claims: "96d1196166a1c7e738ee23fdba01914664cd99bbe365e84f704132aeb43f0cb0"
related: []
---

## What happens

This contract runs calls on EIP-7702 wallets; one route needs the stored operator to send and sign each call with ECDSA. If the operator's account takes real code, that route fails, but the operator can still run allowed wallets' calls unsigned. Governance can replace it.

## Evidence

- [Its code](https://etherscan.io/address/0x818f0804fbb93f4279529fd7474db6d7a65167db#code) requires the sender to be the stored operator and the recovered ECDSA signer to equal it.
- [A transaction](https://etherscan.io/tx/0xf7ace2d8a13aa1475745e7b67a2bc7793ab6620ab1fa92d526f113faeabd6026) of the operator through the signed function succeeds.
- [setOperator](https://etherscan.io/address/0x818f0804fbb93f4279529fd7474db6d7a65167db#code) accepts only the governance contract, a Safe of 2 of 3 owners.

## Reviewer notes

### Mechanism

Unverified code. Selector 0xb2e83975 (wallet, call data, kind, a bytes32, nonce, deadline, signature): at 0x051f it loads slot 0 (the operator, also returned by OPERATOR()) and reverts unless CALLER equals it and it is nonzero; it then checks the pause bit, that the wallet's code is an EIP-7702 delegation with EXPECTED_DELEGATION_CODEHASH (to the stub returned by BEACON_STUB()), the deadline, the wallet's status and the per-wallet nonce, builds an EIP-712 digest, recovers it through the precompile with all gas (0x1448-0x14ba, PUSH1 1 GAS STATICCALL) and reverts at 0x067c-0x0682 unless the recovered address equals the operator kept on the stack. It then sets the wallet's status and calls the wallet with the data. setOperator (0xb3ab15fb, at 0x0341) reverts with 0x1ed2b3b3 unless CALLER is the immutable GOVERNANCE (0x0371d993...), and writes slot 0. GOVERNANCE is a Safe proxy (VERSION 1.4.1, threshold 2 of 3 owners). The operator 0xc29809fb... has no code at the block and is the recovered address in the study's traces.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: the signed function only compares the recovered address with the operator (0x067c-0x0682); there is no isValidSignature call in the code.
- Ruled out: a break with nobody migrating: the recovery forwards all gas, and the listed replay of 0x3ed860b0... under EIP-8151 succeeds.
- Ruled out: a direct path: execute (0x1cff79cd, at 0x0d42) lets the operator call a delegated wallet without a signature, but its path writes no wallet status (its only SSTORE is the reentrancy flag), so it does not replace the signed function's status change.
- Ruled out: the other address of the code family is not part of this card; its operator and governance can differ.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
