---
id: contract-478ae34b-signed-shortcut-lost
format: 2
title: PermitCoin holders whose accounts take real code lose gasless permit
status: candidate
severity: INFORMATIONAL
justification: Permit stops for a holder that moves to real code; approve by a direct call still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  code: bytecode
  code_url: https://etherscan.io/address/0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428#code
  copies: 10
  family: 1b1616c0f0b9501dfd9a86cd7c8b281f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: permit
  selector: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - justification
  - what
- id: approve
  selector: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: no-owner
  selector: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-upgrade
  selector: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: permit-tx
  tx: '0xb00b7ce1dac626ea242aa161213dfe598f63aa32765e153bb4e8c06b0149d121'
  to: '0x9a488cc2d96a254bfbd879dc9a56fb33f739f789'
  ok: true
  says: a router transaction that runs a holder's permit on this token succeeded
  for:
  - evidence-2
  - what
- id: allowance
  call: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: allowance(address,address)(uint256)
  args:
  - '0xabe8a173ed91b3e5cda4b55ab3fbfa96ba1f50df'
  - '0x9a488cc2d96a254bfbd879dc9a56fb33f739f789'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the holder's permit left the router an unlimited allowance
  for:
  - evidence-2
- id: holder-balance
  call: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: balanceOf(address)(uint256)
  args:
  - '0xabe8a173ed91b3e5cda4b55ab3fbfa96ba1f50df'
  is: '980016820488055368925769775'
  says: the tokens at stake sit in holders' own accounts
  for:
  - whose
- id: self-balance
  call: '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  fn: balanceOf(address)(uint256)
  args:
  - '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  is: '0'
  says: the contract holds none of its own token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-478ae34b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PermitCoin (PMC), unverified: permit''s only guards are the deadline and the holder''s nonce, and
    it accepts only an ECDSA signature equal to the owner, with no ERC-1271 path; approve still works directly.
    No owner, pause or upgrade, so the path stays live, and it is used. Candidate INFORMATIONAL PQ-19 from bytecode.
    The other 9 copies of this code are not covered here. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Live permit beside approve: bytecode has d505accf, 095ea7b3, ecrecover via GAS, no 1271/owner/pause/upgrade; tx 0xb00b7c\u2026 emits the holder's max Approval to the router"
  claims: "979cf3d9677aab6e687ebc26d94d968d3776c559b1a5ea3b1a5928e27be38b09"
related: []
---

## What happens

PermitCoin lets a holder approve a spender with an ECDSA-signed permit, or by calling approve itself. The permit path is live: the code has no owner, pause or upgrade function, and permits are used. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- The [bytecode](https://etherscan.io/address/0x478ae34bbe7932acc34a6eb9a3e6c0ad9b3d2428#code) recovers the permit signer with the ecrecover precompile and has no ERC-1271 call.
- [This transaction](https://etherscan.io/tx/0xb00b7ce1dac626ea242aa161213dfe598f63aa32765e153bb4e8c06b0149d121) used a holder's signed permit to let a router spend its tokens.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from its disassembly. permit (selector d505accf) builds the EIP-712 digest with a constant domain separator and the holder's nonce, then calls the ecrecover precompile (address 1) with all remaining gas, requires the result to be non-zero and equal to the owner argument, else reverts with 'sig', and then writes the allowance and emits Approval. approve (095ea7b3) sets the allowance of the caller directly, with no signature. The code has no owner, pause, upgrade or sweep function: its selectors are only the ERC-20 functions, permit, nonces and DOMAIN_SEPARATOR.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (PUSH1 01 GAS STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: a proxy or upgrade: no delegatecall in the code and no upgradeTo selector.
- Ruled out: funds held by the contract: its own token balance and its ETH balance are zero at the block; Etherscan's token, NFT and ERC-1155 transfer lists for the address up to the block are empty, and the code has no function that moves funds it holds.
- Ruled out: the nine other addresses with the same code are separate rows; this card speaks only of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
