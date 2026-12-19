---
id: contract-da104246-signed-shortcut-lost
format: 2
title: "Binghatti bond permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xda10424677e6a7203ae0f28ceccbf459ece20a3f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xda10424677e6a7203ae0f28ceccbf459ece20a3f#code
  proxy_of: "0xf5a787c93fbd9464f9d99fe27e532282d835744d"
  copies: 1
  family: "0x94c6069c63fafb314bb8e298d7fca17c0b0a1a71a0c71ee316327a0b87aaa29f"
  upgradeable: "yes"
  admin: "0xbb189adab3893b9d038478e1a2fac764e89bec4c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Holders whose accounts take real code approve with a direct call instead of a permit signature."
evidence_level: "bytecode"
checks:
- id: permit-foreign
  call: "0xda10424677e6a7203ae0f28ceccbf459ece20a3f"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xf645eedf"
  says: a permit with a foreign signature is refused
  for: [what, evidence-1, justification]
- id: approve
  call: "0xda10424677e6a7203ae0f28ceccbf459ece20a3f"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0xf5a787c93fbd9464f9d99fe27e532282d835744d"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [what, evidence-1]
- id: ecrecover-call
  bytecode: "0xf5a787c93fbd9464f9d99fe27e532282d835744d"
  has: 60019060a0016020604051602081039080840390855afa
  says: the runtime calls the ecrecover precompile (address 1) with all the gas it has
  for: [what, evidence-1]
- id: contract-name
  call: "0xda10424677e6a7203ae0f28ceccbf459ece20a3f"
  data: "0x06fdde03"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c426f6e6420546f6b656e2042696e67686174746920486f6c64696e6700000000"
  says: the token reports its name as Bond Token Binghatti Holding
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the runtime calls the ecrecover precompile and holds no ERC-1271 selector; a foreign permit reverts while a direct approve returns true, so only the signed approval is lost."
  claims: "11058afdef12b9d8c176fe2f0ae02ed24c4536b57399773d29439153a6cce8f9"
---

## What happens

Bond Token Binghatti Holding's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xf5a787c93fbd9464f9d99fe27e532282d835744d#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The proxy](https://etherscan.io/address/0xda10424677e6a7203ae0f28ceccbf459ece20a3f#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of an unverified ERC-20 whose permit recovers the holder's signature with the ecrecover precompile and requires it to be the holder named in the call; approve sets the caller's own allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers take no signature.

### Checks

- Header facts at block 26,590,000; row 278 of the post-snapshot proxy rows (#524, task #559), family `0x94c6069c`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).