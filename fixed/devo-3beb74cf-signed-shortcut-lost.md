---
id: devo-3beb74cf-signed-shortcut-lost
format: 2
title: DEVO holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  name: DeVo
  code: bytecode
  code_url: https://etherscan.io/address/0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd#code
  proxy_of: '0xad3fac9556eca16c75709c4c54750699f6b8f42e'
  copies: 2
  family: 9b2c00d6c6f3b26ae33bf07115c6061a
  upgradeable: 'yes'
  admin: '0xaf71994a402f950a87f0297b1270a90eb2f8bd43'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code-proxy
  code: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  is: contract
  bytes: 2261
  says: the address users call has contract code (the proxy shell), 2,261 bytes
  for:
  - what
- id: impl-slot
  storage: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xad3fac9556eca16c75709c4c54750699f6b8f42e'
  says: the proxy's EIP-1967 implementation slot names 0xad3fac9556eca16c75709c4c54750699f6b8f42e
  for:
  - what
- id: name
  call: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  fn: name()(string)
  is: DeVo
  says: the token's name at the block is DeVo
  for:
  - name
  - what
- id: supply
  call: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  fn: totalSupply()(uint256)
  is: '600000000000000000'
  says: the token has a supply of 600,000,000 DEVO (9 decimals) at this address
  for:
  - notes
- id: domain
  call: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x4be1a7aa7b62f8a298671f1dd99ffc52ab2b03998087940f11ab4560e363f2ac'
  says: the permit domain separator is bound to this proxy and this chain
  for:
  - evidence-1
- id: permit-fn
  selector: '0xad3fac9556eca16c75709c4c54750699f6b8f42e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit(holder, spender, value, deadline, v, r, s)
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xad3fac9556eca16c75709c4c54750699f6b8f42e'
  fn: approve(address,uint256)
  says: the implementation has a direct approve(spender, value)
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xad3fac9556eca16c75709c4c54750699f6b8f42e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xad3fac9556eca16c75709c4c54750699f6b8f42e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-sig-ok
  call: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  data: '0xd505accf000000000000000000000000a9cfcacb1a0ce3cf41b5f552210f554bac07d8710000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000003b9aca000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cc6e0a23f47bf8e4aa009f5a4b19ea9b2f0e613641ca509caa972130560754f376b26dc69ffb31ab0cc4eddd3aefb914b69b1862e89d21620cf51d0f9b691a4d0'
  from: '0x0000000000000000000000000000000000000003'
  is: 0x
  says: an off-chain permit signature for this holder is accepted from another address at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner-mismatch
  call: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000003b9aca000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cc6e0a23f47bf8e4aa009f5a4b19ea9b2f0e613641ca509caa972130560754f376b26dc69ffb31ab0cc4eddd3aefb914b69b1862e89d21620cf51d0f9b691a4d0'
  from: '0x0000000000000000000000000000000000000003'
  reverts: true
  says: the same signature is refused when the holder named in the call is another address
  for:
  - evidence-1
  - what
- id: permit-value-mismatch
  call: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  data: '0xd505accf000000000000000000000000a9cfcacb1a0ce3cf41b5f552210f554bac07d871000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cc6e0a23f47bf8e4aa009f5a4b19ea9b2f0e613641ca509caa972130560754f376b26dc69ffb31ab0cc4eddd3aefb914b69b1862e89d21620cf51d0f9b691a4d0'
  from: '0x0000000000000000000000000000000000000003'
  reverts: true
  says: the same signature is refused when the allowance amount differs
  for:
  - evidence-1
- id: approve-direct
  call: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1000000000
  from: '0xa9CfCaCb1a0cE3cf41B5F552210F554bac07d871'
  is: true
  says: approve from the holder's own address sets the allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-permit
  tx: '0x362cf05b54efa3476d655681c900a74253658c2819de3d4dc871bba89ca14241'
  to: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  ok: true
  says: that permit transaction went to this address and succeeded
  for:
  - evidence-3
  - what
