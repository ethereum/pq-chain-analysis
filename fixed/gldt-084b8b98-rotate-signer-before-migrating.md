---
id: gldt-084b8b98-rotate-signer-before-migrating
format: 2
title: "GLDT claims and admin actions stop if the signer keys' accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Vouchers and admin calls verify against two stored signer keys; only a signed execute replaces them."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x084b8b9819573a5ebc92b834e06608e0f41f383b"
  name: "GLDT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x084b8b9819573a5ebc92b834e06608e0f41f383b#code
  proxy_of: "0x3edee9cc86d58036587fb00a8b6f68a81572b708"
  copies: 1
  family: "0xde7c07de07e4a0c79004a1b6d209a213cea651c680f5734a611f41f131013db2"
  upgradeable: "yes"
  admin: "0x084b8b9819573a5ebc92b834e06608e0f41f383b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate both signer keys by a signed execute before either key's account takes real code."
evidence_level: "source"
checks:
- id: claim-recover
  source: "0x3edee9cc86d58036587fb00a8b6f68a81572b708"
  file: src/GLDT.sol
  line: 126
  has: "if (ECDSA.recover(digest, signature) != $.icpSigner) revert BadSignature();"
  says: ICP burn claims require the stored icpSigner key
  for: [what, evidence-1]
- id: execute-recover
  source: "0x3edee9cc86d58036587fb00a8b6f68a81572b708"
  file: src/GLDT.sol
  line: 173
  has: "if (ECDSA.recover(digest, signature) != $.adminSigner) revert BadSignature();"
  says: admin actions require the stored adminSigner key
  for: [what, evidence-1]
- id: setters
  source: "0x3edee9cc86d58036587fb00a8b6f68a81572b708"
  file: src/GLDT.sol
  lines: [201, 204]
  has: "function setIcpSigner(address signer) external onlySelf {"
  says: the signer keys are replaced only by the contract itself, that is, by a signed execute
  for: [justification, action, evidence-2]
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
  claims: "1ef75406bd635169da70fe054573fc261281721c0bb6c0e933503408c30734b7"
---

## What happens

This token mints ICP burn claims and runs admin actions only against two stored signer keys, replaced only by a signed execute. A signer key whose account takes real code stops verifying: claims stop, and with them every upgrade and setting.

## Evidence

- [claimFromIcp and execute](https://etherscan.io/address/0x3edee9cc86d58036587fb00a8b6f68a81572b708#code) require the stored icpSigner and adminSigner keys.
- [setIcpSigner and setAdminSigner](https://etherscan.io/address/0x3edee9cc86d58036587fb00a8b6f68a81572b708#code) run only from the contract itself.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of GLDT, a token bridged to an ICP-side burn ledger. claimFromIcp mints against the icpSigner's voucher (GLDT.sol, line 126) and execute runs arbitrary admin calls against the adminSigner's signature (line 173); both recover with ECDSA.recover and require the stored key. setIcpSigner and setAdminSigner are onlySelf (lines 201, 208), so the keys change only through a signed execute. Under EIP-8151 a signer key whose account has real code stops verifying: ICP burn claims stop, and with them every upgrade and setting that execute carries.

### Checks

- Header facts at block 26,590,000; row 206 of the post-snapshot proxy rows (#524, task #559), family `0xde7c07de`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: the admin key replaces the claim key by a signed execute, so a migrating claim key is replaced by another key, and the admin key's migration costs only its own admin powers: covered, and it returns to fixed/.
