---
id: contract-b2e33a8c-fixed-signer
format: 2
title: ArtvatarsOne whitelist mint stops if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the ticket mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa1a1c7f5317b2db95c5198c5f7c461f8b901c89c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code while whitelist sales may reopen, or sell through
  the unsigned public mint.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 60018187878760405160008152602001604052604051610f369493929190614065565b6020604051602081039080840390855afa158015610f58573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1673d3fb1747ed59135a827974af416fb31e0518b06373ffffffffffffffffffffffffffffffffffffffff1614
  says: the code calls the ecrecover precompile with all gas and compares the result with the constant address 0xd3fb…b063
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintsel
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 80634f658406146104335
  says: selector 0x4f658406 dispatches to the signed mint
  for:
  - evidence-1
  - what
- id: mintseries
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 6110ed8b8b8a611e7a56
  says: after the signature check the mint jumps to the series checks and minting routine
  for:
  - what
- id: notwl
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 4e4f542057484954
  says: the code holds the NOT WHITLISTED revert reason used when the recovered address differs
  for:
  - what
- id: no1967
  storage: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the address is not an EIP-1967 proxy
  for:
  - justification
- id: nodelegate
  code: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  is: contract
  bytes: 21078
  says: the address runs its own 21,078 bytes of code, in which the signer is a constant
  for:
  - justification
- id: seriesexists
  storage: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  slot: '0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: series 1 exists
  for:
  - evidence-2
  - what
- id: flag
  storage: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  slot: '0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the mint flags of series 1 (field 3) are off
  for:
  - evidence-2
  - what
- id: flagcheck
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 5b60001515600d600083815260200190815260200160002060030160009054906101000a900460ff1615151415611f3f57
  says: the mint requires byte 0 of field 3 of the series in the mapping at slot 13 to be set
  for:
  - evidence-2
  - what
- id: closedstr
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 4d494e54494e475f434c4f534544
  says: the code holds the MINTING_CLOSED revert reason
  for:
  - evidence-2
- id: toggle
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 5b61163c611db9565b73ffffffffffffffffffffffffffffffffffffffff1661165a611545565b73ffffffffffffffffffffffffffffffffffffffff16146116b0576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016116a7906143a6565b60405180910390fd5b6000600d600083815260200190815260200160002090508060030160009054906101000a900460ff16158160030160006101000a81548160ff0219169083151502179055
  says: a function requires the caller to be the owner and flips byte 0 of field 3 of a series
  for:
  - action
  - evidence-2
  - what
- id: togglesel
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 8063958da58c1461061e57
  says: selector 0x958da58c dispatches to the owner-only toggle
  for:
  - evidence-2
  - what
- id: owner
  call: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  fn: owner()(address)
  is: '0xa1a1c7f5317b2db95c5198c5f7c461f8b901c89c'
  says: the owner is 0xa1a1…c89c
  for:
  - action
  - what
- id: ownernonce
  nonce: '0xa1a1c7f5317b2db95c5198c5f7c461f8b901c89c'
  is: 18
  says: the owner is an account that has sent 18 transactions, a live key
  for:
  - action
  - what
- id: signernonce
  nonce: '0xd3fb1747ed59135a827974af416fb31e0518b063'
  is: 3
  says: the signer key has sent transactions
  for:
  - notes
- id: signercode
  code: '0xd3fb1747ed59135a827974af416fb31e0518b063'
  is: empty
  says: the signer's account has no code today, so its signatures count
  for:
  - action
- id: pub-sel
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 806319438d241461035f57
  says: selector 0x19438d24 dispatches to the unsigned public mint
  for:
  - action
- id: pub-flag
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 60011515600d600083815260200190815260200160002060030160019054906101000a900460ff16151514610c9a57
  says: the public mint requires byte 1 of field 3 of the series to be set
  for:
  - action
- id: pub-str
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 5055424c4943204d494e54204e4f54204f50454e
  says: the code holds the PUBLIC MINT NOT OPEN revert reason
  for:
  - notes
- id: pub-series
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 610ca5838383611e7a56
  says: the public mint then runs the same series checks and mint routine
  for:
  - action
