---
id: contract-2222222233b8-signed-shortcut-lost
format: 2
title: Testy token minters lose signed bridge-in once they take real code
status: candidate
severity: INFORMATIONAL
justification: A minter that takes real code stops signing bridge-ins; it can still mint by calling mint directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2222222233b849f990780acf11b91affa5825a42'
  code: bytecode
  code_url: https://etherscan.io/address/0x2222222233b849f990780acf11b91affa5825a42#code
  proxy_of: '0xfca05061c7aac810b333ba3abe1e01c9f81c9473'
  copies: 4
  family: b93508af2115e4eb8d26cc2cc7a13e03
  upgradeable: 'yes'
  admin: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have minters send bridge-ins as direct mint calls, or replace their keys with setMinter, before their accounts
  take real code.
evidence_level: bytecode
checks:
- id: bridgein
  selector: '0xfca05061c7aac810b333ba3abe1e01c9f81c9473'
  fn: bridgeIn((uint256,uint256,address,uint8,bytes32,bytes32))
  says: the implementation has bridgeIn
  for:
  - what
- id: recover
  bytecode: '0xfca05061c7aac810b333ba3abe1e01c9f81c9473'
  has: 855afa158015611eaf573d60
  says: bridgeIn calls the recovery precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: minterlookup
  bytecode: '0xfca05061c7aac810b333ba3abe1e01c9f81c9473'
  has: 6000205460ff16611f0d5750
  says: the recovered address is looked up in the minter mapping and must be set
  for:
  - evidence-1
  - justification
  - what
- id: bridgemint
  bytecode: '0xfca05061c7aac810b333ba3abe1e01c9f81c9473'
  has: 5b8360200135611ca5565b61
  says: after the check bridgeIn mints the instruction's amount through the internal mint
  for:
  - evidence-1
  - what
- id: mintsel
  selector: '0xfca05061c7aac810b333ba3abe1e01c9f81c9473'
  fn: mint(address,uint256)
  says: the implementation has mint
  for:
  - justification
- id: mintdirect
  bytecode: '0xfca05061c7aac810b333ba3abe1e01c9f81c9473'
  has: 610b6d8282611ca5565b5050
  says: mint, gated on the caller's minter flag, calls the same internal mint
  for:
  - action
  - justification
  - what
- id: setminter
  selector: '0xfca05061c7aac810b333ba3abe1e01c9f81c9473'
  fn: setMinter(address,bool)
  says: the owner can set or remove a minter
  for:
  - action
  - what
- id: owner
  call: '0x2222222233b849f990780acf11b91affa5825a42'
  fn: owner()(address)
  is: '0x830Bfab6dDaB79F4aE6e845A2B30A28Bc5B8cda4'
  says: the owner at the block
  for:
  - action
  - what
- id: ownerlive
  nonce: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
  min: 140
  says: the owner has sent transactions
  for:
  - action
- id: name
  call: '0x2222222233b849f990780acf11b91affa5825a42'
  fn: name()(string)
  is: testy
  says: the token's name
  for:
  - what
- id: supply
  call: '0x2222222233b849f990780acf11b91affa5825a42'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-22222222-c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Test token proxy (implementation 0xfca05061, unverified; name ''testy''): a minter''s bridgeIn needs
    its ECDSA signature (no ERC-1271), but the minter can call mint directly for the same act, so only the signed
    shortcut is lost: moved from rotate-signer-before-migrating to signed-shortcut-lost, INFORMATIONAL PQ-19. Dormant
    (zero supply, holds nothing) but restartable: the owner (EOA, 140 transactions) sets minters, and 0xff73f6b0
    is one. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back the signed bridgeIn path gated on the minter flag and the direct minter-gated mint into the same internal mint, so the act stays open by a direct call: PQ-19 migration notice, INFORMATIONAL, liveness, with a live owner able to replace minters."
  claims: "3381b1b3a88ed24b59e23120a562d2cfd37721428f1ca1e3a6d9e9172c53a064"
related: []
---

## What happens

bridgeIn mints tokens on an instruction signed by a minter, an address the owner sets. A minter whose account takes real code no longer signs here; an EIP-7702 delegation keeps working, and a minter can still mint by a direct call. The token, testy, has no supply.

## Evidence

- [Bytecode](https://etherscan.io/address/0xfca05061c7aac810b333ba3abe1e01c9f81c9473#code): bridgeIn recovers the signer with all gas and looks it up in the minter list, then mints.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs 0xfca05061. bridgeIn((uint256,uint256,address,uint8,bytes32,bytes32)) (0x6c7644ec) skips fulfilled ids, recovers the signer from v,r,s through the precompile with all gas (0x1e9e), loads the minter flag at keccak(signer, 0x34) (0x1efb) and, when set, jumps to the internal mint at 0x1ca5 (0x1f63). multiBridgeIn (0x68a64006) loops over the same. mint(address,uint256) (0x40c10f19) checks the caller's minter flag in the same slot (0xb21) and calls the same internal mint (0xb69). setMinter(address,bool) (0xcf456ae7) is owner-only and writes that flag. permit (0xd505accf) compares the recovered address with the owner argument: a holder can still approve directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call passes GAS (0x1e9d).
- Ruled out: an ERC-1271 path for minters with real code: bridgeIn makes no other call before minting.
- Ruled out: a closed path: owner() is an account with no code and 140 transactions, so it can set minters.
- Ruled out: Who the minters are needs Minter event logs; not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
