---
id: verifyingpaymaster-07918ee1-rotate-signer-before-migrating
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
  address: "0x07918ee1da19631dce0a6971dd57c3fcbf6fb485"
  name: "VerifyingPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x07918ee1da19631dce0a6971dd57c3fcbf6fb485#code
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0xef18551a76b2738293587b2f82de738d276c8b60"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Deploy a replacement paymaster with a new signer before the signer's account takes real code."
evidence_level: source
checks:
- id: signer-immutable
  source: "0x07918ee1da19631dce0a6971dd57c3fcbf6fb485"
  file: "contracts/paymaster/VerifyingPaymaster.sol"
  line: 24
  has: "address public immutable verifyingSigner;"
  says: "the paymaster fixes its signer at deployment"
  for: [what, evidence-1, justification, action]
- id: signer-check
  source: "0x07918ee1da19631dce0a6971dd57c3fcbf6fb485"
  file: "contracts/paymaster/VerifyingPaymaster.sol"
  line: 142
  has: "if (verifyingSigner != ECDSA.recover(hash, signature)) {"
  says: "sponsorship is refused unless the signature recovers the fixed signer"
  for: [what, evidence-1, justification]
- id: signer-getter
  call: "0x07918ee1da19631dce0a6971dd57c3fcbf6fb485"
  data: "0x23d9ac9b"
  is: "0x000000000000000000000000c3dcfc0467dd45de8e80a9d9515186d009671557"
  says: "verifyingSigner() returns the fixed signer at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xc3dcfc0467dd45de8e80a9d9515186d009671557"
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
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyingSigner is immutable and checked against ECDSA.recover; the getter and the empty signer code pass; sponsored users cannot make the signer vouch: third-party holds"
  claims: "e1fb733d69db8d581202507e217ac14fcd5449050f3ba0e1ec6b984352c4384d"
related: []
---

## What happens

An ERC-4337 paymaster: _validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the immutable signer key it fixes at deployment. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [VerifyingPaymaster.sol](https://etherscan.io/address/0x07918ee1da19631dce0a6971dd57c3fcbf6fb485#code) fixes verifyingSigner and refuses a signature that does not recover it.
- verifyingSigner() returns [0xc3dc…1557](https://etherscan.io/address/0xc3dcfc0467dd45de8e80a9d9515186d009671557) at the block.
- [The signer account](https://etherscan.io/address/0xc3dcfc0467dd45de8e80a9d9515186d009671557) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

VerifyingPaymaster fixes verifyingSigner at deployment (line 24) and _validatePaymasterUserOp refuses the operation unless ECDSA.recover gives that signer (line 142). As an immutable, the signer can be replaced only by a new deployment. Under EIP-8151 the recovery returns no address once the signer's account has real code, so every sponsorship is refused. The users whose operations it sponsors lose: they submit the signer's signature and cannot make the signer's account vouch.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: confirmed.
