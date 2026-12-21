---
id: contract-b105616e-rotate-signer-before-migrating
format: 2
title: BadFootball's mint signing key must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints work until the admin key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  code: bytecode
  code_url: https://etherscan.io/address/0xb105616e9ad85ad80782d554aea5867f0615696d#code
  copies: 3
  family: b2ce3e9dd31f880ea9556c34aa081fde
  upgradeable: 'no'
  admin: '0x1743a16c4a66493575869eb75458cbcf9d5e86b9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the admin key with setAdminAddress (owner only) before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: mint-entry
  bytecode: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  has: 63cb799eee14610377
  says: the dispatcher routes selector 0xcb799eee, the signed mint, to its body
  for:
  - what
- id: ecrecover
  bytecode: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  has: 600b549091506001600160a01b03808316911614610b3b57
  says: the recovered address must equal the address in storage slot 11, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: admin-key
  call: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  fn: getAdminAddress()(address)
  from: '0x1743a16c4a66493575869eb75458cbcf9d5e86b9'
  is: '0x0e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  says: the stored admin key, read as the owner, is 0x0e0e...fa72, the address recovered in the 68 mints
  for:
  - what
- id: no-1271
  selector: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function, so a key with real code is never asked
  for:
  - what
- id: setter
  bytecode: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  has: 61067d611190565b600b80546001600160a01b0319166001600160a01b0392909216919091179055565b
  says: setAdminAddress runs the owner check (0x1190) and then writes the new admin key to slot 11
  for:
  - action
  - justification
  - what
- id: owner-check
  bytecode: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  has: 6006546001600160a01b0316331461
  says: the owner check compares the caller with the address in slot 6
  for:
  - notes
- id: owner-slot
  storage: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  slot: '0x6'
  is: '0x1743a16c4a66493575869eb75458cbcf9d5e86b9'
  says: slot 6, the owner, is 0x1743...86b9
  for:
  - notes
- id: owner-eoa
  code: '0x1743a16c4a66493575869eb75458cbcf9d5e86b9'
  is: empty
  says: the owner has no code
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x1743a16c4a66493575869eb75458cbcf9d5e86b9'
  min: 13
  says: the owner has sent transactions, so it is a key that has been used
  for:
  - notes
- id: minted-now
  call: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  fn: tokensMinted()(uint256)
  is: 68
  says: 68 tokens are minted at the block
  for:
  - what
- id: minted-then
  call: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  fn: tokensMinted()(uint256)
  at: 15769104
  is: 68
  says: the count was already 68 at block 15,769,104 (17 October 2022), so no mint came after
  for:
  - what
- id: mint-tx
  tx: '0xd4e5a0e0ded220e3d29ee6f62e00210f3b1b5212d6f7834a6e23ad82ce0c8223'
  to: '0xb105616e9ad85ad80782d554aea5867f0615696d'
  ok: true
  says: a call to the signed mint succeeded in block 15,481,114
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b105616e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BadFootball''s mint signing key must be rotated before it moves to real code. BadFootball mints a
    token for a caller holding a signature from a stored admin key, checked with ECDSA. If that key''s account takes
    real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key.
    68 of 3,000 tokens are minted, none since October 2022. Replace the admin key with setAdminAddress (owner only)
    before that key''s account moves to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter
    agree.'
related: []
---

## What happens

BadFootball mints a token for a caller holding a signature from a stored admin key, checked with ECDSA. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key. 68 of 3,000 tokens are minted, none since October 2022.

## Evidence

- The [mint function](https://etherscan.io/address/0xb105616e9ad85ad80782d554aea5867f0615696d#code) recovers the signer with ECDSA and compares it with the stored admin key.
- [A signed mint](https://etherscan.io/tx/0xd4e5a0e0ded220e3d29ee6f62e00210f3b1b5212d6f7834a6e23ad82ce0c8223) went through this path.

## Reviewer notes

### Mechanism

The code is unverified; read from its disassembly. Function 0xcb799eee (nonce, signature) takes a reentrancy lock, requires tokensMinted + 1 <= 3000, requires the nonce unused, hashes caller, contract and nonce, recovers the signer through the ecrecover precompile (OpenZeppelin ECDSA, 65-byte signatures only) and requires it to equal storage slot 11, the admin key, then mints. setAdminAddress(address) (owner only, via the Ownable check) writes slot 11. No ERC-1271 call exists in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an admin key with real code: the code has no isValidSignature selector.
- Ruled out: a second mint path without the signature: no other function mints; the dispatcher has no other mint selector (the other four-byte values in the code are error selectors).
- Ruled out: owner unable to act: the owner is an account without code that has sent 13 transactions at the block.
- Ruled out: a gas or fixed-signer issue: the recovery call forwards all gas (GAS before STATICCALL) and the key is in storage, not the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