- id: approval-log
  logs: '0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 17825026
  to: 17825026
  count: 1
  has: 1859cf10262c6528f4c53ff96a10d3a524741a38
  says: this address emitted one Approval in that block, naming the transaction's signer
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3beb74cf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The DEVO token at 0x3beb74cf is an AdminUpgradeabilityProxy whose EIP-1967 slot names 0xad3fac95,
    an implementation with no verified source; its runtime code has permit(holder,spender,value,deadline,v,r,s)
    and approve(spender,value) and no ERC-1271 selector. A real permit signature is accepted when another address
    presents it and refused when the holder or the amount is changed, and DOMAIN_SEPARATOR() is bound to this proxy.
    A holder whose account takes real code cannot produce a recoverable ECDSA signature, so permit stops while approve
    still works: PQ-19 migration notice, INFORMATIONAL. The implementation is unverified, so the card stays a candidate.
    The proxy''s admin 0xaf71994a can replace the implementation, which nothing in the card depends on.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. The proxy's EIP-1967 slot names 0xad3fac95, whose runtime code has permit(address,address,uint256,uint256,uint8,bytes32,bytes32) and approve(address,uint256) and no ERC-1271 selector; a real permit signature is accepted when presented by another address and refused when the holder or the amount is changed, and DOMAIN_SEPARATOR() is bound to this proxy. A holder whose account takes real code cannot produce a recoverable ECDSA signature, so permit stops while approve still works: a PQ-19 migration notice at INFORMATIONAL. The implementation has no verified source anywhere, so the card is correctly a candidate with bytecode evidence, and its header facts (name DeVo from name(), supply, implementation slot, admin) are backed."
  claims: "d02a1dbe8dfa2c3e0c51e158a2ef76c12de815f8f66200f406b32ffb5d9bb26a"
related: []
---

## What happens

DEVO is a token that runs behind a proxy. permit grants a spender an allowance from a holder's offline ECDSA signature; approve does the same from the holder's own call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xad3fac9556eca16c75709c4c54750699f6b8f42e#code) accepts an off-chain signature for the holder named in the call; a changed holder or amount is refused.
- [approve](https://etherscan.io/address/0x3beb74cf106c7fc23cb30e65d1f63f377e497ccd#code) sets the caller's own allowance with no signature.
- [A permit transaction](https://etherscan.io/tx/0x362cf05b54efa3476d655681c900a74253658c2819de3d4dc871bba89ca14241) to this address succeeded and emitted Approval for its signer.

## Reviewer notes

### Mechanism

At the implementation 0xad3fac9556eca16c75709c4c54750699f6b8f42e, permit(holder, spender, value, deadline, v, r, s) builds an EIP-2612 digest from DOMAIN_SEPARATOR() (0x4be1a7aa7b62f8a298671f1dd99ffc52ab2b03998087940f11ab4560e363f2ac, the hash of name DeVo, version 1, chain 1 and this proxy), recovers the signer from (v, r, s), requires it to equal the holder named in the call, then sets the allowance and increments the nonce. approve(spender, value) sets the caller's own allowance and needs no signature. The proxy delegates to the implementation, so permit runs at this address. No ERC-1271 selector is in the code, so nothing asks a holder's account. Under EIP-8151 the recovery returns no address for an account with real code, so that holder's permit reverts; approve still works, and an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-test path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit is refused when the holder named in the call is not the signer.
- Ruled out: Another signed function left out of the card: the decompiled code holds one recovery, inside permit (0xd505accf), and the study's scan counts one ecrecover.
- Ruled out: An unused implementation: the proxy answers permit with a signature built on its own domain separator at the block, so this code runs at this address.
- Ruled out: A closed or gated signed path: permit succeeds from a caller that is neither the holder nor the spender; its only guards are the deadline and the nonce.
- Ruled out: A gas amount fixed in the code, which would break with nobody migrating: the code has one gas-forwarding STATICCALL, and the study's scan records no fixed recovery gas (ec_gas_const null).
- Ruled out: A replay to cite: the dossier's family has no replays for this row, so none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