- id: pub-toggle-sel
  bytecode: '0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899'
  has: 6393464ab3
  says: selector 0x93464ab3 (the public-mint toggle) is in the code
  for:
  - action
- id: "who-sends"
  tx: "0xb41d5bd2080811836f871c422c56c1cd7ed39f0741f539da4248e67b6cddde01"
  to: "0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-b2e33a8c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; e.g. ''Keep the signer key 0xd3fb…b063
    without real code while whitelist sales may reopen, or sell through the public mint.'' (the card was edited
    after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ArtvatarsOne: the whitelist mint (0x4f658406) accepts only signatures from a constant
    signer 0xd3fb...b063, with no setter and no proxy. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL.
    Series 1 minting is off at the block; the live owner can reopen it. Correction from the refuter: the empty action
    now says to keep the signer free of real code while whitelist sales may reopen, or sell through the unsigned
    public mint (0x19438d24), backed by its bytecode checks; the question on who holds the key dropped. Candidate
    on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claims settled: recover shows ecrecover compared with constant 0xd3fb\u2026b063 (PQ-17), no1967/nodelegate show the key is irreplaceable, flag/toggle/owner show mint closed but reopenable"
  claims: "adbef06c38661f4126c0fd02d5b5e16d568ddfd1ab1d3e6ac766e5e5e319a8a2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the ticket mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "460ed329327eba9f5106d19203cf9b9152839c9c029e1be0defb0fd7ea8c2429"
related: []
---

## What happens

ArtvatarsOne mints NFTs to buyers who show a whitelist ticket signed by one key fixed in its code. If that key's account takes real code, every ticket is refused. Minters cannot make it vouch; a 7702 delegation still works. Minting of its series is closed at this block; the owner can reopen it.

## Evidence

- [The whitelist mint](https://etherscan.io/address/0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899#code) recovers each ticket's signer and requires it to equal the fixed address 0xd3fb…b063.
- [Series 1](https://etherscan.io/address/0xb2e33a8c1f898e54d8a5abe8a74f65ae06b90899#code) has its mint flag off, so the mint reverts with MINTING_CLOSED; an owner-only function turns it back on.

## Reviewer notes

### Mechanism

Selector 0x4f658406 (payable) jumps to 0x0e65. There the code packs the fixed address 0xd3fb1747ed59135a827974af416fb31e0518b063 with call arguments, hashes it under the Ethereum Signed Message prefix, calls the ecrecover precompile (address 1) with all remaining gas, and requires the result to equal the same PUSH20 constant, else it reverts with NOT WHITLISTED. It then requires enough ETH, a per-caller claim limit, and calls 0x1e7a, which requires the series to exist (field 0 of the mapping at slot 13) and its mint flag (field 3, byte 0) to be on, else MINTING_CLOSED, then checks MAX_SUPPLY and mints. The payment is forwarded to 0x5349adaff849fe33a907ce9ac056dce0d1b801b4, so the contract holds no ETH. Selector 0x958da58c jumps to 0x1634, which requires msg.sender == owner (slot 10) and toggles field 3 byte 0 of the series; togglePublicMint toggles byte 1. Series 1 (Javier Arres, max 500) exists with both flags off; series 0 and 2 are empty. The owner 0xa1a1…c89c is an EOA with 18 transactions. The signer is an EOA with nonce 3. The code has no delegatecall and no proxy slot, so the signer constant cannot be replaced. An unsigned public mint (0x19438d24) runs the same series checks and mint routine; it is closed at the block and the owner can open it (toggle 0x93464ab3). Amended text: minters send the key's signature and lose the ticket mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: the recovered address goes straight to an equality check with the constant (bytes at 0x0f14-0x0fa4).
- Ruled out: a fixed gas amount: the precompile call passes GAS (0x0f46), so nothing breaks with nobody migrating.
- Ruled out: path closed for good: the mint flag of series 1 is off, but the owner, a live EOA, can toggle it back on and can create new series.
- Ruled out: a signature another party already acted on: the ticket is checked in the same call that mints and takes payment, so it is not a voucher rechecked later.
- Ruled out: the public mint (0x19438d24) is a second way to mint without a ticket, but its flag is off too; the code has one STATICCALL, the one in the whitelist mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
