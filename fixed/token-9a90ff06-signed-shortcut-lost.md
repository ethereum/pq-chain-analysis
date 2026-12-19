---
id: token-9a90ff06-signed-shortcut-lost
format: 2
title: "Token permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9a90ff06e1244c71b76ec7e91f324cb388121f82"
  name: "Token"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9a90ff06e1244c71b76ec7e91f324cb388121f82#code
  proxy_of: "0x1c6e922ae325041baf9b9da3642a1375e2f5acd9"
  copies: 1
  family: "0x4390dc043bdda02d3ca7f09d4c163a5178043dbb7cc85062bc5d8d62eb328de3"
  upgradeable: "yes"
  admin: "0xa511294dbbf519c354e06565647901e77087ae1d"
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
  source: "0x1c6e922ae325041baf9b9da3642a1375e2f5acd9"
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: the permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x9a90ff06e1244c71b76ec7e91f324cb388121f82"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xf645eedf"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0x9a90ff06e1244c71b76ec7e91f324cb388121f82"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0x1c6e922ae325041baf9b9da3642a1375e2f5acd9"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at block 26590000 agree with the card and the header facts match the node"
  claims: "a56d238599554a36070f32f6d794b86bef00ccfa02f677647de08c720dc9806e"
---

## What happens

This Token token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x1c6e922ae325041baf9b9da3642a1375e2f5acd9#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The proxy](https://etherscan.io/address/0x9a90ff06e1244c71b76ec7e91f324cb388121f82#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of Token, an ERC-20 with an EIP-2612 permit. permit builds the EIP-712 digest and recovers it with ecrecover; the recovered address must be the holder named in the call, and the code has no ERC-1271 check beside it. approve sets the caller's allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers, deposits and withdrawals take no signature.

### Checks

- Header facts at block 26,590,000; row 253 of the post-snapshot proxy rows (#524, task #559), family `0x4390dc04`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).