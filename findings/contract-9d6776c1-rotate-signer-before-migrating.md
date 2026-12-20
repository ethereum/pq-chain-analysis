---
id: contract-9d6776c1-rotate-signer-before-migrating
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
  address: "0x9d6776c134472939c8a6f37f37d2238a674cde12"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/8230dbf732fcb53ad2b30e94dec033470ca0943ed6b1ca482d75eabe663542b6.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x4e59b44847b379578588920ca78fbf26c0b4956c"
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
  selector: "0x9d6776c134472939c8a6f37f37d2238a674cde12"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x9d6776c134472939c8a6f37f37d2238a674cde12"
  has: "ba9cfe6a44979adddbf9f4342c65c4da9c5b207b"
  says: "the runtime code carries the signer address ba9cfe6a44979adddbf9f4342c65c4da9c5b207b"
  for: [what, evidence-2, justification, action]
- id: key-getter
  call: "0x9d6776c134472939c8a6f37f37d2238a674cde12"
  data: "0x23d9ac9b"
  is: "0x000000000000000000000000ba9cfe6a44979adddbf9f4342c65c4da9c5b207b"
  says: "verifyingSigner() returns the fixed key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xba9cfe6a44979adddbf9f4342c65c4da9c5b207b"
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
  claims: "6db319ab23b4caed130d405355aec3bc74c497e39310130ff30cc933b37e2366"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the signer key fixed in its code. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [validatePaymasterUserOp](code/8230dbf732fcb53ad2b30e94dec033470ca0943ed6b1ca482d75eabe663542b6.sol) recovers the signature with ecrecover and compares it with the signer key fixed in its code.
- verifyingSigner() returns [0xba9c…207b](https://etherscan.io/address/0xba9cfe6a44979adddbf9f4342c65c4da9c5b207b) at the block.
- [The signer account](https://etherscan.io/address/0xba9cfe6a44979adddbf9f4342c65c4da9c5b207b) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0xf465c77e reaches the ecrecover precompile and compares the recovered address with the signer key 0xba9cfe6a44979adddbf9f4342c65c4da9c5b207b embedded in the runtime code; verifyingSigner() returns the same address. The code has no function that replaces this key. Under EIP-8151 the recovery returns no address once the signer's account has real code, so sponsorship stops. The users whose operations it sponsors lose: they submit the signer's signature and cannot make the signer's account vouch.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and the getter returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: confirmed.
