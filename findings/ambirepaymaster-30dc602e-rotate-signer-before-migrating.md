---
id: ambirepaymaster-30dc602e-rotate-signer-before-migrating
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
  address: "0x30dc602e16b957b333ad1369fd115282d4df44f5"
  name: "AmbirePaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x30dc602e16b957b333ad1369fd115282d4df44f5#code
  proxy_of: 
  copies: 3
  family: aff4750440805e532411deef5345fc4e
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
action: "Deploy a replacement paymaster with a new relayer before the relayer's account takes real code."
evidence_level: source
checks:
- id: relayer-immutable
  source: "0x30dc602e16b957b333ad1369fd115282d4df44f5"
  file: "src/AmbirePaymaster.sol"
  line: 11
  has: "address immutable public relayer;"
  says: "the paymaster fixes its relayer at deployment"
  for: [what, evidence-1, justification, action]
- id: relayer-check
  source: "0x30dc602e16b957b333ad1369fd115282d4df44f5"
  file: "src/AmbirePaymaster.sol"
  line: 90
  has: "bool isValidSig = recovered == relayer;"
  says: "sponsorship is accepted only when the recovery equals the fixed relayer"
  for: [what, evidence-1, justification]
- id: ecdsa
  source: "0x30dc602e16b957b333ad1369fd115282d4df44f5"
  file: "src/libs/SignatureValidator.sol"
  line: 103
  has: "signerKey = ecrecover(hash, v, r, s);"
  says: "the standard signature mode recovers the signer with ecrecover"
  for: [what, evidence-1]
- id: relayer-getter
  call: "0x30dc602e16b957b333ad1369fd115282d4df44f5"
  data: "0x8406c079"
  is: "0x000000000000000000000000d70994e8d6d4e70cbc4259acafc2e13ea8d83868"
  says: "relayer() returns the fixed relayer at the block"
  for: [what, evidence-2]
- id: relayer-code
  code: "0xd70994e8d6d4e70cbc4259acafc2e13ea8d83868"
  is: "empty"
  says: "the relayer account has no code at the block, so an ECDSA key controls it"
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
  note: "tools/verify_card.py, another model, from --prepare: relayer is immutable (line 11) and sponsorship needs recovered == relayer (line 90, ecrecover at SignatureValidator.sol 103); getter and empty relayer code pass; third-party holds"
  claims: "52e71581dfb5159a433b87752ae29953c2df4e360a10e72e5b2e5a537f1d2a82"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the immutable relayer key it fixes at deployment. If that relayer's account takes real code, the paymaster refuses every operation.

## Evidence

- [AmbirePaymaster.sol](https://etherscan.io/address/0x30dc602e16b957b333ad1369fd115282d4df44f5#code) fixes relayer and accepts a signature only when the recovery equals it.
- relayer() returns [0xd709…3868](https://etherscan.io/address/0xd70994e8d6d4e70cbc4259acafc2e13ea8d83868) at the block.
- [The relayer account](https://etherscan.io/address/0xd70994e8d6d4e70cbc4259acafc2e13ea8d83868) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

AmbirePaymaster fixes relayer at deployment (src/AmbirePaymaster.sol, line 11). validatePaymasterUserOp recovers the signer through SignatureValidator (ecrecover, src/libs/SignatureValidator.sol line 103) and accepts only when recovered == relayer (AmbirePaymaster.sol line 90). As an immutable, the relayer can be replaced only by a new deployment. Under EIP-8151 the recovery returns no address once the relayer's account has real code, so every sponsorship is refused. The users whose operations it sponsors lose: they submit the relayer's signature and cannot make the relayer's account vouch.

### Checks

- Header facts: this address alone, at block 26,660,000; 3 addresses run this code; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: confirmed.
