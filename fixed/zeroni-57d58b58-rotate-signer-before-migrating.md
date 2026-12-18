---
id: zeroni-57d58b58-rotate-signer-before-migrating
format: 2
title: "Voucher mints stop if the voucher signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  name: "Zeroni"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57d58b5841ea8f421f20b0dd8641a5bdabc12052#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaeacc629afd2f18a83dcb68fa97463e2ffa7839f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh voucher signer with setVoucherSigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  file: Zeroni.sol
  line: 249
  has: 'return signer == voucherSigner;'
  says: the voucher check recovers the signer with ECDSA and returns whether it equals the stored voucherSigner
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: phase-gate
  source: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  file: Zeroni.sol
  line: 146
  has: 'if (!_open(wl)) revert PhaseClosed();'
  says: the voucher mint's global guard is the whitelist phase window
  for: [what]
- id: wl-window
  call: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  fn: wl()(uint64,uint64,uint128,uint128,uint32)
  is: [1795979760, 1795980300, 500000000000000000, 150000000000000, 3]
  says: the whitelist phase ran from 1795979760 to 1795980300, which ended before the block, so it is closed
  for: [what]
- id: phase-closed
  call: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  fn: mintWhitelist(uint32,uint32,uint64,bytes)
  args: [1, 1, 0, "0x"]
  reverts_with: "0xc75933e7"
  says: the voucher mint reverts with the PhaseClosed error (0xc75933e7) at the block, so the signed path is dormant
  for: [what]
- id: reopen
  source: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  file: Zeroni.sol
  lines: [254, 258]
  has: 'if (isWhitelist) wl = p; else pub = p;'
  says: the owner can open a new whitelist phase, so the path is reopenable
  for: [what, action]
- id: signer-key
  call: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  fn: voucherSigner()(address)
  is: "0xe1d04a10cc79bbebd88fffeac6fd94b44edd00de"
  says: the stored voucher signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0xe1d04a10cc79bbebd88fffeac6fd94b44edd00de"
  is: empty
  says: the voucher signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  file: Zeroni.sol
  line: 291
  has: 'function setVoucherSigner(address s) external onlyOwner {'
  says: setVoucherSigner replaces the signer and only the owner can call it
  for: [action, evidence-2, justification]
- id: owner
  call: "0x57d58b5841ea8f421f20b0dd8641a5bdabc12052"
  fn: owner()(address)
  is: "0xaeacc629afd2f18a83dcb68fa97463e2ffa7839f"
  says: the owner who can set a fresh signer or open a new phase
  for: [action, justification]
sources:
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "skylenet:T-01a261d8-cdfb-7694-8f39-e9ea814d49bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover line, the closed phase window, the PhaseClosed revert, the reopen path, the plain-key signer and the owner-only setter all read as the card states."
  claims: "51bad1ed56bcda28b3c488261d5faaa2e234b64ac30d71342b931a117b085d70"
related: []
---

## What happens

This NFT sale mints with a voucher only when the voucher's signature recovers to its voucher signer key. The path is dormant at the block: the whitelist phase is closed and the mint reverts PhaseClosed. If that key's account takes real code, voucher mints stop until the owner sets another signer.

## Evidence

- [the voucher check](https://etherscan.io/address/0x57d58b5841ea8f421f20b0dd8641a5bdabc12052#code) recovers the signer with ECDSA and returns whether it equals voucherSigner (line 249).
- [the contract](https://etherscan.io/address/0x57d58b5841ea8f421f20b0dd8641a5bdabc12052#readContract) names its voucher signer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

_validVoucher (contracts/Zeroni.sol, line 239) recovers at line 248 and returns signer == voucherSigner (line 249). The voucher mint's global guard is the whitelist phase window (line 146, _open at lines 236-237); it is closed at the block and the mint reverts PhaseClosed. setPhase (line 254, onlyOwner) can open a new whitelist phase, so the path is reopenable. setVoucherSigner (line 291, onlyOwner) writes the signer; owner() is 0xaEAc...839f. Under EIP-8151 a signer whose account has real code is not recovered, so every voucher is refused.

### Checks

- Header facts at block 26,590,000; row 635 of the post-snapshot rows (#465, task #1437), family 0xbeef8a80.
- voucherSigner() is 0xe1D0...00de, a plain key with nonce 0; the owner is a plain key.
- wl() runs from 1795979760 to 1795980300 and the mint reverts PhaseClosed at the block, so the signed path is dormant; setPhase can reopen it.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (the whitelist phase is closed, the mint reverts PhaseClosed, the stored signer is a plain key) and filed from checks re-run there.
