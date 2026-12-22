---
id: contract-36f65964-rotate-signer-before-migrating
format: 2
title: NFT sale signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the admin signer's account takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36f65964aee21741e66b68f9901f5f3975b50e09'
  code: bytecode
  code_url: https://etherscan.io/address/0x36f65964aee21741e66b68f9901f5f3975b50e09#code
  proxy_of: '0xbb10e35e8fba74d678b8b1d0cca3779208962224'
  copies: 2
  family: 0e1e5dc4ad7a9649dedd2f0f786eda72
  upgradeable: 'yes'
  admin: '0xc0be234aa298e132dae278cc7ddd659270f386e2'
value:
  usd: 49
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the admin signer with updateAdmin before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xbb10e35e8fba74d678b8b1d0cca3779208962224'
  has: 5afa1580156128cc573d6000803e3d6000fd5b5050604051601f190151600d54
  says: a static call with all remaining gas, then its returned address is loaded next to storage slot 13 for comparison
  for:
  - evidence-1
  - justification
  - what
- id: admin
  storage: '0x36f65964aee21741e66b68f9901f5f3975b50e09'
  slot: '0xd'
  is: '0x00000000000000000000000041aa5d7a43e634c372ca1eac9f0b3ce391f2b559'
  says: slot 13 holds the admin signer 0x41aa5d7a
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xbb10e35e8fba74d678b8b1d0cca3779208962224'
  fn: updateAdmin(address)
  says: the code has updateAdmin, which rewrites the admin signer
  for:
  - action
  - justification
- id: owner
  call: '0x36f65964aee21741e66b68f9901f5f3975b50e09'
  fn: owner()(address)
  is: '0xc0be234aa298e132dae278cc7ddd659270f386e2'
  says: the owner, who may call updateAdmin, is set
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xc0be234aa298e132dae278cc7ddd659270f386e2'
  min: 23
  says: the owner is an account that has sent transactions
  for:
  - action
- id: purchase
  tx: '0xa0d03d5c0f9efd7d1db181e9349c7bec8ed07455f46c2092ab270fdf2d6df708'
  to: '0x36f65964aee21741e66b68f9901f5f3975b50e09'
  ok: true
  says: a successful signed purchase through this address
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36f65964-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The address is an EIP-1967 proxy to unverified code at 0xbb10e35e. A purchase function (selector
    0xa15962dd) builds a digest, calls the recovery precompile with all remaining gas (GAS before STATICCALL), then
    loads storage slot 13 and requires the recovered address to equal it. Slot 13 holds 0x41aa5d7a, the admin signer.
    updateAdmin(address) (0xe2f273bd), callable by the owner only, rewrites slot 13. The owner is an EOA with 23
    sent transactions. The permit function asks an owner with code through ERC-1271 and is not affected. INFORMATIONAL
    PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 INFORMATIONAL fits: purchase path compares a GAS-staticcall recovery with replaceable slot 13 (updateAdmin, live EOA owner, signer EOA with no code); the cited tx calls selector 0xa15962dd and succeeded; checks pass and text is within limits."
  claims: "5cf6278219143701ea5a443357098f2e9798b446c8e60bd4645d27436d377b81"
related: []
---

## What happens

This NFT contract recovers a signature on purchase and compares the signer with an admin address held in storage. If that admin account moves to real code, the recovery returns nothing and signed purchases fail; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xbb10e35e8fba74d678b8b1d0cca3779208962224#code) compares the recovered address with the stored admin; a [purchase](https://etherscan.io/tx/0xa0d03d5c0f9efd7d1db181e9349c7bec8ed07455f46c2092ab270fdf2d6df708) used it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code at 0xbb10e35e. A purchase function (selector 0xa15962dd) builds a digest, calls the recovery precompile with all remaining gas (GAS before STATICCALL), then loads storage slot 13 and requires the recovered address to equal it. Slot 13 holds 0x41aa5d7a, the admin signer. updateAdmin(address) (0xe2f273bd), callable by the owner only, rewrites slot 13. The owner is an EOA with 23 sent transactions. The permit function asks an owner with code through ERC-1271 and is not affected.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery call passes GAS, all remaining gas.
- Ruled out: ERC-1271 for the admin: the purchase path compares the recovered address with slot 13 directly; only permit asks ERC-1271.
- Ruled out: the other address running this code is a separate row's matter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
