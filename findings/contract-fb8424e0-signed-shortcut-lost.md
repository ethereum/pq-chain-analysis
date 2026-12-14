---
id: contract-fb8424e0-signed-shortcut-lost
format: 2
title: XETH holders whose accounts take real code can no longer use permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve directly, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b'
  code: bytecode
  code_url: https://etherscan.io/address/0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b#code
  copies: 3
  family: 4150232e625b8a96f8e4ef45c77d6560
  upgradeable: 'no'
  admin: '0x10450f8436162564a6054e6fea035594cc90a251'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: ecrecover
  bytecode: '0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b'
  has: 6325c0072360e11b
  says: permit reverts with ERC2612InvalidSigner (0x4b800e46) when the recovered address is not the owner
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ba28461a525cbd7343b7e2e544a79e1d13cf4580000dc35892435de2f649ff91508edb40516fcbf764edd08e69567118874f624a91ace64811d83386e0e26a0ab'
  is: 0x
  says: a permit signed with ECDSA by the holder's key (test key 1) is accepted
  for:
  - justification
  - what
  - whose
- id: permit-bad
  call: '0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers no address reverts with ECDSAInvalidSignature, so permit relies on ecrecover
  for:
  - what
- id: no-1271
  bytecode: '0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b'
  has: 1626ba7e
  absent: true
  says: the code never asks a contract signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder can approve a spender by calling approve directly, with no signature
  for:
  - action
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb8424e0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: XETH token (unverified): permit accepts only an ECDSA signature that recovers to the holder (tryRecover
    at 0x0e03 then the owner comparison), with no ERC-1271 selector in either form; approve works by direct call,
    also from an address with code. PQ-19, INFORMATIONAL; a candidate on bytecode evidence. Kept as the author wrote
    it; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad calls show permit accepts only the holder's ECDSA signature; approve-direct shows the direct path; neither 1626ba7e nor its shifted form 0b135d3f is in the code"
  claims: "9224efc0513386854436970cc942f85af529a33aa202d09b4787c73921acadf1"
related: []
---

## What happens

The XETH token lets a holder approve a spender with an ECDSA-signed permit, matched against the holder's address. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still works by a direct call.

## Evidence

- The [contract's code](https://etherscan.io/address/0xfb8424e027ed1c12e21e8d00f7445d5b8c98bc8b#code) is unverified; its permit recovers the signer with ecrecover and has no contract-signature check.

## Reviewer notes

### Mechanism

Unverified bytecode, compiled from OpenZeppelin v5 ERC20Permit and Ownable. permit (selector 0xd505accf, entry 0x2a7) checks the deadline (ERC2612ExpiredSignature), increments nonces[owner], hashes the EIP-2612 Permit struct with the domain separator, and calls tryRecover (0x0e03), the only caller of the ecrecover precompile (STATICCALL to 0x01 with all remaining gas). It reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument, then calls _approve (0x0d06). approve (0x095ea7b3) calls the same _approve with CALLER as the owner. No isValidSignature call. The other unknown functions (setAutoJoinEnabled, setStrictAutoJoin, setCommunityAddress) are owner-only settings for a transfer hook that calls a community contract; they do not touch signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is not in the code.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL), so the higher precompile price breaks nothing by itself.
- Ruled out: a second recovery: tryRecover at 0x0e03 is jumped to only from permit (0x398).
- Ruled out: a signature that another party holds and acts on later: a permit takes effect when submitted, and the holder can still approve directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
