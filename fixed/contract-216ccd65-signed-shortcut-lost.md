---
id: contract-216ccd65-signed-shortcut-lost
format: 2
title: ENSStrategy token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x216ccd651207b500b5ca6cffe802cecfdf37b628'
  code: bytecode
  code_url: https://etherscan.io/address/0x216ccd651207b500b5ca6cffe802cecfdf37b628#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafa9e15bd0321eb698d1c9365d90e32ffa0764c4'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve by a direct call instead of permit once your account runs real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: name
  call: '0x216ccd651207b500b5ca6cffe802cecfdf37b628'
  fn: name()(string)
  is: ENSStrategy
  says: the token's name on chain is ENSStrategy
  for:
  - what
- id: permit-sel
  selector: '0x216ccd651207b500b5ca6cffe802cecfdf37b628'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x216ccd651207b500b5ca6cffe802cecfdf37b628'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x216ccd651207b500b5ca6cffe802cecfdf37b628'
  has: 60208060805f60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-match
  bytecode: '0x216ccd651207b500b5ca6cffe802cecfdf37b628'
  has: 60015afa8c3d51146119505763ddafbaef5f526004601cfd
  says: the recovered address must equal the owner argument, else the call reverts with InvalidPermit
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x216ccd651207b500b5ca6cffe802cecfdf37b628'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: true
  says: any holder can set an allowance by calling approve directly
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
- who: r-216ccd65, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ENSStrategy token (Solady-style ERC20). Its permit recovers the holder with ecrecover,
    forwarding all gas, and has no ERC-1271 path; approve by a direct call stays open. A migration notice (PQ-19,
    INFORMATIONAL, was LOW): only a holder moving its own account to real code loses permit. Judged from bytecode,
    so the card stays a candidate. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ecrecover and reverts unless signer is owner (owner-match); direct approve works (approve-call); no other finding filed"
  claims: "7c6a590a5ac97a75bdd14efacb7c7ad3dce41b93dc8d6bfe21e9d87c0f4d27dd"
related: []
---

## What happens

The ENSStrategy token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. Permit sets the allowance only when the recovered signer is the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x216ccd651207b500b5ca6cffe802cecfdf37b628#code) is unverified; its permit recovers the signer with ECDSA and reverts unless it is the holder.

## Reviewer notes

### Mechanism

Unverified bytecode with a Solady-style ERC20. permit (selector 0xd505accf) builds the EIP-712 digest from the permit typehash 0x6e71edae..., stores it with v, r, s and calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x193a). It compares the returned address with the owner argument and reverts with InvalidPermit (0xddafbaef) when they differ; otherwise it bumps the nonce, writes the allowance and emits Approval. approve (0x095ea7b3) sets the same allowance for msg.sender without a signature. The code holds one recovery site (the scanner's count is 1); the other STATICCALLs are ownerOf and other external reads.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selectors 0x1626ba7e and 0x20c13b0b are not in the code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replays.
- Ruled out: a proxy or implementation: the address runs its own 15,187-byte code, has a name and a supply of 1e27 set, and no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
