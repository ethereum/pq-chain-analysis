---
id: multitokenpaymaster-5e6ce32b-rotate-signer-before-migrating
format: 2
title: Paymaster refuses sponsored operations if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Sponsorship needs the stored verifying signer's ECDSA signature; the owner can replace that key before
  it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990'
  name: MultiTokenPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990#code
  copies: 1
  upgradeable: 'no'
  admin: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the verifying signer with setVerifyingSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: compare
  source: '0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990'
  file: src/MultiTokenPaymaster/MultiTokenPaymaster.sol
  lines:
  - 394
  - 404
  has: if (verifyingSigner != _hash.recover(signature)) {
  says: the recovered address must equal the stored verifying signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-field
  source: '0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990'
  file: src/MultiTokenPaymaster/MultiTokenPaymaster.sol
  line: 55
  has: address public verifyingSigner;
  says: the signer is one address kept in storage
  for:
  - notes
- id: setter
  source: '0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990'
  file: src/MultiTokenPaymaster/MultiTokenPaymaster.sol
  lines:
  - 133
  - 141
  has: function setVerifyingSigner(address _newVerifyingSigner) external payable onlyOwner {
  says: the owner replaces the verifying signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990'
  fn: owner()(address)
  is: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  says: the owner that can rotate the signer at the block
  for:
  - action
  - justification
- id: signer-now
  call: '0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990'
  fn: verifyingSigner()(address)
  is: '0x630856be5ac2dfe63b6ae944226b369fb1e3b848'
  says: the signer set at the block
  for:
  - evidence-2
  - what
- id: entry
  source: '0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990'
  file: src/MultiTokenPaymaster/BasePaymaster.sol
  lines:
  - 37
  - 43
  has: function validatePaymasterUserOp(
  says: the EntryPoint calls this check for each sponsored operation
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990'
  file: src/MultiTokenPaymaster/MultiTokenPaymaster.sol
  lines:
  - 191
  - 194
  has: function withdrawTo(address payable withdrawAddress, uint256 amount) public onlyOwner nonReentrant {
  says: the owner takes the paymaster's gas balance, so the funds it holds are the operator's
  for:
  - whose
- id: live
  tx: '0xf2d28a0a1870ff99bd1165d3c346ea3b32bed0f01d83bfe7be2e55af296d85a2'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a user operation that used this paymaster succeeded at block 26,346,784
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x09fd4f6088f2025427ab1e89257a44747081ed59"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e6ce32b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An ERC-4337 paymaster that sponsors a user operation only when the paymaster signature recovers
    to the stored verifyingSigner (line 401), which setVerifyingSigner replaces under onlyOwner. PQ-17 migration
    notice: if the signer''s account takes real code the operation is refused until the owner sets a new key; the
    severity moves from the study''s LOW to INFORMATIONAL. The refuter agreed, confirmed the signer and owner at
    the block, and read the study''s replays (the delegated signer passes, the real-code signer fails). The money
    the paymaster holds is the operator''s: withdrawTo and the withdrawERC20 functions are onlyOwner.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp compares the recovered signer with the stored verifyingSigner, setVerifyingSigner rotates it under a live owner, and the replay shows the signer-with-code failure"
  claims: "03fc5db2d71b91ed9819fd22905e3573d17c0b0426d173a67a1d0f0a8044e713"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "c4d18a9760a4b75ff292e836d41fcb71b804919a3d0c3be21058b4f6a1e8f849"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "9d57d349d2d682758b10ddcfa5e6b732ace4f6b31715e77613f90cfb14cec09f"
related: []
---

## What happens

This paymaster pays gas for operations it signed: it requires the stored verifying signer. If that key takes real code, recovery returns nothing and sponsoring stops until the owner sets a new signer: the recovery runs before any code of the signer.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990#code) recovers the paymaster signature and compares it with the stored verifying signer.
- [setVerifyingSigner](https://etherscan.io/address/0x5e6ce32bb6fa47001cf87f2f9e07d5fd3de57990#code) lets the owner replace that key; at the block the signer is 0x6308…b848.
- A sponsored operation passed this check in [transaction 0xf2d2…85a2](https://etherscan.io/tx/f2d28a0a1870ff99bd1165d3c346ea3b32bed0f01d83bfe7be2e55af296d85a2) at block 26,346,784.

## Reviewer notes

### Mechanism

The EntryPoint calls validatePaymasterUserOp (BasePaymaster.sol line 37), which reaches MultiTokenPaymaster._validatePaymasterUserOp: it parses paymasterAndData, hashes the user operation with toEthSignedMessageHash (line 394) and requires verifyingSigner == _hash.recover(signature) (line 401). On a mismatch it returns SIG_VALIDATION_FAILED instead of reverting, so the operation is refused rather than sponsored. verifyingSigner is a public storage variable (line 55) that setVerifyingSigner replaces under onlyOwner (lines 133-141). The constructor sets it (line 120). No SignatureChecker and no ERC-1271 path is used: the comparison is against the stored address only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the function compares ECDSA.recover's answer with the stored address (line 401) and calls no signature check on that address.
- Ruled out: no way to rotate the key: setVerifyingSigner (lines 133-141) writes it under onlyOwner, and owner() returns 0x09FD4F6088f2025427AB1e89257A44747081Ed59 at the block, a live account.
- Ruled out: a closed path: a user operation that used this paymaster succeeded at block 26,346,784, and the contract has no pause or end state.
- Ruled out: a proxy or a retired copy: the address runs its own 7,103 bytes of verified code, and the dossier lists no other address of its code.
- Ruled out: a fault usable today: the signer is a delegated account (EIP-7702), which EIP-8151 still recovers, so nothing breaks before a migration.
- Covered: the owner 0x09fd…ed59 replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
