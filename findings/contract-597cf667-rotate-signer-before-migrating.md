---
id: contract-597cf667-rotate-signer-before-migrating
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
  address: "0x597cf667619dbd9378388eeda75c92737ff00479"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/ab48cc5adec4a3046a2e03127ef22c574a286595481ac348351ece47f6380bd6.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x5610a14aaadb87b43244fbd446491485253a22fc"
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
  selector: "0x597cf667619dbd9378388eeda75c92737ff00479"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x597cf667619dbd9378388eeda75c92737ff00479"
  has: "2e2cc5c8ceafcf56917b3652367435daa9f60e86"
  says: "the runtime code carries the signer address 2e2cc5c8ceafcf56917b3652367435daa9f60e86"
  for: [what, evidence-2, justification, action]
- id: key-getter
  call: "0x597cf667619dbd9378388eeda75c92737ff00479"
  data: "0x23d9ac9b"
  is: "0x0000000000000000000000002e2cc5c8ceafcf56917b3652367435daa9f60e86"
  says: "verifyingSigner() returns the fixed key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x2e2cc5c8ceafcf56917b3652367435daa9f60e86"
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
  claims: "aa4df5fe598f138529c7de3a8e91b2764a017f4fbde9fc35a72d0a4a7ef53240"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the signer key fixed in its code. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [validatePaymasterUserOp](code/ab48cc5adec4a3046a2e03127ef22c574a286595481ac348351ece47f6380bd6.sol) recovers the signature with ecrecover and compares it with the signer key fixed in its code.
- verifyingSigner() returns [0x2e2c…0e86](https://etherscan.io/address/0x2e2cc5c8ceafcf56917b3652367435daa9f60e86) at the block.
- [The signer account](https://etherscan.io/address/0x2e2cc5c8ceafcf56917b3652367435daa9f60e86) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0xf465c77e reaches the ecrecover precompile and compares the recovered address with the signer key 0x2e2cc5c8ceafcf56917b3652367435daa9f60e86 embedded in the runtime code; verifyingSigner() returns the same address. The code has no function that replaces this key. Under EIP-8151 the recovery returns no address once the signer's account has real code, so sponsorship stops. The users whose operations it sponsors lose: they submit the signer's signature and cannot make the signer's account vouch.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and the getter returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: confirmed.
