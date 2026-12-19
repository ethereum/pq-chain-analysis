---
id: contract-1158a982-signed-shortcut-lost
format: 2
title: "Max permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1158a9827a793762b344e6f969c3e414a1fe412b"
  name: "Max"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1158a9827a793762b344e6f969c3e414a1fe412b#code
  proxy_of: "0xaa02a7ecb7352eb14991486ad8b1a84fa2b0dfdf"
  copies: 1
  family: "0x52422e8186c4f66e1d11813bd49708fef3887cc3230406de8ae2d4e173a3b0e0"
  upgradeable: "yes"
  admin: "0xb74365ad8ab73ec89a6076063f4c55ae5fbbdeb8"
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
- id: permit-foreign
  call: "0x1158a9827a793762b344e6f969c3e414a1fe412b"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "ECDSA: invalid signature"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0x1158a9827a793762b344e6f969c3e414a1fe412b"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0xaa02a7ecb7352eb14991486ad8b1a84fa2b0dfdf"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [what]
- id: permit-recover
  source: "0xaa02a7ecb7352eb14991486ad8b1a84fa2b0dfdf"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 71
  has: "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"
  says: the permit requires the ECDSA recovery to return the holder
  for: [what, evidence-1]
- id: permit-owner
  source: "0xaa02a7ecb7352eb14991486ad8b1a84fa2b0dfdf"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 72
  has: "require(signer == owner, \"ERC20Permit: invalid signature\");"
  says: a signature recovering anyone but the holder is refused
  for: [what, justification]
- id: contract-name
  source: "0xaa02a7ecb7352eb14991486ad8b1a84fa2b0dfdf"
  file: "contracts/Max.sol"
  line: 19
  has: "contract Max is IMax, ERC20PermitUpgradeable, OwnableUpgradeable {"
  says: the implementation's verified source declares contract Max
  for: [name]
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
  claims: "2402e44c027bbf7d74729de38173655f5c428f1078ec1cc8932b30e77f329270"
---

## What happens

Max's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xaa02a7ecb7352eb14991486ad8b1a84fa2b0dfdf#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The proxy](https://etherscan.io/address/0x1158a9827a793762b344e6f969c3e414a1fe412b#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of Max (implementation 0xaa02a7ec, contracts/Max.sol), an ERC-20 with an EIP-2612 permit that recovers the holder's signature with ecrecover and requires it to be the holder named in the call; approve sets the caller's own allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers take no signature.

### Checks

- Header facts at block 26,590,000; row 256 of the post-snapshot proxy rows (#524, task #559), family `0x52422e81`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).
- 2026-12-10: confirmed; the implementation turned out verified (contract Max), so the card now names it and cites the permit's source lines.