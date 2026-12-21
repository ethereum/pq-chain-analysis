---
id: contract-37a11064-signed-shortcut-lost
format: 2
title: "Memecoin permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a holder's account takes real code; that holder can still approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x37a11064b83ad1511d28d3f51e60e1c91b026922"
  name: "Memecoin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9#code
  proxy_of: "0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9"
  copies: 5
  family: "0x788fe676aebe8cb7090472837e569f6350205cebbe18ba815ff1500c44dbe14d"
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
evidence_level: "source"
checks:
- id: permit-recover
  source: "0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9"
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"
  says: the permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: permit-owner
  source: "0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9"
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: "require(signer == owner, \"ERC20Permit: invalid signature\");"
  says: a signature recovering anyone but the holder is refused
  for: [what, justification]
- id: permit-foreign
  call: "0x37a11064b83ad1511d28d3f51e60e1c91b026922"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "ECDSA: invalid signature"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0x37a11064b83ad1511d28d3f51e60e1c91b026922"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: no-1271
  bytecode: "0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [what]
- id: no-upgrade
  code: "0x37a11064b83ad1511d28d3f51e60e1c91b026922"
  is: contract
  bytes: 44
  says: the account's whole code is the 44-byte fixed-target clone, with no upgrade function
  for: [upgradeable]
- id: no-impl-slot
  storage: "0x37a11064b83ad1511d28d3f51e60e1c91b026922"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0"
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: clone-target
  bytecode: "0x37a11064b83ad1511d28d3f51e60e1c91b026922"
  has: 3d3d3d3d363d3d37363d73a0a28fa1d75d8ef2b9e650f21a8f969732a374a9
  says: the account's 44-byte code fixes this implementation as its delegate target
  for: [proxy_of, what]
- id: contract-name
  source: "0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9"
  file: "src/contracts/Memecoin.sol"
  line: 29
  has: "contract Memecoin is ERC20PermitUpgradeable, ERC20VotesUpgradeable, IERC7802, IMemecoin, ISemver {"
  says: the implementation's verified source declares contract Memecoin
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
  claims: "c7347cc2eba802a74a6c9a33a55b6304f77b3a2fbddc7851d14bfcc5096e2b35"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xa0a28fa1, verified on Sourcify or Blockscout (#1114)"
  claims: "e59a1c5b19362e2a612d0e5512982756e072146ec21df43a1561c88301236393"
---

## What happens

This Memecoin token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xa0a28fa1d75d8ef2b9e650f21a8f969732a374a9#code) recovers the holder's signature with ecrecover; the code has no ERC-1271 check.
- [The proxy](https://etherscan.io/address/0x37a11064b83ad1511d28d3f51e60e1c91b026922#code) at the block: a permit with a foreign signature reverts; approve from any address returns true.

## Reviewer notes

### Mechanism

The address is a proxy of Memecoin, an ERC-20 with an EIP-2612 permit. permit builds the EIP-712 digest and recovers it with ecrecover; the recovered address must be the holder named in the call, and the code has no ERC-1271 check beside it. approve sets the caller's allowance directly. Under EIP-8151 a holder whose account takes real code is not recovered, so only its permits stop; transfers, deposits and withdrawals take no signature.

### Checks

- Header facts at block 26,590,000; row 267 of the post-snapshot proxy rows (#524, task #559), family `0x788fe676`, 5 addresses of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-09: judged from the verified source (task #559).