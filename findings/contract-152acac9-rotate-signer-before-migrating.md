---
id: contract-152acac9-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only a signer key fixed in its code"
status: confirmed
severity: INFORMATIONAL
justification: "A signer key fixed in code validates sponsorship; if that account takes real code, sponsorship stops."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x152acac9406aa29c30c50cc95e68fb0e1f764cd2"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/121ea8d6599c3db1b2257d4a613597334756b9c99f54fdbbcd006239014dc10a.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0xf1fb9a6a3436feb0af1de39f17c7b46cf5526957"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Deploy a replacement paymaster with a new signer key before the signer's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x152acac9406aa29c30c50cc95e68fb0e1f764cd2"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x152acac9406aa29c30c50cc95e68fb0e1f764cd2"
  has: "f1fb9a6a3436feb0af1de39f17c7b46cf5526957"
  says: "the runtime code carries the signer address f1fb9a6a3436feb0af1de39f17c7b46cf5526957"
  for: [what, evidence-2, justification, action]
- id: key-getter
  call: "0x152acac9406aa29c30c50cc95e68fb0e1f764cd2"
  data: "0x23d9ac9b"
  is: "0x000000000000000000000000f1fb9a6a3436feb0af1de39f17c7b46cf5526957"
  says: "verifyingSigner() returns the fixed key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xf1fb9a6a3436feb0af1de39f17c7b46cf5526957"
  is: "empty"
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the runtime code embeds the signer the getter returns, the signer has no code; sponsored users submit its signature and cannot make it vouch: third-party holds"
  claims: "7eea9b63ee4caab522217082cb578e65d2827c55468c5e49fdf68f55bd221288"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the signer key fixed in its code. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [validatePaymasterUserOp](code/121ea8d6599c3db1b2257d4a613597334756b9c99f54fdbbcd006239014dc10a.sol) recovers the signature with ecrecover and compares it with the signer key fixed in its code.
- verifyingSigner() returns [0xf1fb…6957](https://etherscan.io/address/0xf1fb9a6a3436feb0af1de39f17c7b46cf5526957) at the block.
- [The signer account](https://etherscan.io/address/0xf1fb9a6a3436feb0af1de39f17c7b46cf5526957) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0xf465c77e reaches the ecrecover precompile and compares the recovered address with the signer key 0xf1fb9a6a3436feb0af1de39f17c7b46cf5526957 embedded in the runtime code; verifyingSigner() returns the same address. The code has no function that replaces this key. Under EIP-8151 the recovery returns no address once the signer's account has real code, so sponsorship stops. The users whose operations it sponsors lose: they submit the signer's signature and cannot make the signer's account vouch.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and the getter returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: confirmed.
