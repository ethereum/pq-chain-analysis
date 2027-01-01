---
id: contract-235c018f-entry-by-own-signature-only
format: 2
title: Loans stop starting when the borrower's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The lending contract's operator sends the loan call; a borrower whose account takes real code cannot
  vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x235c018f24dfa3c2de44a5820bfbe048676b51bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x235c018f24dfa3c2de44a5820bfbe048676b51bc#code
  proxy_of: '0xdab506b36c76c83bfd72be3fb9dc73d3b2d4908e'
  copies: 1
  upgradeable: 'no'
value:
  usd: 213
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell borrowers to finish pending loans before moving accounts to code, or accept ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x235c018f24dfa3c2de44a5820bfbe048676b51bc'
  has: 363d3d373d3d3d363d73dab506b36c76c83bfd72be3fb9dc73d3b2d4908e5af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone that delegates to 0xdab506b3...
  for:
  - evidence-1
  - what
- id: sel
  bytecode: '0xdab506b36c76c83bfd72be3fb9dc73d3b2d4908e'
  has: 636e764a3c
  says: the implementation code has the 0x6e764a3c selector
  for:
  - evidence-1
  - what
- id: caller
  bytecode: '0xdab506b36c76c83bfd72be3fb9dc73d3b2d4908e'
  has: 60007331ba589072278d82207212702de9a1c2b9d42c283314
  says: 0x6e764a3c requires the caller to be 0x31ba5890..., the lending contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0xdab506b36c76c83bfd72be3fb9dc73d3b2d4908e'
  has: 6020604051602081039080840390855afa1580156115b4573d6000803e3d6000fd5b5050604051601f190151
  says: the signature check calls ecrecover with all gas and reverts when it returns nothing
  for:
  - evidence-1
  - what
  - whose
- id: borrower
  bytecode: '0xdab506b36c76c83bfd72be3fb9dc73d3b2d4908e'
  has: 6000546201000090046001600160a01b03166108366107fa6107f536869003860186611a6e565b610f6c565b86868080601f0160208091040260200160405190810160405280939291908181526020018383808284376000920191909152506110ba92505050565b6001600160a01b03161461085c5760405162461bcd60e51b
  says: the recovered address is compared with the borrower stored in slot 0 and a mismatch reverts
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xdab506b36c76c83bfd72be3fb9dc73d3b2d4908e'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xdab506b36c76c83bfd72be3fb9dc73d3b2d4908e'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-235c018f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. 0x235c018f is an EIP-1167 clone
    of unverified 0xdab506b3: selector 0x6e764a3c requires msg.sender == 0x31ba5890... (the lending contract, 0x79a-0x7b2),
    calls ecrecover with all gas (STATICCALL 0x15a3), reverts ''ECDSA: invalid signature'' when it returns nothing,
    and compares the result with the borrower in slot 0 (0x836-0x85c). No ERC-1271 selector. Author and refuter
    agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "e22e662483673598dad4c2d767d6dad0cdc15ee9098e7b83b308f9248ac4fed0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the implementation takes 0x6e764a3c only from the lending contract and compares the recovered address with the borrower in slot 0; the borrower isn't the sender."
  claims: "1ffb0029299d8ed3119712ca56fa8639cbc2569eef1b8abbefaa65bd55e14d10"
related: []
---

## What happens

The clone runs implementation 0xdab506b3; selector 0x6e764a3c recovers the borrower's signature with ecrecover and compares it with the stored borrower. The lending contract 0x31ba5890 sends the call, so the signer cannot vouch; a 7702 delegation still works.

## Evidence

- The [clone](https://etherscan.io/address/0x235c018f24dfa3c2de44a5820bfbe048676b51bc#code) is an EIP-1167 proxy to 0xdab506b3, whose 0x6e764a3c calls ecrecover.
- The [implementation](https://etherscan.io/address/0xdab506b36c76c83bfd72be3fb9dc73d3b2d4908e#code) requires the caller to be the lending contract 0x31ba5890 and compares the signer with the stored borrower.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

0x235c018f is a 45-byte EIP-1167 clone that delegates to implementation 0xdab506b3 (9,844 bytes, unverified). The implementation is a loan contract: it holds the borrower in storage slot 0 (read as a packed address at 0x7cf) and exposes selector 0x6e764a3c, whose body requires msg.sender == 0x31ba589072278d82207212702de9a1c2b9d42c28 (0x79a-0x7b2, reverting with 'Loan Contract: Caller must be SmartCredit'), hashes the request, recovers the signer with ecrecover (STATICCALL at 0x15a3) and reverts 'ECDSA: invalid signature' when it returns nothing, then compares the recovered address with the stored borrower (0x836-0x85c) and reverts 'Loan Contract: Invalid signature' on a mismatch. The lending contract sends the call, not the borrower, so the borrower's code does not run in the transaction. No ERC-1271 selector is in the implementation code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the comparison fails. The clone holds 0.118 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the implementation code (no-1271, no-1271-legacy).
- Ruled out: A direct path: starting the loan needs the borrower's signature and the lending contract as caller.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that starts the loan.
- Ruled out: Fixed gas (PQ-14): the ecrecover call forwards all remaining gas (ecrecover).
- Ruled out: An unused address: the clone holds 0.118 ETH at the block and twelve clones run this code.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
