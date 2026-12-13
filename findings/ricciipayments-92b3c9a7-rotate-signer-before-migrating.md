---
id: ricciipayments-92b3c9a7-rotate-signer-before-migrating
format: 2
title: "Subscription orders stop if the issuer's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the issuer's account takes real code; the admin can set another issuer."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x92b3c9a7bbcb913362bcc4d9862ce9ab6940c48e"
  name: "RicciiPayments"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x92b3c9a7bbcb913362bcc4d9862ce9ab6940c48e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb509d513c7dc392d083d636877e28ed2209cdeb8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh issuer with setIssuer before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x92b3c9a7bbcb913362bcc4d9862ce9ab6940c48e"
  file: "src/RicciiPayments.sol"
  lines: [161, 162]
  has: "require(err == ECDSA.RecoverError.NoError && signer == issuer, InvalidOrderSignature());"
  says: "an order must recover to the stored issuer"
  for: [what, evidence-1]
- id: setter
  source: "0x92b3c9a7bbcb913362bcc4d9862ce9ab6940c48e"
  file: "src/RicciiPayments.sol"
  line: 66
  has: "function setIssuer(address issuer_) external onlyAdmin {"
  says: "the admin replaces the issuer"
  for: [justification, action]
- id: issuer
  call: "0x92b3c9a7bbcb913362bcc4d9862ce9ab6940c48e"
  fn: "issuer()(address)"
  is: "0xa508bd1f8491de07b4ea786fbef535cdc7bb9714"
  says: "the issuer is 0xa508...9714"
  for: [evidence-2]
- id: issuer-code
  code: "0xa508bd1f8491de07b4ea786fbef535cdc7bb9714"
  is: "empty"
  says: "the issuer is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkOrder (RicciiPayments.sol:161-162) requires ecrecover == issuer; issuer is a plain key; onlyAdmin setIssuer (66) replaces it; no ERC-1271 path exists."
  claims: "cde1036609638e45454613968ae9096aee752e1ed19450adb75bba923dd10f4c"
related: []
---

## What happens

This payments contract accepts an order only with a signature by its issuer, recovered with ECDSA. If the issuer's account takes real code, orders stop until the admin sets another issuer.

## Evidence

- [_checkOrder](https://etherscan.io/address/0x92b3c9a7bbcb913362bcc4d9862ce9ab6940c48e#code) recovers the order digest and requires the stored issuer.
- [setIssuer](https://etherscan.io/address/0x92b3c9a7bbcb913362bcc4d9862ce9ab6940c48e#code) is the admin's.

## Reviewer notes

### Mechanism

_checkOrder (150-163) requires the sender to be the payer, builds the EIP-712 order digest, recovers it with ECDSA.tryRecoverCalldata and requires the result to equal issuer (161-162). setIssuer (66) is onlyAdmin. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 32 of the post-snapshot rows (#465, task #1436).
- The issuer is a plain key with nonce 1; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
