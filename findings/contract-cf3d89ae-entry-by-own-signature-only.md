---
id: contract-cf3d89ae-entry-by-own-signature-only
format: 2
title: Gasless deposits stop when a user's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'A relayer role sends the deposit and takes no fee from it, so a user whose account has real code cannot vouch.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  code: bytecode
  code_url: https://etherscan.io/address/0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to finish deposits before moving accounts to code, or accept ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: sel
  bytecode: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  has: 633d25a0fb
  says: the runtime code has the 0x3d25a0fb selector
  for:
  - evidence-1
  - what
- id: role
  bytecode: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  has: 6391d14854
  says: the code holds the AccessControl hasRole selector used by the role check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender-role
  call: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  data: '0x3d25a0fb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0xe2517d3f'
  says: a caller without the relayer role cannot call deposit; the role gate checks the caller, not the signer
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  has: f7579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15
  says: the order check calls ecrecover with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit
  bytecode: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  has: 63d505accf
  says: the code holds the ERC-2612 permit selector
  for:
  - evidence-2
  - what
- id: transferfrom
  bytecode: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  has: 6323b872dd
  says: the code holds the ERC-20 transferFrom selector
  for:
  - evidence-2
  - what
- id: domain
  bytecode: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  has: 4c42534761736c657373
  says: the EIP-712 domain name BsGasless is in the code
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc'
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
- id: "dai-in"
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000034857510783b56d714f45e19c4def608f5397471", "0x000000000000000000000000cf3d89aedd07ee94e5c45037581744e2d9f0b9fc"]
  from: 25106058
  to: 25106058
  count: 1
  says: "a deposit takes 150 DAI from the user"
  for:
  - what
  - justification
- id: "dai-out"
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000cf3d89aedd07ee94e5c45037581744e2d9f0b9fc", "0x000000000000000000000000aa7a195d69327a894eeb969d3bcb89116fc78a14"]
  from: 25106058
  to: 25106058
  count: 1
  says: "the same 150 DAI goes on to the deposit contract"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf3d89ae, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. Unverified 0xcf3d89ae (8,460 bytes):
    an AccessControl contract (hasRole 0x91d14854) with the BsGasless domain name; selector 0x3d25a0fb is role-gated,
    calls ecrecover with all gas (STATICCALL 0x1bd0) with the s-value bound at 0x1b84, and holds the permit (0xd505accf),
    transferFrom (0x23b872dd) and approve (0x095ea7b3) selectors. No ERC-1271 selector. Author and refuter agree;
    no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "43c4b9ce81b20aa68dccb094ab2a93627b6fde1249985e780efe78380f2aeb17"
- who: "CPerezz:lead-01a252b1.NoVouchFix4221, Claude Opus 5.5"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit requires the relayer role (sender-role, role) and recovers the user via ecrecover (ecrecover); a non-relayer caller reverts with AccessControlUnauthorizedAccount, so the signer need not and cannot send it: no-vouch holds, no other card covers this address"
  claims: "8c876d6d4fd7bc9eb12bc718a7a178b1bc6f298845e7e88ab5e19c3ceb067fb2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. Only a relayer role sends the deposit and the user's whole amount is passed on (dai-in, dai-out), so the sender's side earns nothing: no-vouch stays."
  claims: "f19f01c6ce73e3fad4cdea8fbd9cb81905ae34d104600dbfe67d462fed66a235"
related: []
---

## What happens

The deposit function 0x3d25a0fb requires the relayer role and recovers the user's signature with ecrecover. The relayer sends the call, which takes the user's DAI and passes the whole amount on, so it earns nothing and the user's wallet cannot vouch first. A 7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc#code) exposes 0x3d25a0fb, an AccessControl role function that calls ecrecover.
- The [code](https://etherscan.io/address/0xcf3d89aedd07ee94e5c45037581744e2d9f0b9fc#code) also holds the permit and transferFrom selectors and the BsGasless EIP-712 domain name.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

Unverified code at 0xcf3d89ae (8,460 bytes). It is an AccessControl contract (selectors 0x91d14854 hasRole, 0x248a9ca3 getRoleAdmin, 0x2f2ff15d grantRole, 0xd547741f revokeRole, 0x36568abe renounceRole) with the EIP-712 domain name BsGasless and Pausable. Selector 0x3d25a0fb is the deposit entry: its body checks a role (the relayer role) and builds the EIP-712 order digest (0x1901 at 0x1b...), calls ecrecover with all remaining gas (STATICCALL at 0x1bd0) with the ECDSA s-value bound at 0x1b84, then uses ERC-2612 permit (0xd505accf), transferFrom (0x23b872dd) and approve (0x095ea7b3) to take the user's DAI. The recovered address is the user named in the order. The relayer sends the transaction, not the user, so the user's code does not run in it. No ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the order fails.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A direct path: the deposit needs the signed order and a relayer role holder as caller.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that takes the tokens.
- Ruled out: Fixed gas (PQ-14): the ecrecover call forwards all remaining gas (ecrecover).
- Ruled out: An admin fix: the role admin can change roles but not the signature check; the action names the fix.
- Fees (XATU): in all 102 deposits the DAI passed on equals the DAI taken, from 29 users to one contract, 0xaa7a195d. Its event carries the number 369, PulseChain's chain id, so it looks like a bridge deposit; that contract is unverified.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: unfixed third-party -> no-vouch, after parithosh's second reading on #4221 (the lead's interim rule, #209 15:00)
- 2026-12-24: #5000: re-judged by the owner's sender ruling: the relayer that sends the deposit earns nothing, so no-vouch stays.
