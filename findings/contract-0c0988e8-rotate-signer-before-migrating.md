---
id: contract-0c0988e8-rotate-signer-before-migrating
format: 2
title: ERC-1271 validator trusts its owner key, which must rotate first
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can then no longer sign for the contract.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  code: bytecode
  code_url: https://etherscan.io/address/0x0c0988e882ceffff0f8da4a645759265d2ca51a5#code
  proxy_of: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x157875c30f83729ce9c1e7a1568ec00250237862'
value:
  usd: 1995
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Move ownership to a new key (transferOwnership, then acceptOwnership from that key) before the owner's account
  takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  fn: owner()(address)
  is: '0x157875c30f83729ce9c1e7a1568ec00250237862'
  says: the proxy's owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: eoa
  code: '0x157875c30f83729ce9c1e7a1568ec00250237862'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: erc1271
  selector: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has the ERC-1271 entry point
  for:
  - what
- id: xfer
  selector: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  fn: transferOwnership(address)
  says: the implementation can hand ownership to a new address
  for:
  - action
- id: cmp
  bytecode: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  has: 6001600160a01b0316826001600160a01b0316148061167057506001600160a01b0382165f90
  says: a recovered address is accepted when equal to the owner, or else when set in the stored mapping
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  has: 016020604051602081039080840390855afa158015612720573d5f803e3d5ffd
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: accept
  selector: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  fn: acceptOwnership()
  says: the new owner must call acceptOwnership to finish a transfer
  for:
  - action
- id: slot
  storage: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0x000000000000000000000000157875c30f83729ce9c1e7a1568ec00250237862'
  says: the storage slot the implementation reads for the owner holds the proxy's owner
  for:
  - action
  - what
- id: own-ov
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  fn: owner()(address)
  is: '0xeb4665750b1382df4aebf49e04b429aaac4d9929'
  override:
    '0x0c0988e882ceffff0f8da4a645759265d2ca51a5':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x000000000000000000000000eb4665750b1382df4aebf49e04b429aaac4d9929'
  says: with that slot set to a throwaway key's address, owner() returns that address
  for:
  - action
  - what
- id: sig-ok
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000309'
  - '0x38b2b0cf6e9e3ed0047e8755ab2f73b48c717813890de52c4f0dcaf3b22870d54706d89fca66d8291edc06ce21527360fc16166b8ddc75b56a7c5ad00f4521771b'
  is: '0x1626ba7e'
  override:
    '0x0c0988e882ceffff0f8da4a645759265d2ca51a5':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x000000000000000000000000eb4665750b1382df4aebf49e04b429aaac4d9929'
  says: with that slot set to the throwaway key's address, that key's signature over a hash gets the ERC-1271 success
    value
  for:
  - action
  - justification
  - what
- id: sig-no
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000309'
  - '0x38b2b0cf6e9e3ed0047e8755ab2f73b48c717813890de52c4f0dcaf3b22870d54706d89fca66d8291edc06ce21527360fc16166b8ddc75b56a7c5ad00f4521771b'
  is: '0xffffffff'
  override:
    '0x0c0988e882ceffff0f8da4a645759265d2ca51a5':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x000000000000000000000000000000000000000000000000000000000000dead'
  says: with that slot set to another address, the same signature is refused
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r2-0c0988e8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated to INFORMATIONAL PQ-17 (a proxy of the unverified implementation d7f1785f): the proxy
    answers ERC-1271 for its owner EOA''s signature (a differential check shows the owner slot is what is compared);
    the owner can replace itself with transferOwnership and acceptOwnership first; unverified code, a bytecode-level
    candidate; who is in the stored mapping needs event logs (open question).'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-slot differential calls (sig-ok accepts, sig-no refuses) plus cmp/rec/owner/eoa show an ERC-1271 check on the owner EOA's ecrecover; owner is codeless at the block"
  claims: "4b15f28223241298082cd98561d36e146a81bff1e475a20244890f6b95ab2770"
related: []
---

## What happens

This contract answers ERC-1271 requests with the success value when a signature recovers to its owner or to an account in a stored mapping. The owner is an ordinary account today. If it takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0xcb7c223957da7ff75d65b502acf6be4a74c3193a#code) recovers the signer by ECDSA and compares it with the owner or a stored mapping.
- [Owner](https://etherscan.io/address/0x157875c30f83729ce9c1e7a1568ec00250237862) of the proxy at block 26,438,999 is an account with no code.

## Reviewer notes

### Mechanism

Decompiled reading of the unverified implementation. isValidSignature (0x1626ba7e) recovers the signer with the ecrecover precompile, forwarding all gas, and returns the magic value when the recovered address equals owner() or is accepted by a stored mapping. transferOwnership (two-step) replaces the owner; the new owner calls acceptOwnership. The proxy's owner is an EOA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for the recovery: the precompile gets all remaining gas (the STATICCALL is preceded by GAS).

### Questions

- Which accounts does the stored mapping that the signature check reads accept, and which function sets it? Needs logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
