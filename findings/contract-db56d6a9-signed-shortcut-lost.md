---
id: contract-db56d6a9-signed-shortcut-lost
format: 2
title: NOOP token permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses only signed permits; a direct approve still works and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb56d6a91e1850addcce456ef9651ade12bb3f3e'
  code: bytecode
  code_url: https://etherscan.io/address/0xdb56d6a91e1850addcce456ef9651ade12bb3f3e#code
  copies: 2
  family: 7ef127b6c00be17a940191876b75d146
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; their permit signatures stop being
  accepted.
evidence_level: bytecode
checks:
- id: name
  call: '0xdb56d6a91e1850addcce456ef9651ade12bb3f3e'
  fn: name()(string)
  args: []
  is: noop.md
  says: the token is named noop.md
  for:
  - what
- id: sel-permit
  selector: '0xdb56d6a91e1850addcce456ef9651ade12bb3f3e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: ecrecover
  bytecode: '0xdb56d6a91e1850addcce456ef9651ade12bb3f3e'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: permit-ok
  call: '0xdb56d6a91e1850addcce456ef9651ade12bb3f3e'
  data: '0xd505accf0000000000000000000000004a88b3dec80614035cae5b64ffd66b328402a5ae0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c987265ab061bc1ad57ed51bc115ad0808213fd4481296ed932a02b20a78ccd7553b57752bffddcc1693ecae4d752ac42cd263f660ba80bc8cc599f98b1a4c8a7'
  is: 0x
  says: a permit signed with ECDSA by the named holder (a throwaway key) is accepted
  for:
  - what
- id: permit-bad
  call: '0xdb56d6a91e1850addcce456ef9651ade12bb3f3e'
  data: '0xd505accf00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c987265ab061bc1ad57ed51bc115ad0808213fd4481296ed932a02b20a78ccd7553b57752bffddcc1693ecae4d752ac42cd263f660ba80bc8cc599f98b1a4c8a7'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another named holder reverts with ERC2612InvalidSigner: the recovered address must
    equal the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdb56d6a91e1850addcce456ef9651ade12bb3f3e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xdb56d6a91e1850addcce456ef9651ade12bb3f3e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x4a88b3dec80614035cae5b64ffd66b328402a5ae'
  is: true
  says: a holder can set an allowance by calling approve directly, with no signature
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
- who: r-db56d6a9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NOOP (noop.md) token: an OpenZeppelin-style permit accepts only a signature recovering
    the named holder, no ERC-1271 path; approve stays open. A migration notice: re-rated from the study''s LOW to
    INFORMATIONAL (PQ-19). Refuter agreed. Candidate on bytecode evidence; whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ed9e98a12e5f0c6cc3bfea1e8109031d34ad747521898db03e38ba598344cb4f"
related: []
---

## What happens

The NOOP (noop.md) token's permit sets an allowance only when the ECDSA signature recovers the holder named in the call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve called directly still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0xdb56d6a91e1850addcce456ef9651ade12bb3f3e#code) rejects a permit whose signature recovers another address than the named holder, and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompilation. permit (selector 0xd505accf) checks the deadline, builds the EIP-2612 digest with the holder's nonce, recovers the signer through the ecrecover precompile (PUSH1 1, GAS, STATICCALL: all remaining gas is forwarded) and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address differs from the owner argument; otherwise it sets the allowance and emits Approval. A call at the block with a valid signature from a throwaway key succeeds; the same signature with another owner reverts with ERC2612InvalidSigner. approve sets the caller's allowance with no signature. The code has no isValidSignature call, so an owner with real code has no way to authorise a permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the bytes 1626ba7e are absent from the code.
- Ruled out: a fixed gas amount to the precompile: the only STATICCALL is preceded by PUSH1 1 and GAS, so it forwards all remaining gas.
- Ruled out: an unused implementation: the address is not a proxy and has its own state (total supply of 1e27 units, name noop.md).
- Ruled out: a direct path missing: approve called from a plain address at the block returns true.
- Ruled out: launch transfer limits: limitsActive() is false at the block, so they do not apply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
