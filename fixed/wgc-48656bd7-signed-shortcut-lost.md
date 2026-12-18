---
id: wgc-48656bd7-signed-shortcut-lost
format: 2
title: "WGC permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x48656bd7d9e80569209964887bed4264fc6c386a"
  name: "WGC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x48656bd7d9e80569209964887bed4264fc6c386a#code
  proxy_of: "0x05967b5490499bc4ec9f32b9cebbe31f4ba402be"
  copies: 1
  family: "0x9281d1078c7717d554b03cab06f8f139c261de316578a2dc5ccb167cf1e48f67"
  upgradeable: "yes"
  admin: "0xece5f9caa311141a972458483422db61e8922644"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Holders whose accounts take real code approve with a direct call instead of a permit signature."
evidence_level: "source"
checks:
- id: permit-recover
  source: "0x05967b5490499bc4ec9f32b9cebbe31f4ba402be"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 64
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: the permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: nuance-1271
  source: "0x05967b5490499bc4ec9f32b9cebbe31f4ba402be"
  file: v3/extensions/EIP3009Upgradeable.sol
  line: 333
  has: "if (!SignatureChecker.isValidSignatureNow(from, digest, signature)) revert InvalidSignature();"
  says: the EIP-3009 transfer authorizations ask a code-bearing signer by ERC-1271 first
  for: [what]
- id: permit-foreign
  call: "0x48656bd7d9e80569209964887bed4264fc6c386a"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xf645eedf"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0x48656bd7d9e80569209964887bed4264fc6c386a"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the permit refuses a foreign signature while approve sets the same allowance without one, the EIP-3009 transfer authorizations ask a code-bearing signer by ERC-1271 first, and the header facts re-read at block 26590000 match the card"
  claims: "d52c046cdb2bc3229328907d4bac206cb4692d022cd1cd94b339324bc3950e3d"
---

## What happens

This WGC token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x05967b5490499bc4ec9f32b9cebbe31f4ba402be#code) recovers the holder's signature with ecrecover; a code-bearing signer is asked by ERC-1271 where the flow supports it.
- [The proxy](https://etherscan.io/address/0x48656bd7d9e80569209964887bed4264fc6c386a#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of WGC, an ERC-20 with an EIP-2612 permit. permit builds the EIP-712 digest and recovers it with ecrecover; the recovered address must be the holder named in the call, and the code has no ERC-1271 check beside it. approve sets the caller's allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers, deposits and withdrawals take no signature. The eip-3009 transfer authorizations ask a code-bearing signer by erc-1271 first.

### Checks

- Header facts at block 26,590,000; row 277 of the post-snapshot proxy rows (#524, task #559), family `0x9281d107`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).