---
id: cybersyndicate-165192f8-rotate-signer-before-migrating
format: 2
title: 'CyberSyndicate: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x165192f89ea752f597203eeb14e8f5538bce799d'
  name: CyberSyndicate
  code: verified
  code_url: https://etherscan.io/address/0x165192f89ea752f597203eeb14e8f5538bce799d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf671e064e69270a1b11414800eb6cfb74dc43b02'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with set_signer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x165192f89ea752f597203eeb14e8f5538bce799d'
  file: gist-d2f70a9896f97e601a81f22425fca081/contracts/NFT.sol
  line: 201
  has: address recoveredSigner = verifySignature(_signedMessageHash, _signature);
  says: purchaseWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x165192f89ea752f597203eeb14e8f5538bce799d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x165192f89ea752f597203eeb14e8f5538bce799d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x165192f89ea752f597203eeb14e8f5538bce799d'
  file: gist-d2f70a9896f97e601a81f22425fca081/contracts/NFT.sol
  line: 202
  has: require(recoveredSigner == signer, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x165192f89ea752f597203eeb14e8f5538bce799d'
  file: gist-d2f70a9896f97e601a81f22425fca081/contracts/NFT.sol
  line: 180
  has: function set_signer
  says: set_signer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x165192f89ea752f597203eeb14e8f5538bce799d'
  fn: signer()(address)
  is: '0x99cfaf9b05f9ab63af19764a814c6430da11a0c4'
  says: The signer it keeps in storage is 0x99cfaf9b05f9ab63af19764a814c6430da11a0c4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x99cfaf9b05f9ab63af19764a814c6430da11a0c4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: purchaseWhitelist checks the ecrecover result against the stored signer (NFT.sol:201-202, 247) with no ERC-1271 path; the owner can rotate it with set_signer (line 180); signer 0x99cf\u2026a0c4 has no code."
  claims: "25ecdc9cc341fc52d7a3a17249234258495499f6f8b8d34d3a88abfc05bc7e36"
related: []
---

## What happens

CyberSyndicate accepts a call to purchaseWhitelist only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. set_signer changes the signer.

## Evidence

- [purchaseWhitelist](https://etherscan.io/address/0x165192f89ea752f597203eeb14e8f5538bce799d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [set_signer](https://etherscan.io/address/0x165192f89ea752f597203eeb14e8f5538bce799d#code) changes the signer; only the owner can call it.
- The signer at the block is [0x99cf…a0c4](https://etherscan.io/address/0x99cfaf9b05f9ab63af19764a814c6430da11a0c4), an account without code.

## Reviewer notes

### Mechanism

purchaseWhitelist (gist-d2f70a9896f97e601a81f22425fca081/contracts/NFT.sol, line 186) recovers a signer on line 201 and tests it on line 202 against the signer it keeps in storage (signer() returns 0x99cfaf9b05f9ab63af19764a814c6430da11a0c4). Neither isValidSignature selector is in the code, so that account is never asked. set_signer (gist-d2f70a9896f97e601a81f22425fca081/contracts/NFT.sol, line 180) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
