---
id: contract-75d2be78-rotate-signer-before-migrating
format: 2
title: Signed requests stop if the trusted signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can store a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  code: bytecode
  code_url: https://etherscan.io/address/0x75d2be781770befa5e939ddd9df657fd52fe1385#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83ac55781e262236bce9b6b0149f204ad021cd02'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Store a new signer with setTrustedSigner before moving the trusted signer's account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  has: 5b5f6001888888886040515f81526020016040526040516135a59493929190614797565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with STATICCALL and all remaining gas
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  has: 60045f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166117cb6117c56117c086612353565b6123df565b846123f8565b73ffffffffffffffffffffffffffffffffffffffff1614611818576040517f8baa579f
  says: request kind 1 compares the recovered address with storage slot 4 and reverts with InvalidSignature when
    they differ
  for:
  - evidence-1
  - justification
  - what
- id: verify2
  bytecode: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  has: 60045f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16611df6611df0611deb85612c7f565b6123df565b836123f8565b73ffffffffffffffffffffffffffffffffffffffff1614611e43576040517f8baa579f
  says: request kind 2 makes the same comparison with storage slot 4
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  has: 5b60025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610732576040517f5fc483c500000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b5f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1603610797576040517fd92e233d00000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b8073ffffffffffffffffffffffffffffffffffffffff1660045f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff167feeb293e1f8f3a9db91ade748726387ed1352ca78f5430c5f06fe3d1e1ad50579
  says: setTrustedSigner requires the caller to be the owner in slot 2, refuses zero, and emits SignerChanged before
    writing slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  fn: setTrustedSigner(address)
  says: setTrustedSigner is in the dispatcher
  for:
  - notes
- id: owner
  call: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  fn: owner()(address)
  is: '0x83ac55781e262236bce9b6b0149f204ad021cd02'
  says: the owner who can call setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  slot: 4
  is: '0x83ac55781e262236bce9b6b0149f204ad021cd02'
  says: the stored trusted signer is the same address as the owner
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: signer-eoa
  code: '0x83ac55781e262236bce9b6b0149f204ad021cd02'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: no1271
  selector: '0x75d2be781770befa5e939ddd9df657fd52fe1385'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75d2be78, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified contract whose signed function accepts two request kinds only when ECDSA recovers the
    trusted signer in slot 4; the owner can replace it with setTrustedSigner (a msg.sender check). PQ-17, INFORMATIONAL:
    owner and signer are one live account without code; rotate before it takes real code. A candidate on bytecode
    evidence. Kept as the author wrote it; the refuter read the bytecode and agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares ecrecover result with slot 4 for kinds 1 and 2 (checks verify, verify2); owner-gated setTrustedSigner rewrites it; owner = signer, no code"
  claims: "87837f6732a0efc9c9c4b07943b766f3a6e99d2cf125ecc3aea4b24a03643cc4"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks re-read: kinds 1 and 2 compare ecrecover with slot 4, setTrustedSigner is owner-gated, owner equals signer without code; the family replay runs today, all checks matched"
  claims: "87837f6732a0efc9c9c4b07943b766f3a6e99d2cf125ecc3aea4b24a03643cc4"
related: []
---

## What happens

This contract carries out two kinds of request only when an ECDSA signature recovers to one stored trusted signer key. If that key's account takes real code, these requests fail until the owner stores a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x75d2be781770befa5e939ddd9df657fd52fe1385#code) compares the recovered address with the stored trusted signer and reverts otherwise.
- Its owner, the [same address as the signer](https://etherscan.io/address/0x83ac55781e262236bce9b6b0149f204ad021cd02), can store a new signer with setTrustedSigner.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler. A request entry decodes a kind byte and dispatches kinds 1, 2 and 3 (0x0cac). Kinds 1 (0x175c) and 2 (0x1d8a) hash the request, recover the signer with the ecrecover precompile (STATICCALL to address 1 at 0x35b6, after the s-value bound check at 0x3546) and compare it with storage slot 4 (trustedSigner); a mismatch reverts with InvalidSignature (0x8baa579f). Kind 3 (0x2045) needs no signature and reads a per-caller record. setTrustedSigner (0x56a1c701, body at 0x06ac) requires msg.sender to equal slot 2 (owner), refuses the zero address and writes slot 4, emitting SignerChanged. At block 26,438,999 the owner and the trusted signer are both 0x83ac...cd02, an account without code (nonce 6,827). Because setTrustedSigner checks msg.sender, not a signature, the owner can still call it after its own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the code.
- Ruled out: a break under EIP-8151 alone: the family's one replay (tx 0xcc803f...a60) succeeds under the eip8151 run as today, so no gas amount fails.
- Ruled out: an unset or contract key: trustedSigner is 0x83ac...cd02, which has no code at the block.
- Ruled out: a proxy or other copies: the code is not a proxy and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
