---
id: tornomytokengateway-6f9967a8-rotate-signer-before-migrating
format: 2
title: 'TornomyTokenGateway: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  name: TornomyTokenGateway
  code: verified
  code_url: https://etherscan.io/address/0x6f9967a8491920e1d365a333bc95fb8419522ee5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77c102a83f13d0f9824a1e3831c01756862940f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateMintAuthority before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  file: TornomyTokenGateway.sol
  line: 1662
  has: address signer = ECDSA.recover(ethSignedMessageHash, _sig);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  file: TornomyTokenGateway.sol
  line: 1663
  has: return mintAuthority == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  file: TornomyTokenGateway.sol
  line: 1498
  has: function updateMintAuthority
  says: updateMintAuthority changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  fn: mintAuthority()(address)
  is: '0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8'
  says: The signer it keeps in storage is 0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: entry
  selector: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  fn: mint(string,address,uint256,bytes32,bytes)
  says: the code has mint, the function the signed path enters through
  for:
  - notes
- id: guard-none
  source: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  file: TornomyTokenGateway.sol
  lines:
  - 1549
  - 1609
  has: function mint
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: guard
  source: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  file: TornomyTokenGateway.sol
  line: 1500
  has: onlyOwnerOrMintAuthority
  says: updateMintAuthority is guarded by onlyOwnerOrMintAuthority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-def
  source: '0x6f9967a8491920e1d365a333bc95fb8419522ee5'
  file: TornomyTokenGateway.sol
  lines:
  - 1443
  - 1446
  has: msg.sender == mintAuthority || msg.sender == owner()
  says: the guard allows the owner or the current mint authority to call updateMintAuthority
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
- who: r-6f9967a8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TornomyTokenGateway: verifySignature recovers an ECDSA signer and compares it with the stored mintAuthority,
    so a signer account with real code is refused until the key is replaced; INFORMATIONAL migration notice, PQ-17.
    Fix: call updateMintAuthority before the signer moves its account to real code. Correction: the recipe''s evidence-2
    said only the owner could call updateMintAuthority, but the modifier onlyOwnerOrMintAuthority (lines 1443-1446,
    1500) lets the current mint authority call it too; the verifier rejected that sentence, I corrected it and added
    guard checks, the refuter agreed with the corrected card, and the check accepted it.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature compares ECDSA.recover to stored mintAuthority (TornomyTokenGateway.sol:1662-1663); updateMintAuthority (1498-1500) rotates it; signer 0xabe4\u20260fa8 codeless."
  claims: "e4f7c9278111790d66cfa8cad5fe2fd884637615e2179c21b57c757fd589b23f"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature compares ECDSA.recover to stored mintAuthority (TornomyTokenGateway.sol:1662-1663); updateMintAuthority (1498-1500) rotates it; signer 0xabe4\u20260fa8 codeless."
  claims: "e4f7c9278111790d66cfa8cad5fe2fd884637615e2179c21b57c757fd589b23f"
related: []
---

## What happens

TornomyTokenGateway checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateMintAuthority changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x6f9967a8491920e1d365a333bc95fb8419522ee5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateMintAuthority](https://etherscan.io/address/0x6f9967a8491920e1d365a333bc95fb8419522ee5#code) changes the signer; the owner or the current signer can call it.
- The signer at the block is [0xabe4…0fa8](https://etherscan.io/address/0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8), an account without code.

## Reviewer notes

### Mechanism

verifySignature (TornomyTokenGateway.sol, line 1656) recovers a signer on line 1662 and tests it on line 1663 against the signer it keeps in storage (mintAuthority() returns 0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8). Neither isValidSignature selector is in the code, so that account is never asked. updateMintAuthority (TornomyTokenGateway.sol, lines 1498-1500) writes it and is guarded by onlyOwnerOrMintAuthority (lines 1443-1446: msg.sender == mintAuthority || msg.sender == owner()). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through mint is open at the block: no guard on stored state stands between it and the recovery. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Only the owner can call updateMintAuthority: false. The modifier onlyOwnerOrMintAuthority (lines 1443-1446) lets the current mint authority call it too (line 1500), so the signer can rotate its own key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
