---
id: contract-dcbcd7c6-rotate-signer-before-migrating
format: 2
title: NFT private sale signer must be replaced before its key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5'
  code: bytecode
  code_url: https://etherscan.io/address/0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x68cf4d1c7bc31f4990e98c05d3f96c8e56225a71'
value:
  usd: 126
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new whitelist signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: mint
  selector: '0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5'
  fn: privateSaleMint(uint256,uint256,bytes)
  says: the code has privateSaleMint(uint256,uint256,bytes)
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5'
  fn: setWhitelistSigner(address)
  says: the code has setWhitelistSigner(address)
  for:
  - action
  - justification
- id: invalid
  bytecode: '0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5'
  has: 46616e7a4a6f686e4d6f74736f6e3a20496e76616c6964207369676e61747572
  says: 'the code holds the revert text ''FanzJohnMotson: Invalid signatur(e)'', split by its last byte'
  for:
  - evidence-1
  - what
- id: signer
  call: '0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5'
  fn: whitelistSigner()(address)
  is: '0x68cf4d1c7bc31f4990e98c05d3f96c8e56225a71'
  says: the stored whitelist signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5'
  fn: owner()(address)
  is: '0x68cf4d1c7bc31f4990e98c05d3f96c8e56225a71'
  says: the owner, who can call setWhitelistSigner, is the same account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eoa
  code: '0x68cf4d1c7bc31f4990e98c05d3f96c8e56225a71'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: active
  call: '0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5'
  fn: privateSaleActive()(bool)
  is: 'true'
  says: the private sale is open at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dcbcd7c6-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from a decompilation. privateSaleMint(uint256,uint256,bytes) (selector
    0x83bbcc97) checks pause, per-wallet cap, that the private sale is on, supply, per-transaction cap and price,
    then recovers the signature with OpenZeppelin ECDSA and reverts ''FanzJohnMotson: Invalid signature'' on a mismatch
    with the signer stored in slot 0x13 (whitelistSigner()). setWhitelistSigner(address) (0xd3381438) is onlyOwner
    and rewrites that slot. At the block the owner, the signer and the treasury are the same EOA. INFORMATIONAL
    PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All card claims are backed by checks that pass at the block (mint and setter selectors, the revert text, whitelistSigner equals owner, the signer is an EOA, the private sale is open); a stored, owner-replaceable signer fits PQ-17 and is INFORMATIONAL with liveness impact. The card stays a candidate while its open question on what the signed message binds is listed."
  claims: "b569464c34ed8d0517933440d45b620ff9b1bdf29e849627a1bc038f7a882563"
related: []
---

## What happens

This NFT contract's private sale mints only with a whitelist signature recovered by ECDSA and matched to one stored signer, the owner's account. The private sale is open. If that account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xdcbcd7c6875c5b4e9ca9ac8bba1510b1ef41c2d5#code) holds privateSaleMint and the 'Invalid signature' check; whitelistSigner() returns the owner's address.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation. privateSaleMint(uint256,uint256,bytes) (selector 0x83bbcc97) checks pause, per-wallet cap, that the private sale is on, supply, per-transaction cap and price, then recovers the signature with OpenZeppelin ECDSA and reverts 'FanzJohnMotson: Invalid signature' on a mismatch with the signer stored in slot 0x13 (whitelistSigner()). setWhitelistSigner(address) (0xd3381438) is onlyOwner and rewrites that slot. At the block the owner, the signer and the treasury are the same EOA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the decompiled mint has no call to the signer, only the precompile.
- Ruled out: a fixed gas amount: the scan found no constant gas for the recovery.
- Ruled out: a proxy: the tool read none; upgradeable no.

### Questions

- The decompiler does not show the comparison of the recovered address with slot 0x13 cleanly; is the signed message bound to the buyer and the mint arguments?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
