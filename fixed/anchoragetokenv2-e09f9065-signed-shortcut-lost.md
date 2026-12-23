---
id: anchoragetokenv2-e09f9065-signed-shortcut-lost
format: 2
title: "AnchorageTokenV2 permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe09f90658889e16fc1343ff0987dbfd71fa8071f"
  name: "AnchorageTokenV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe09f90658889e16fc1343ff0987dbfd71fa8071f#code
  proxy_of: "0x936465db3c3526037ce273ff5d3f23868a5391fc"
  copies: 1
  family: "0xa50aa26ba0277b072191d73081afa3d864a61429cf972d0977102aa6de8f9f06"
  upgradeable: "yes"
  admin: "0xd93826bb299765c87d13aeba2a7e5d9b27a03956"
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
  source: "0x936465db3c3526037ce273ff5d3f23868a5391fc"
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: the permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: nuance-1271
  source: "0x936465db3c3526037ce273ff5d3f23868a5391fc"
  file: src/AnchorageTokenV2.sol
  lines: [704, 711]
  has: "if (codeLength == 0 || (codeLength == 23 && EIP7702Utils.fetchDelegate(signer) != address(0))) {"
  says: ECDSA is tried first for an account without code or with a 7702 delegation, ERC-1271 otherwise
  for: [what]
- id: permit-foreign
  call: "0xe09f90658889e16fc1343ff0987dbfd71fa8071f"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xf645eedf"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0xe09f90658889e16fc1343ff0987dbfd71fa8071f"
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only and holds no ERC-1271 branch; a foreign signature reverts while a direct approve returns true at the block, so only the signed approval is lost."
  claims: "0066e00c097c73999a6eabc4235d695f5d6b746c90b8cf9047d942d2819897e1"
---

## What happens

This AnchorageTokenV2 token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x936465db3c3526037ce273ff5d3f23868a5391fc#code) recovers the holder's signature with ecrecover; a code-bearing signer is asked by ERC-1271 where the flow supports it.
- [The proxy](https://etherscan.io/address/0xe09f90658889e16fc1343ff0987dbfd71fa8071f#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of AnchorageTokenV2, an ERC-20 with an EIP-2612 permit. permit builds the EIP-712 digest and recovers it with ecrecover; the recovered address must be the holder named in the call, and the code has no ERC-1271 check beside it. approve sets the caller's allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers, deposits and withdrawals take no signature. The eip-3009 transfer authorizations recover with ECDSA for a signer whose account has no code or carries an EIP-7702 delegation, and ask any other code-bearing account by erc-1271.

### Checks

- Header facts at block 26,590,000; row 283 of the post-snapshot proxy rows (#524, task #559), family `0xa50aa26b`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).