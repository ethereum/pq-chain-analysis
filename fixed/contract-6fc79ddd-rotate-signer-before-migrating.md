---
id: contract-6fc79ddd-rotate-signer-before-migrating
format: 2
title: Signing keys must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signing key's account takes real code; the role can be granted to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fc79ddd0379fd11d67dd73056465e822b843d13'
  code: bytecode
  code_url: https://etherscan.io/address/0x6fc79ddd0379fd11d67dd73056465e822b843d13#code
  proxy_of: '0x1fd0fb3f9931a820ce63d6f4caefea30ee18a94a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaf3d7e4cbb718ec026d88b330dd68abbbdc6e5c3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signing role to a new key with grantRole before a current signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x1fd0fb3f9931a820ce63d6f4caefea30ee18a94a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with a 65-byte signature
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0x1fd0fb3f9931a820ce63d6f4caefea30ee18a94a'
  has: 72a0865454c18febf85bd05d0befda508e9700b59afa1cafd4bac1117561a8b4
  says: the code holds the role constant it checks the recovered signer against
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x1fd0fb3f9931a820ce63d6f4caefea30ee18a94a'
  absent: true
  has: 1626ba7e
  says: the ERC-1271 selector is absent from the code
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0x1fd0fb3f9931a820ce63d6f4caefea30ee18a94a'
  absent: true
  has: 0b135d3f
  says: the shifted form of the ERC-1271 selector is absent too
  for:
  - evidence-1
  - what
- id: grant
  selector: '0x1fd0fb3f9931a820ce63d6f4caefea30ee18a94a'
  fn: grantRole(bytes32,address)
  says: the implementation code has grantRole, which the proxy runs
  for:
  - action
  - justification
- id: roleadmin
  call: '0x6fc79ddd0379fd11d67dd73056465e822b843d13'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x72a0865454c18febf85bd05d0befda508e9700b59afa1cafd4bac1117561a8b4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signing role is administered by the default admin role
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6fc79ddd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what: card never says the contract looks idle: no logs of the proxy in blocks 26437000-26438999
    (check quiet-2000); say so; no check shows a current holder of the signing role; the card should not imply a
    live signer until one is shown'
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter objected that the card does not say the contract looks idle and that no check shows who
    holds the signing role. Both are written under the card''s Questions (role holders need RoleGranted logs, which
    the gateway does not give), the card stays a candidate; the card reviewer accepted it. An idle claim from a
    2,000-block log window was not added: too short to mean idle.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover plus hasRole(0x72a08654...) present and ERC-1271 selectors absent in implementation 0x1fd0fb3f (checks recover, role, no1271, no1271b); grantRole exists, role admin is default admin."
  claims: "eb94ee74fdad56bed9e04cfd4bcbcf8475b418d87c3174a09fecc49c6fa15be9"
related: []
---

## What happens

This contract recovers an ECDSA signature and accepts it only if the signer holds an access-control role. A signer whose account takes real code stops being recognised; an EIP-7702 delegation keeps working.

## Evidence

- The [unverified runtime code](https://etherscan.io/address/0x1fd0fb3f9931a820ce63d6f4caefea30ee18a94a#code) behind this proxy calls ecrecover and has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code (the verified source in the dossier is OpenZeppelin upgrades test fixtures, not this deployment). The proxy (EIP-1967, slot 0x3608...) runs 0x1fd0fb3f.... In its code, three entry points hash their arguments, recover the signer with ecrecover (65-byte signature) and require hasRole(role 0x72a08654...a8b4, signer) via the OpenZeppelin AccessControl mapping at slot 0x65, then check a signature age against the setting in slot 0xce (600 s). No ERC-1271 call exists in the code. Signer role holders cannot be read without logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: neither 0x1626ba7e nor its shifted form 0x0b135d3f appears in the code.
- Ruled out: idle contract: the proxy is configured (exchangeFee 1e15, not paused), but its use in the last 90 days is not shown by any check.

### Questions

- Who holds the signing role 0x72a0865454c18febf85bd05d0befda508e9700b59afa1cafd4bac1117561a8b4 and DEFAULT_ADMIN_ROLE, and is any signer an account that could take real code? Needs RoleGranted logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
