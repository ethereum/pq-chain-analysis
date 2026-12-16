---
id: regularbingo-a99cab29-signed-shortcut-lost
format: 2
title: Delegation by signature is recovered with ECDSA
status: confirmed
severity: INFORMATIONAL
justification: delegateBySig recovers the signer with ECDSA; delegate declares the same delegation for the caller.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  name: RegularBingo
  code: verified
  code_url: https://etherscan.io/address/0xa99cab29165914300c9ec34c87a33e89c9f38769#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: decl
  source: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  file: contracts/bingo/RegularBingo.sol
  line: 27
  has: contract RegularBingo is ERC721,
  says: the contract declaration line
  for:
  - name
- id: sig-head
  source: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 103
  has: function delegateBySig(
  says: header line of delegateBySig
  for:
  - evidence-1
  - justification
  - what
- id: sig-body
  source: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 103
  - 120
  has: address signer = ECDSA.recover(
  says: the whole body of delegateBySig recovers the signer with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA's recover for v, r, s uses ecrecover
  for:
  - justification
  - what
- id: sig-act
  source: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 119
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates for the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: del-head
  source: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 95
  has: function delegate(address delegatee)
  says: header line of delegate
  for:
  - evidence-2
  - justification
  - what
- id: del-sender
  source: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 96
  has: address account = _msgSender();
  says: delegate takes the caller as the account
  for:
  - evidence-2
  - justification
  - what
- id: del-act
  source: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 97
  has: _delegate(account, delegatee);
  says: delegate delegates for the account that called it
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 1626ba7e is absent from the runtime code
  for:
  - what
- id: no-permit
  selector: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the permit selector is absent from the runtime code
  for:
  - notes
- id: paused
  call: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: valid
  call: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 0
  - 4102444800
  - 28
  - '0x6121d6f5a4945ea5230626c8064108f9a913b8a68a51066f186d1ec81e1db5ab'
  - '0x7e7b19fdc22b09d222e9091c7ae0496205c598c6364681aaf7aff7311a58e7a3'
  is: 0x
  says: a signature from a test key, nonce 0, returns without reverting
  for:
  - what
- id: bad-nonce
  call: '0xa99cab29165914300c9ec34c87a33e89c9f38769'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000d1'
  - 1
  - 4102444800
  - 28
  - '0x6121d6f5a4945ea5230626c8064108f9a913b8a68a51066f186d1ec81e1db5ab'
  - '0x7e7b19fdc22b09d222e9091c7ae0496205c598c6364681aaf7aff7311a58e7a3'
  reverts_with: 'Votes: invalid nonce'
  says: 'the same call with nonce 1 reverts with Votes: invalid nonce'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xa99cab29, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: delegateBySig recovers the signer with ECDSA; delegate declares the same
    delegation for the caller.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Votes.sol:103-120 delegateBySig recovers via ECDSA.recover (ecrecover, ECDSA.sol:152) and delegates for signer; delegate (95-97) does it for caller; valid call runs live."
  claims: "9e949020e27544fbdf387230b369f97b3b58ad1c4b10a68095c8ddfed86c72eb"
related: []
---

## What happens

delegateBySig recovers its signer with ECDSA and delegates that signer's votes. delegate does the same delegation for the caller. paused() reads false; a signature from a test key is accepted, and the same call with another nonce reverts.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xa99cab29165914300c9ec34c87a33e89c9f38769#code) calls ECDSA.recover, then delegates for the signer it returns.
- [delegate](https://etherscan.io/address/0xa99cab29165914300c9ec34c87a33e89c9f38769#code) delegates for the caller.

## Reviewer notes

### Mechanism

sig-head and sig-body read delegateBySig, which recovers (ecdsa) and delegates for the recovered signer (sig-act); del-head, del-sender and del-act read delegate, which delegates for the caller. no-1271 and no-permit read the runtime code. valid and bad-nonce run delegateBySig at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: sig-body holds no isValidSignature call; no-1271 shows the selector absent from the runtime code.
- Ruled out: a permit function: no-permit shows its selector absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
