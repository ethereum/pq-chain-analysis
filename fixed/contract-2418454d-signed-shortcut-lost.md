---
id: contract-2418454d-signed-shortcut-lost
format: 2
title: NOMY token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder with real code; a direct approve call still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  code: bytecode
  code_url: https://etherscan.io/address/0x2418454dd5553ecfada463667d9dca20bd1bfad3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 589
impact: liveness
action: Tell holders to set allowances with a direct approve call instead of permit once their accounts take real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  fn: name()(string)
  is: NOMY Token
  says: the token's on-chain name is NOMY Token
  for:
  - what
- id: permitsel
  selector: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code exposes EIP-2612 permit
  for:
  - what
- id: approvesel
  selector: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  fn: approve(address,uint256)
  says: the code exposes a direct approve
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 1 that forwards all gas
  for:
  - evidence-1
  - what
- id: signer
  bytecode: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  has: 896001600160a01b0316816001600160a01b031614610c00576040516325c00723
  says: permit compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner when
    they differ
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permitapprove
  bytecode: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  has: 5b610c0b8a8a8a610c3b56
  says: on a valid signature permit calls the internal approve routine at 0x0c3b
  for:
  - what
- id: approve
  bytecode: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  has: 5b5f33610584818585610c3b56
  says: approve calls the same internal approve routine with the caller as owner
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  fn: totalSupply()(uint256)
  is: '265627888715801335402936799'
  says: about 265.6 million NOMY are held by holders at the block
  for:
  - whose
- id: no1271
  selector: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an ERC-1271 signer
  for:
  - notes
- id: paused
  call: '0x2418454dd5553ecfada463667d9dca20bd1bfad3'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2418454d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NOMY token permit (unverified) recovers with ECDSA only and approve writes the same allowance:
    INFORMATIONAL under PQ-19 (was LOW). Bytecode evidence, stays a candidate. Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares the ecrecover result with owner and reverts ERC2612InvalidSigner (bytecode signer check); approve calls the same routine 0x0c3b with CALLER, no 1271 selector"
  claims: "71f9a8fb8e934bcf3399998f255840a51e63d91d8588ae4f9bd2e3a5638aa633"
related: []
---

## What happens

The NOMY token lets a holder approve a spender with an ECDSA-signed permit, which counts only if the recovered address is the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works by direct call.

## Evidence

- The [contract code](https://etherscan.io/address/0x2418454dd5553ecfada463667d9dca20bd1bfad3#code) recovers the permit signer with ECDSA and reverts unless it equals the holder.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. permit (selector 0xd505accf) reverts with ERC2612ExpiredSignature once the deadline has passed (offset 0xae2), hashes the EIP-2612 permit struct with the holder's nonce, recovers the signer with a STATICCALL to precompile 1 forwarding all gas (offset 0x138b, the OpenZeppelin v5 ECDSA tryRecover with its ECDSAInvalidSignature errors), and at offset 0xbbc compares the recovered address with the owner argument; on mismatch it reverts with ERC2612InvalidSigner (0x25c00723 << 1 = 0x4b800e46). On a match it calls the internal approve routine at 0x0c3b (offset 0xc00). approve (selector 0x095ea7b3, handler 0x577) calls the same routine at 0x0c3b with CALLER as owner, so a holder sets the same allowance directly. The pause check (EnforcedPause) sits on the transfer path, not on approve or permit; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature selector (0x1626ba7e) in permit's path; the recovered address is compared only with the owner argument (offset 0xbbc).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x138b), so the 6,100-gas price breaks nothing by itself.
- Ruled out: a proxy or upgrade path: the tool reads no proxy and upgradeable no; the address runs its own 6,518-byte code.
- Ruled out: the contract holding funds itself: it holds no ETH and no priced tokens at the block; the money at stake is holders' NOMY balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
