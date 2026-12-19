---
id: verifyingpaymaster-03ea35db-rotate-signer-before-migrating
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
  address: "0x03ea35db422bb24078416965610242913c13a656"
  name: "VerifyingPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03ea35db422bb24078416965610242913c13a656#code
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
  source: "0x03ea35db422bb24078416965610242913c13a656"
  file: "contracts/paymaster/VerifyingPaymaster.sol"
  line: 24
  has: "address public immutable verifyingSigner;"
  says: "the paymaster fixes its signer at deployment"
  for: [what, evidence-1, justification, action]
- id: signer-check
  source: "0x03ea35db422bb24078416965610242913c13a656"
  file: "contracts/paymaster/VerifyingPaymaster.sol"
  line: 142
  has: "if (verifyingSigner != ECDSA.recover(hash, signature)) {"
  says: "sponsorship is refused unless the signature recovers the fixed signer"
  for: [what, evidence-1, justification]
- id: signer-getter
  call: "0x03ea35db422bb24078416965610242913c13a656"
  data: "0x23d9ac9b"
  is: "0x0000000000000000000000006254342cc6bc1b3ddd75cf214765964dfacb9360"
  says: "verifyingSigner() returns the fixed signer at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x6254342cc6bc1b3ddd75cf214765964dfacb9360"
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
  note: "tools/verify_card.py, another model, from --prepare: verifyingSigner is immutable (line 24) and checked against ECDSA.recover (line 142); the getter and the empty signer code pass; sponsored users cannot make the signer vouch: third-party holds"
  claims: "370e01ca12d85a8a3b89d2dfb597d37c9abaacf4db9a6e5cfeef1257ab3d9f07"
related: []
---

## What happens

An ERC-4337 paymaster: _validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the immutable signer key it fixes at deployment. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [VerifyingPaymaster.sol](https://etherscan.io/address/0x03ea35db422bb24078416965610242913c13a656#code) fixes verifyingSigner and refuses a signature that does not recover it.
- verifyingSigner() returns [0x6254…9360](https://etherscan.io/address/0x6254342cc6bc1b3ddd75cf214765964dfacb9360) at the block.
- [The signer account](https://etherscan.io/address/0x6254342cc6bc1b3ddd75cf214765964dfacb9360) has no code at the block, so an ECDSA key still controls it.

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
