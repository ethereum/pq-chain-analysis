---
id: contract-5c4df9f5-signed-shortcut-lost
format: 2
title: ACA token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; approve still sets the same allowance
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  code: bytecode
  code_url: https://etherscan.io/address/0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4#code
  copies: 3
  family: 7b33a1f790f5b21093433a08089d94e5
  admin: '0x4b1132a3fd63d8fc989534e4a7fb006f38891b56'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops for accounts that take real code; they set allowances with approve instead.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-typehash
  bytecode: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash
  for:
  - what
- id: permit-signer
  bytecode: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  has: 14611069576040516325c00723
  says: permit compares the recovered address with the holder and reverts with ERC2612InvalidSigner (0x4b800e46)
    when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x4b1132a3fd63d8fc989534e4a7fb006f38891b56'
  is: 'true'
  says: a holder sets an allowance by a direct approve call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: name
  call: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  fn: symbol()(string)
  is: ACA
  says: the token's symbol is ACA
  for:
  - what
- id: name2
  call: '0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4'
  fn: name()(string)
  is: Advance Crypto Academy
  says: the token's name is Advance Crypto Academy
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c4df9f5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The ACA token, unverified, whose permit accepts only an ECDSA signature equal to the holder, with
    no ERC-1271 path; approve still works. Kept as an INFORMATIONAL PQ-19 migration notice on bytecode evidence,
    a candidate; whose stays empty. The refuter agreed; no correction. The row stands for 3 addresses running this
    code; only this one was judged.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit needs ecrecover to equal the holder (permit-signer, ecrecover, typehash ok) while approve sets the same allowance directly (approve-direct ok): PQ-19 as defined"
  claims: "5e6764418f441b151a71d37729a58652515d1e8e58322d221d6fcd0863d73e34"
related: []
---

## What happens

The Advance Crypto Academy (ACA) token lets a holder set an allowance with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4#code) has permit, which reverts with ERC2612InvalidSigner unless the recovered address is the holder.
- approve on the [token](https://etherscan.io/address/0x5c4df9f5aef865c7fe62d9ef3bd579b2e93e5ec4) sets an allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code (Solidity 0.8.25 metadata), matching OpenZeppelin v5 ERC20Permit. permit (selector 0xd505accf, body at 0x0f4a) reverts with ERC2612ExpiredSignature (0x313c8981<<1) past the deadline, hashes the PERMIT_TYPEHASH 0x6e71edae... struct with the holder's nonce (incremented), calls the ecrecover precompile with all remaining gas (GAS STATICCALL to address 1 at 0x245e), and at 0x1039 compares the recovered address with the owner argument, reverting with ERC2612InvalidSigner (0x25c00723<<1) on mismatch. No ERC-1271 path: the code has no isValidSignature selector. approve (0x095ea7b3) sets the same allowance from msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: fixed gas: the only ecrecover call forwards GAS (bytes 0x2448-0x245f), so EIP-8151's higher cost breaks nothing by itself.
- Ruled out: proxy: the EIP-1967 implementation slot is empty; the code has no upgrade path, and the owner (an EOA, 0x4b11...1b56) has no function to change permit.
- Ruled out: a rated issue (signature rechecked later): permit uses the signature once, at the call; nobody holds it as a voucher.
- Ruled out: the scanner's family lists 3 addresses with this code; only this address is judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
