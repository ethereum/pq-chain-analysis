---
id: contract-513631ae-signed-shortcut-lost
format: 2
title: XToken 2 holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses the signed permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  code: bytecode
  code_url: https://etherscan.io/address/0x513631ae343efcca94cfe6879f9f8d19027e423e#code
  copies: 2
  family: ea36fdf1695c4cad34ad6c9e6e73eb35
  upgradeable: 'no'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell XT-2 holders to call approve themselves instead of signing a permit once their accounts run real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  fn: name()(string)
  is: XToken 2
  says: the token's name is XToken 2
  for:
  - what
- id: symbol
  call: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  fn: symbol()(string)
  is: XT-2
  says: the token's symbol is XT-2
  for:
  - what
- id: token0
  call: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  fn: token1()(address)
  is: '0x0316eb71485b0ab14103307bf65a021042c6d380'
  says: the pool's second token is 0x0316eb71...
  for:
  - what
- id: hbtc
  call: '0x0316eb71485b0ab14103307bf65a021042c6d380'
  fn: symbol()(string)
  is: HBTC
  says: the second token's symbol is HBTC
  for:
  - what
- id: permit-sel
  selector: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
- id: permit-recover
  bytecode: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  has: 6000600182868686604051600081526020016040526040516126f79493929190613b26565b6020604051602081039080840390855afa
  says: permit (0x26d3-0x2708) calls the ecrecover precompile, address 1, with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-check
  bytecode: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  has: 73ffffffffffffffffffffffffffffffffffffffff81161580159061279457508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6127b05760405162461bcd60e51b81526004016108bd90613bc5565b6127bb898989612bf456
  says: permit requires the recovered address to be non-zero and equal to the owner argument, then calls the internal
    approve at 0x2bf4
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  has: 4345524332303a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason CERC20: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve-sel
  selector: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-2
- id: approve
  bytecode: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  has: 5b600061085a338484612bf456
  says: approve's body (0x084d) calls the internal approve at 0x2bf4 with CALLER as the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-allowance
  bytecode: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff80841660008181526002602090815260408083209487168084529490915290819020849055517f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: the internal approve (0x2bf4) writes allowance[owner][spender] in the mapping at slot 2 and emits Approval
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  has: 20c13b0b
  absent: true
  says: the code never asks the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: supply
  call: '0x513631ae343efcca94cfe6879f9f8d19027e423e'
  fn: totalSupply()(uint256)
  is: '812818821468244'
  says: XT-2 shares exist at the block, so the token has holders
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-513631ae, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoFiX pool token (XToken 2, WETH/HBTC): permit zeroes the output word and reverts on a zero or
    mismatched recovery, no ERC-1271; approve sets the same allowance directly. INFORMATIONAL PQ-19 notice; candidate
    because judged from bytecode; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover must equal the named owner (permit-check, no 1271) and approve passes CALLER to the same internal 0x2bf4 (approve), so the direct path survives: PQ-19"
  claims: "d6859a052b0b2bd0f30cc0b5b9d0625ebdb794daedb71fb58a2de575b0033a85"
related: []
---

## What happens

XToken 2 (XT-2) is the share token of a WETH/HBTC pool. A holder approves a spender by calling approve or by an ECDSA-signed permit. A holder whose account takes real code loses only the permit; an EIP-7702 delegation keeps working.

## Evidence

- permit in the [bytecode](https://etherscan.io/address/0x513631ae343efcca94cfe6879f9f8d19027e423e#code) recovers the signer with ecrecover and reverts "CERC20: INVALID_SIGNATURE" unless it is the owner named in the call.
- approve in the [bytecode](https://etherscan.io/address/0x513631ae343efcca94cfe6879f9f8d19027e423e#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly at the block. permit (selector 0xd505accf, entry 0x06bf, body 0x2605) requires deadline >= block.timestamp (reverts "CERC20: EXPIRED"), increments nonces[owner] (mapping at slot 4), hashes the permit with the EIP-2612 typehash 0x6e71edae... and the domain separator stored in slot 3 behind 0x1901, then calls the ecrecover precompile (address 1) with all remaining gas (0x26d3-0x2708). At 0x2745-0x27b0 it requires the recovered address to be non-zero and equal to the owner argument, else reverts "CERC20: INVALID_SIGNATURE"; then it jumps to the internal approve at 0x2bf4, which writes allowance[owner][spender] (mapping at slot 2) and emits Approval. approve (selector 0x095ea7b3, entry 0x0324, body 0x084d) calls the same internal approve with CALLER as owner. So the signed path and the direct path set the same allowance; a holder with real code keeps the direct one. No guard (pause, flag) sits on the permit path besides the deadline and the nonce. The pool's state at the block: token0 WETH, token1 HBTC, share supply 812,818,821,468,244 units, reserves in slot 10.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b appears anywhere in the runtime code.
- Ruled out: a second recovery: the scanner counts one call to the precompile in this code, and it is the one in permit.
- Ruled out: a fixed gas amount or a sender-gas-limit failure: the precompile call forwards all remaining gas (GAS before STATICCALL); the dossier lists no replays for this code family.
- Ruled out: a closed path: permit has no pause or flag; the share supply is non-zero at the block, so holders exist; nobody called the address in the 90 days to the block (the study's 90-day read), which the card's activity line shows.
- Ruled out: the other address running this code (0x97a016b51efae15fab099caae0a42ac18996635f, the richer copy in the dossier) is its own row and not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
