---
id: contract-40c8417a-signed-shortcut-lost
format: 2
title: "TestSlimes permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x40c8417a483f7fa6a3ab86565709326ada783fa2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x40c8417a483f7fa6a3ab86565709326ada783fa2#code
  proxy_of: "0x0a470fa3972b4bd989145444bb7aafcc30f9d8ec"
  copies: 7
  family: "0xba72671157698fafdc21bfa7ae1a03d9cdf8f3cbfd763201d218fac26629f534"
  upgradeable: "no"
  admin:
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
  call: "0x40c8417a483f7fa6a3ab86565709326ada783fa2"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xddafbaef"
  says: a permit with a foreign signature is refused
  for: [what, evidence-1, justification]
- id: approve
  call: "0x40c8417a483f7fa6a3ab86565709326ada783fa2"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0x0a470fa3972b4bd989145444bb7aafcc30f9d8ec"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [what, evidence-1]
- id: ecrecover-call
  bytecode: "0x0a470fa3972b4bd989145444bb7aafcc30f9d8ec"
  has: 60208060805f60015afa
  says: the runtime calls the ecrecover precompile (address 1) with all the gas it has
  for: [what, evidence-1]
- id: no-upgrade
  code: "0x40c8417a483f7fa6a3ab86565709326ada783fa2"
  is: contract
  bytes: 44
  says: the account's whole code is the 44-byte fixed-target clone, with no upgrade function
  for: [upgradeable]
- id: no-impl-slot
  storage: "0x40c8417a483f7fa6a3ab86565709326ada783fa2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0"
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable]
- id: contract-name
  call: "0x40c8417a483f7fa6a3ab86565709326ada783fa2"
  data: "0x06fdde03"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c54657374536c696d657323300000000000000000000000000000000000000000"
  says: the token reports its name as TestSlimes#0
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: clone-target
  bytecode: "0x40c8417a483f7fa6a3ab86565709326ada783fa2"
  has: 3d3d3d3d363d3d37363d730a470fa3972b4bd989145444bb7aafcc30f9d8ec
  says: the account's 44-byte code fixes this implementation as its delegate target
  for: [proxy_of, what]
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
  claims: "e5698bb68991325e87408762a99dadcb212dadc362038fd07ba11fd8e0aff5f7"
---

## What happens

TestSlimes#0's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x0a470fa3972b4bd989145444bb7aafcc30f9d8ec#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The proxy](https://etherscan.io/address/0x40c8417a483f7fa6a3ab86565709326ada783fa2#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of an unverified ERC-20 whose permit recovers the holder's signature with the ecrecover precompile and requires it to be the holder named in the call; approve sets the caller's own allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers take no signature.

### Checks

- Header facts at block 26,590,000; row 287 of the post-snapshot proxy rows (#524, task #559), family `0xba726711`, 7 addresses of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).