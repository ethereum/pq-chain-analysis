---
id: contract-0a16127d-signed-shortcut-lost
format: 2
title: Token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0a16127d451d3762eb2280638025dbc42274c772"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0a16127d451d3762eb2280638025dbc42274c772#code
  proxy_of: "0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d"
  copies: 12
  family: "0x3cfe64ca3608066ec4778a7b7d98f3673f16c8589b6202ea07107d4de66eb682"
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: onchain
checks:
- id: permit
  selector: "0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token's code has an ERC-2612 permit
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x0a16127d451d3762eb2280638025dbc42274c772"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x4b800e4600000000000000000000000052378e913ad8382536b5c7de12514e3882b7fa73000000000000000000000000000000000000000000000000000000000000dead"
  says: a permit whose signature recovers anyone but the holder is refused, naming the recovered signer (ERC2612InvalidSigner)
  for: [what, evidence-1, justification]
- id: ecrecover
  bytecode: "0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d"
  has: 60015afa
  says: the code calls the ecrecover precompile
  for: [what]
- id: no-1271
  bytecode: "0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1]
- id: approve
  call: "0x0a16127d451d3762eb2280638025dbc42274c772"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, justification, action]
- id: supply
  call: "0x0a16127d451d3762eb2280638025dbc42274c772"
  fn: totalSupply()(uint256)
  is: "3370278493000000000000"
  says: the token has 3,370.28 units in circulation
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: a foreign permit signature reverts ERC2612InvalidSigner, approve needs no signature; no other finding for this address."
  claims: "c17e39caf79f019ec4a40c35c2fd4e9d41716952f0f897cc20fb794c3ed115ac"
related: []
---

## What happens

This token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose
account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [The token](https://etherscan.io/address/0x0a16127d451d3762eb2280638025dbc42274c772#code) refuses a permit whose signature recovers anyone but the holder,
  and has no ERC-1271 check.
- [The token](https://etherscan.io/address/0x0a16127d451d3762eb2280638025dbc42274c772#readContract) lets the holder call approve directly; 3,370.28 units are
  in circulation.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code `0x9a61f666`, an ERC-20 with roles, pause and an ERC-2612 permit
whose selectors match OpenZeppelin's. A permit with a foreign signature reverts with ERC2612InvalidSigner naming the
recovered address, so the holder check is ECDSA recovery; the code calls the ecrecover precompile and holds no ERC-1271
selector. Under EIP-8151 a holder whose account has real code is not recovered, so only its permits stop.

### Checks

- Header facts at block 26,590,000; 12 tokens created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465). This is the only one with a supply; the other 11 have none.
- Read by calls to the deployed code, since the code is not verified.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #531, family 22 of the post-snapshot rows).
