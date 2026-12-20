---
id: contract-65257dd2-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only a relayer key fixed in its code"
status: confirmed
severity: INFORMATIONAL
justification: "A relayer key fixed in code validates sponsorship; if that account takes real code, sponsorship stops."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x65257dd2242b980d7529b1394d1e7997f284dbe5"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/223fa8b50973e0f0af790c7490bb241f831ae584a6ccb328a7571aa21fc3f14d.sol
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: 
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Deploy a replacement paymaster with a new relayer key before the relayer's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x65257dd2242b980d7529b1394d1e7997f284dbe5"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x65257dd2242b980d7529b1394d1e7997f284dbe5"
  has: "706431177041c87beb1c25fa29b92057cb3c7089"
  says: "the runtime code carries the signer address 706431177041c87beb1c25fa29b92057cb3c7089"
  for: [what, evidence-2, justification, action]
- id: key-getter
  call: "0x65257dd2242b980d7529b1394d1e7997f284dbe5"
  data: "0x8406c079"
  is: "0x000000000000000000000000706431177041c87beb1c25fa29b92057cb3c7089"
  says: "relayer() returns the fixed key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x706431177041c87beb1c25fa29b92057cb3c7089"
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
  claims: "29c14030c73c389c01e06e2c2f5cdf7c951f25b189898f2c294ae10dba016c35"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the relayer key fixed in its code. If that relayer's account takes real code, the paymaster refuses every operation.

## Evidence

- [validatePaymasterUserOp](code/223fa8b50973e0f0af790c7490bb241f831ae584a6ccb328a7571aa21fc3f14d.sol) recovers the signature with ecrecover and compares it with the relayer key fixed in its code.
- relayer() returns [0x7064…7089](https://etherscan.io/address/0x706431177041c87beb1c25fa29b92057cb3c7089) at the block.
- [The relayer account](https://etherscan.io/address/0x706431177041c87beb1c25fa29b92057cb3c7089) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0xf465c77e reaches the ecrecover precompile and compares the recovered address with the relayer key 0x706431177041c87beb1c25fa29b92057cb3c7089 embedded in the runtime code; relayer() returns the same address. The code has no function that replaces this key. Under EIP-8151 the recovery returns no address once the relayer's account has real code, so sponsorship stops. The users whose operations it sponsors lose: they submit the relayer's signature and cannot make the relayer's account vouch.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and the getter returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-20: #3805: confirmed.
