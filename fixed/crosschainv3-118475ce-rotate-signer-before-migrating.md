---
id: crosschainv3-118475ce-rotate-signer-before-migrating
format: 2
title: 'CrosschainV3: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x118475cebe775092149fed7a3f71e7f268cf0db4'
  name: CrosschainV3
  code: verified
  code_url: https://etherscan.io/address/0xa13ca56c0853943d68828688a70d5837dc3dbb02#code
  proxy_of: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  copies: 2
  family: a8a48182d3ad262cf6aa76ef47c289d0
  upgradeable: 'yes'
  admin: '0xd99a4d39fd865068da0e7018c1bb22eaff41c7d1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer's account moves to real code, use addNodeAddr so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  file: CrosschainV3.sol
  line: 494
  has: address _nodeAddr = ecrecover(hash, _sig.v, _sig.r, _sig.s);
  says: verifySign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  file: CrosschainV3.sol
  line: 495
  has: require(_nodeAddr !=address(0),"Illegal signature");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  file: CrosschainV3.sol
  line: 305
  has: function addNodeAddr
  says: addNodeAddr changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySign ecrecovers (CrosschainV3.sol:494) and accepts only nodeAddrSta signers (496); no 1271 selector; owner-only addNodeAddr (305) changes signers, owner a live contract"
  claims: "f3d7ade85a9b0f8324e0e8f9097fb9711bd7370f260b6a88862c336c878553a7"
related: []
---

## What happens

CrosschainV3 checks an ECDSA signature in verifySign and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addNodeAddr changes who may sign.

## Evidence

- [verifySign](https://etherscan.io/address/0xa13ca56c0853943d68828688a70d5837dc3dbb02#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addNodeAddr](https://etherscan.io/address/0xa13ca56c0853943d68828688a70d5837dc3dbb02#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

verifySign (CrosschainV3.sol, line 491) recovers a signer on line 494 and tests it on line 495 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addNodeAddr (CrosschainV3.sol, line 305) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
