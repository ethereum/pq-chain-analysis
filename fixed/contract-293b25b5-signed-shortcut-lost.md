---
id: contract-293b25b5-signed-shortcut-lost
format: 2
title: "ERC20Asset permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x293b25b53f6f28f2603e7fef7e32d6c68cdea66d"
  name: "ERC20Asset"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac#code
  proxy_of: "0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac"
  copies: 6
  family: "0x3c231301c1e3b348d417f2c2f9286877bd30c87f55db2d19761eda47a2b5629a"
  upgradeable: "no"
  admin: "0xcd69bcdc87b472dece2a67e5ae1bc869c866a0e8"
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
  source: "0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac"
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: "function permit("
  says: the permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x293b25b53f6f28f2603e7fef7e32d6c68cdea66d"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xddafbaef"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0x293b25b53f6f28f2603e7fef7e32d6c68cdea66d"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [what]
- id: no-upgrade
  code: "0x293b25b53f6f28f2603e7fef7e32d6c68cdea66d"
  is: contract
  bytes: 44
  says: the account's whole code is the 44-byte fixed-target clone, with no upgrade function
  for: [upgradeable]
- id: no-impl-slot
  storage: "0x293b25b53f6f28f2603e7fef7e32d6c68cdea66d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0"
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: clone-target
  bytecode: "0x293b25b53f6f28f2603e7fef7e32d6c68cdea66d"
  has: 3d3d3d3d363d3d37363d732bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac
  says: the account's 44-byte code fixes this implementation as its delegate target
  for: [proxy_of, what]
- id: contract-name
  source: "0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac"
  file: "src/assets/ERC20Asset.sol"
  line: 8
  has: "contract ERC20Asset is Initializable, ERC20Base {"
  says: the implementation's verified source declares contract ERC20Asset
  for: [name]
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
  claims: "a35bdc7c7e47829eb59bad67c11e15c9176899191fb1d0c526a8e4555f617b48"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x2bb625da, verified on Sourcify or Blockscout (#1114)"
  claims: "ece78c110b16aaa5b9e7ee90f265d7cd4bde8da663228ec53ed1d90652523a89"
---

## What happens

This ERC20Asset token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x2bb625daa0a9dd2c69939cbd6c2dbae2ac6667ac#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The proxy](https://etherscan.io/address/0x293b25b53f6f28f2603e7fef7e32d6c68cdea66d#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of ERC20Asset, an ERC-20 with an EIP-2612 permit. permit builds the EIP-712 digest and recovers it with ecrecover; the recovered address must be the holder named in the call, and the code has no ERC-1271 check beside it. approve sets the caller's allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers, deposits and withdrawals take no signature.

### Checks

- Header facts at block 26,590,000; row 246 of the post-snapshot proxy rows (#524, task #559), family `0x3c231301`, 6 addresses of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-09: judged from the verified source (task #559).