---
id: nftwithdrawal-2ea023cd-rotate-signer-before-migrating
format: 2
title: 'NFTWithdrawal: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba'
  name: NFTWithdrawal
  code: verified
  code_url: https://etherscan.io/address/0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35f815a52314270ccb46e06ab095aaa4e588ef9f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba'
  file: NFTWithdraw.sol
  line: 59
  has: return ECDSA.recover(_hashNFTBillCallData(data), data.signature) == cSigner;
  says: isNFTBillCallDataValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba'
  file: NFTWithdraw.sol
  line: 66
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba'
  fn: getSigner()(address)
  is: '0x876e3760e7045e00dc28485256a04959faf8257e'
  says: The signer it keeps in storage is 0x876e3760e7045e00dc28485256a04959faf8257e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x876e3760e7045e00dc28485256a04959faf8257e'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: NFTWithdraw.sol:59 compares ECDSA.recover with stored cSigner, no 1271 selector; setSigner (line 66) is onlyOwner with a live owner; getSigner is 0x876e\u2026257e with no code."
  claims: "20d9e94a84a3edbc8449f542e31b9b29c390737211ea7e8057db110921722612"
related: []
---

## What happens

NFTWithdrawal checks an ECDSA signature in isNFTBillCallDataValid and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [isNFTBillCallDataValid](https://etherscan.io/address/0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x2ea023cd5a3f23fd35496cb5df6b0e302b63f3ba#code) changes the signer; only the owner can call it.
- The signer at the block is [0x876e…257e](https://etherscan.io/address/0x876e3760e7045e00dc28485256a04959faf8257e), an account without code.

## Reviewer notes

### Mechanism

isNFTBillCallDataValid (NFTWithdraw.sol, line 58) recovers a signer on line 59 and tests it on line 59 against the signer it keeps in storage (getSigner() returns 0x876e3760e7045e00dc28485256a04959faf8257e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (NFTWithdraw.sol, line 66) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
