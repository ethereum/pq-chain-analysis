---
id: locker-b4c5b523-rotate-signer-before-migrating
format: 2
title: Locker's signature check stops accepting a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: No signer is set today; a future signer that moves to real code fails unless the owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  name: Locker
  code: verified
  code_url: https://etherscan.io/address/0xb4c5b5235b98114e9dc227b54e088c11680b2385#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1361
impact: liveness
action: Replace the signer with setERC1271Signer before the signer's account moves to real code, once a signer is
  set.
evidence_level: source
checks:
- id: answer
  source: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  file: src/contracts/utils/AirdropRecipient.sol
  lines:
  - 72
  - 77
  has: SignatureCheckerLib.isValidSignatureNow(erc1272Signer, hash, signature)
  says: isValidSignature checks the signature for the stored erc1272Signer and returns 0xffffffff when it fails
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  file: src/contracts/utils/AirdropRecipient.sol
  lines:
  - 85
  - 87
  has: function setERC1271Signer(address _signer) external onlyOwner {
  says: the owner replaces the signer with setERC1271Signer
  for:
  - action
  - evidence-2
  - justification
- id: custody
  source: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  file: src/contracts/Locker.sol
  line: 24
  has: Holds every ERC721 deposited through the protocol
  says: the Locker holds the NFTs users deposit
  for:
  - what
  - whose
- id: lib-unset
  source: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 40
  has: for { signer := shr(96, shl(96, signer)) } signer {} {
  says: a zero signer skips every check, so the result is false
  for:
  - what
- id: lib-ecdsa
  source: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 65
  - 78
  has: 1, // Address of `ecrecover`.
  says: the library first recovers the signer with ecrecover and accepts a match
  for:
  - what
- id: lib-1271
  source: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 88
  - 110
  has: let f := shl(224, 0x1626ba7e)
  says: only after ECDSA fails does the library ask the signer through ERC-1271
  for:
  - what
- id: signer-unset
  call: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  fn: erc1272Signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - justification
  - what
- id: reject-now
  call: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  is: '0xffffffff'
  says: with no signer set, isValidSignature returns 0xffffffff
  for:
  - what
- id: owner
  call: '0xb4c5b5235b98114e9dc227b54e088c11680b2385'
  fn: owner()(address)
  is: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
  says: the owner who can set the signer
  for:
  - action
  - evidence-2
- id: owner-safe
  code: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
  is: contract
  says: the owner is a contract, not an unset or dead address
  for:
  - action
  - evidence-2
  - justification
- id: owner-safe-proxy
  bytecode: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
  has: a619486e
  says: the owner's code is the Safe proxy, which answers masterCopy()
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4c5b523, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Locker: isValidSignature via Solady SignatureCheckerLib, no signer set (dormant), owner Safe
    can set one; PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Locker: isValidSignature via Solady SignatureCheckerLib, no signer set (dormant), owner Safe can set one; PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "90c0508e1c54ceb86fb92fe0920a1d005f29b0d6af4ddac181eed48e3a9527c7"
related: []
---

## What happens

The Locker holds NFTs deposited by users and answers ERC-1271 signature checks for a stored signer, recovered with ECDSA first. No signer is set today, so every check fails. A signer whose account takes real code stops counting unless that code answers ERC-1271.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xb4c5b5235b98114e9dc227b54e088c11680b2385#code) checks signatures for the stored erc1272Signer and returns 0xffffffff when they fail.
- [setERC1271Signer](https://etherscan.io/address/0xb4c5b5235b98114e9dc227b54e088c11680b2385#code) lets the owner, a Safe multisig, replace the signer.

## Reviewer notes

### Mechanism

isValidSignature (AirdropRecipient, lines 72-77) calls Solady SignatureCheckerLib.isValidSignatureNow(erc1272Signer, hash, signature) and returns 0x1626ba7e on success, 0xffffffff otherwise; it never reverts on a failed check. Solady's library (a version at or after 0.0.134, per its own notes) skips everything when the signer is zero (line 40), then tries ecrecover for 64- and 65-byte signatures (lines 44-84) and only then calls the signer's ERC-1271 isValidSignature (lines 88-110). Under EIP-8151 ecrecover returns nothing for a signer with real code, so its ECDSA signature fails and only its own ERC-1271 answer counts; an EIP-7702 delegation still recovers. erc1272Signer is zero at the block, so the path is dormant: every call returns 0xffffffff. The only guard is erc1272Signer; its setter setERC1271Signer (lines 85-87) is onlyOwner, and the owner is a Safe proxy at 0x0646441c3ec556c1994420c3f9b0f31279befb6e, so the owner can open the path and replace the key at any time. The function is a view: nothing moves through it in this contract; it lets off-chain or on-chain ERC-1271 consumers treat the Locker as a signer (its comments say for airdrop claims).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A code-first check: Solady's SignatureCheckerLib tries ECDSA before ERC-1271 (lines 44-110), unlike OpenZeppelin 5.1+ SignatureChecker, so a migrated signer's plain ECDSA signature stops counting.
- Ruled out: A path closed for good: erc1272Signer is unset, but the owner, a live Safe with code, can set it with setERC1271Signer, so the path is dormant, not closed.
- Ruled out: A direct-call alternative (PQ-19): isValidSignature is the only way the Locker answers for a signature; there is no on-chain approval beside it.
- Ruled out: A fixed gas amount: the library calls ecrecover with gas(), all remaining gas (lines 68-76).
- Ruled out: Copies, proxies or clones of this code: the dossier lists no copies and the scan's family has one address; the address is not a proxy (upgradeable: no).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
