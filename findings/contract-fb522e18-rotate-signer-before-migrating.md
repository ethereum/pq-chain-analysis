---
id: contract-fb522e18-rotate-signer-before-migrating
format: 2
title: Launch factory stops creating launches if its price signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the price signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  code: bytecode
  code_url: https://etherscan.io/address/0xfb522e18758deb548cc9d8ea218573015d948d57#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa586197e2642495191f73c798384267ab33028d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Have the owner set a new price signer with setPriceSigner before the current signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  has: 60015afa15610bae57
  says: a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  has: 6006546001600160a01b03908116911603610ccc57
  says: the recovered address is compared with storage slot 6 and the call jumps to a revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: create2
  bytecode: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  has: 230f8c393396611aaf565b03905ff5
  says: the signed path deploys a new contract with CREATE2
  for:
  - what
- id: set
  bytecode: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  has: 7fc8e268a3443d7823031f4ed6f704b06ce23eaddc8edc0ccd5d2a1da102aa64ae926001600160601b0360a01b6006541617600655
  says: setPriceSigner writes the new signer into slot 6 and emits PriceSignerSet(address)
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  selector: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  fn: setPriceSigner(address)
  says: setPriceSigner is in the code; its caller must be the owner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  slot: '0x6'
  is: '0x0000000000000000000000009296698ab7dcde04d0e4b05d0d87cb21b6bc5ca2'
  says: the stored price signer at the block
  for:
  - evidence-1
- id: signercode
  code: '0x9296698ab7dcde04d0e4b05d0d87cb21b6bc5ca2'
  is: empty
  says: the price signer has no code at the block
  for:
  - notes
- id: owner
  call: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  fn: owner()(address)
  is: '0xa586197e2642495191f73c798384267ab33028d3'
  says: the owner that can call setPriceSigner
  for:
  - action
  - justification
- id: ownercode
  nonce: '0xa586197e2642495191f73c798384267ab33028d3'
  min: 85
  says: the owner is a live account that has sent 85 transactions
  for:
  - justification
- id: paused
  call: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  fn: paused()(bool)
  is: false
  says: launches are not paused at the block
  for:
  - what
- id: no1271
  selector: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: tx
  tx: '0x169b186a4db1efc7a04f2a4e3d61d44a18764fa6631309ebc3e0a10692b4d6b4'
  to: '0xfb522e18758deb548cc9d8ea218573015d948d57'
  ok: true
  says: a signed launch call to this address succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb522e18, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified launch factory: deploys a launch only when the price quote recovers by ECDSA to the
    price signer in slot 6, no ERC-1271 path; the owner, a live account, can replace it with setPriceSigner. A key-rotation
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed. Candidate on bytecode evidence;
    whose and the key holder are open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "1fc0ab9e754dc6bf33a1d0283840bcbb75096d354b0e4b68ca3780d2707a553e"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The launch selector 0xdd4dfd7a recovers ECDSA against slot 6 (0x9296698a..., no code) then deploys by CREATE2; setPriceSigner succeeds from the owner and reverts 0x118cdaa7 for others, and paused() is false."
  claims: "1fc0ab9e754dc6bf33a1d0283840bcbb75096d354b0e4b68ca3780d2707a553e"
related: []
---

## What happens

This launch factory deploys a new launch contract only with a price quote signed by one stored price signer key, recovered with ECDSA. If that key's account takes real code, every new launch reverts; an EIP-7702 delegation keeps working. Launches are not paused.

## Evidence

- The [contract code](https://etherscan.io/address/0xfb522e18758deb548cc9d8ea218573015d948d57#code) compares the recovered address with the stored price signer and reverts otherwise.
- A signed launch [succeeded](https://etherscan.io/tx/0x169b186a4db1efc7a04f2a4e3d61d44a18764fa6631309ebc3e0a10692b4d6b4) in this function; the owner can replace the signer with setPriceSigner.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler. The signed launch function (selector 0xdd4dfd7a) recovers a signer through OpenZeppelin-style tryRecover: a STATICCALL to precompile 1 forwarding all gas (offset 0x22d9). At 0x432 it loads storage slot 6 (the price signer, 0x9296698a..., an account with no code and nonce 0), compares it with the recovered address and reverts with a custom error at 0xccc when they differ. It then increments a per-caller nonce and deploys a new contract with CREATE2 (0x51e). setPriceSigner (selector 0x63323ddd) is guarded by a check that the caller equals slot 0 (owner, an EOA with nonce 85), rejects the zero address, writes slot 6 and emits PriceSignerSet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: selector 0x1626ba7e is absent from the code.
- Ruled out: A fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: Dormancy: paused() is false at the block; the owner sent the latest signed launches (block 25,898,343).
- Ruled out: Copies: the dossier lists none.

### Questions

- Who holds the price signer key (0x9296698ab7dcde04d0e4b05d0d87cb21b6bc5ca2, nonce 0): the team's backend or another service?
- Whose money is at stake: the address holds no priced value; which tokens or funds the launches it deploys hold was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
