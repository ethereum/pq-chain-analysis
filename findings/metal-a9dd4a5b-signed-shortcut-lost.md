---
id: metal-a9dd4a5b-signed-shortcut-lost
format: 2
title: Metal token holders lose the signed permit when the account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Permit dies for a holder whose account takes real code; direct approve stays, nothing locks: a migration
  notice.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  name: Metal
  code: verified
  code_url: https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code
  copies: 2
  family: 39c164c8c674519f7cb012cb2b174c95
  admin: '0x55accb849ea8385ecb223e94995ed1bca8074426'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: token-code
  code: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  is: contract
  bytes: 8934
  says: the address runs this contract code at the block
  for:
  - what
- id: name-call
  call: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: name()(string)
  is: Metal
  says: the token's name is Metal
  for:
  - name
  - what
- id: symbol-call
  call: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: symbol()(string)
  is: MTL
  says: the token's symbol is MTL
  for:
  - what
- id: supply
  call: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: totalSupply()(uint256)
  is: '7858888800000000'
  says: the token has 78,588,888 MTL outstanding
  for:
  - evidence-3
- id: owner-call
  call: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: owner()(address)
  is: '0x55accb849ea8385ecb223e94995ed1bca8074426'
  says: the token's owner account is 0x55accb849ea8385ecb223e94995ed1bca8074426
  for:
  - evidence-3
- id: owner-balance
  call: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55accb849ea8385ecb223e94995ed1bca8074426'
  is: '7858888800000000'
  says: the owner account holds the whole 78,588,888 MTL supply
  for:
  - evidence-3
- id: owner-eoa
  code: '0x55accb849ea8385ecb223e94995ed1bca8074426'
  is: empty
  says: the owner account has no code today
  for:
  - evidence-3
- id: permit-selector
  selector: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit, the signed allowance path, is in the code
  for:
  - evidence-1
  - what
- id: approve-selector
  selector: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: approve(address,uint256)
  says: approve, the direct allowance path, is in the code
  for:
  - justification
  - what
- id: erc1271-absent
  selector: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an account to validate a signature itself (the ERC-1271 selector is absent, plain or
    shifted)
  for:
  - justification
- id: ec-call
  bytecode: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  has: '0x600060018888888860405160008152602001604052604051611508949392919061223c565b6020604051602081039080840390855afa'
  says: permit's signature check is a staticcall to the ecrecover precompile (address 1) with all remaining gas,
    not a fixed amount
  for:
  - evidence-2
  - justification
  - what
- id: permit-mismatch
  call: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000042'
  - '0x1111111111111111111111111111111111111111'
  - 100000000
  - 99999999999
  - 27
  - '0x4265ce819464c43df23fb0695f467e7db9537b0fd7fa7fce50a18712f20b73f2'
  - '0x4f727caff2a4cb087983d961d3b280a9730fa9b276b1f05aa05b6a27f8fd0238'
  reverts_with: '0x4b800e46'
  says: a signature recovering an address other than the owner argument reverts as an invalid signer
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xa9dd4a5b5a970a289a8c093f1f159d247b713638'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x469e0e3b8083fe311fa37e1952e046936b18b89e'
  - '0x1111111111111111111111111111111111111111'
  - 100000000
  - 99999999999
  - 27
  - '0xc38da5b0ab914dca13716cf54d7a460c2d64ab37f711b4bd6f8792be4c574270'
  - '0x714b61351b744fb453ea22799160a155e4a8cc852b76bba9bb686c290457ae3f'
  is: 0x
  says: 'the same call succeeds when the signer equals the owner argument, an account without code: the signed path
    is open at the block'
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a9dd4a5b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: contract-code: the header says ''Code: verified'' but no verified source is recorded for this
    address (dossier facts.verified=false, sources empty, no decompilation) and no check of the card shows any;
    the card''s own evidence level is bytecode - it should say contract.code: bytecode'
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Metal (MTL) — unverified at draft time, but the source became verified on Etherscan between the
    author''s dossier read and this filing: the live verification check now returns true for MetalL2Token, so the
    header''s Code: verified line is correct as filed (the LESSONS.md precedent for contracts verified between drafting
    and filing), while the card''s own evidence stays at bytecode level because its checks examined the runtime
    byte patterns, and the status stays candidate. The refuter''s single objection (header says verified but the
    dossier''s cached read said false) is answered by that live re-verification; no other correction was needed.
    Substantively: Metal is a permit token whose EIP-2612 permit recovers a signature with ecrecover (all gas forwarded,
    no ERC-1271 fallback in either overload) and reverts unless the recovered signer equals the owner argument,
    so once that account takes real code permit fails while direct approve keeps working — a PQ-19 migration notice,
    nothing locked. The entire 78,588,888 MTL supply sits in owner() 0x55accb849ea8385ecb223e94995ed1bca (an EOA
    with no code today), so the notice is effectively for that one key holder; permit''s liveness was proven by
    an executed eth_call (matching owner succeeds; mismatch reverts ERC2612InvalidSigner). No project/team could
    be established; the name Metal/MTL comes from on-chain calls. The study row''s 13 calls in 90 days conflict
    with the row''s own read of 0 — the card states no activity; a second address runs this same code (family 39c164c8c674519f7cb012cb2b174c95,
    copies 2) and still needs its own row (a copy-hunt item for the lead). Refuters: the first agreed on all substantive
    parts with 19 attempts (its single objection was the header/evidence mismatch answered above); reader settled
    from the sheet with the refutation kept as refute-before-edit.json.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok: permit recovers with all remaining gas and reverts on a signer mismatch, the verified source has no ERC-1271, approve survives - exactly PQ-19's signed shortcut."
  claims: "a3f46c74aef4663eb8465332247eae85275807b52e361005667fcceaf6ea5cd8"
related: []
---

## What happens

Metal (MTL) is a token whose holder can set an allowance by signed permit or direct approve. Permit reverts unless the recovered signer equals the owner argument; an account taking real code loses permit, keeps approve. An EIP-7702 delegation still recovers, so only real code breaks the path.

## Evidence

- [permit](https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code) recovers the signature and reverts with an invalid-signer error unless the signer equals the owner argument.
- [The recovery call](https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code) forwards all remaining gas, not a fixed amount, so the cost rise cannot stop it for lack of gas.
- The whole 78,588,888 MTL supply sits in the [owner account](https://etherscan.io/address/0x55accb849ea8385ecb223e94995ed1bca8074426), which has no code today.

## Reviewer notes

### Mechanism

Permit (selector 0xd505accf) reads owner, spender, value, deadline, v, r and s, checks the deadline, reads the owner's nonce, and hashes the EIP-712 permit typehash (0x6e71edae...) with the stored domain separator. The digest is recovered by the code's only staticcall to the ecrecover precompile (address 1), which takes GAS (all remaining), not a constant. The recovered address is masked and compared with the owner argument; a mismatch reverts with ERC2612InvalidSigner (0x4b800e46), shown by a call at the block with a fresh key's signature and a different owner argument. The same call with the owner argument equal to the recovered signer succeeds at the block (nonce 0, zero balance), so the signed path is open. The final ERC-1271 selector 0x1626ba7e is absent, plain and in the shifted PUSH4 0x0b135d3f / PUSH1 0xe1 / SHL compiled form, so the check never asks the account itself. approve (0x095ea7b3) takes no signature. The code makes no other external calls. owner() is 0x55accb849ea8385ecb223e94995ed1bca8074426, an address with no code, holding the whole 78,588,888 MTL supply (balanceOf equals totalSupply). A further function (selector 0x86d1a69f) reads a stored timestamp and a one-year-in-seconds constant; it recovers no signature. Under the change the recovery returns nothing for a real-code owner, so permit reverts for that account; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the final selector 0x1626ba7e is absent from the code, plain and in the shifted compiled form; a signer with code is never asked for its own validity.
- Ruled out: A fixed gas amount on the recovery (the PQ-14 shape): the recovery call takes GAS (all remaining) and the code has no other staticcall, so nothing fails on activation day for a caller that has not migrated.
- Ruled out: A signature checked later (the PQ-15 shape): the signature is checked and spent in the same call, so no party holds a permit signature before it is used.
- Ruled out: An unused token: it has 78,588,888 MTL outstanding, all in the owner account; the study's count of 13 calls in 90 days and this row's own read of 0 disagree, so the card states no activity.
- Ruled out: A second address runs this same code (the row's family data); this card is about this address alone, read at the block.
- Ruled out: A proxy or a delegate: no proxy was read for this address and the code makes no external calls, so nothing runs or checks this elsewhere.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
