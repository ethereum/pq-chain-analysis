---
id: contract-a96c1373-signed-shortcut-lost
format: 2
title: Gyroscope USDC/USDT pool token permit stops for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  code: decompiled
  code_url: code/0xb48a8a076ef948722e6ce9f9b0942392c3cfe74ce0dc2c3cd827eaaa397fd9f1.sol
  copies: 3
  family: f0102591ebd4eca39e1d1e6084a2207b
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3301
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  fn: name()(string)
  is: Gyroscope ECLP USDC/USDT
  says: the token's on-chain name is a Gyroscope E-CLP pool for USDC and USDT
  for:
  - what
- id: vault
  call: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  fn: getVault()(address)
  is: '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  says: the pool belongs to the Balancer V2 Vault
  for:
  - what
- id: permit-sel
  selector: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  fn: approve(address,uint256)
  says: the code has approve, a direct call by the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-owner
  bytecode: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  has: 5afa1580156115a3573d6000803e3d6000fd5b5050604051601f19015191506115e590506001600160a01b038216158015906115dd57508b6001600160a01b0316826001600160a01b0316145b6101f861192a56
  says: the precompile call with all gas, then the recovered address must be nonzero and equal to the owner, else
    revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - notes
- id: supply
  call: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  fn: totalSupply()(uint256)
  is: '1000000'
  says: the total supply is 1e6 wei
  for:
  - what
- id: zero-bal
  call: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000000'
  says: the whole supply is the minimum held by the zero address
  for:
  - what
- id: paused
  call: '0xa96c13734ae2d57c30307027f17ccbca67a3eac3'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - 'false'
  - '1790020583'
  - '1790020583'
  says: the pool is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a96c1373, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xa96c1373 is a Gyroscope E-CLP USDC/USDT Balancer V2 pool token (unverified; judged from bytecode
    and eth_call): permit accepts only an ECDSA signature from the owner (BAL#504 otherwise), with no ERC-1271 path,
    so a holder whose account takes real code loses permit; approve stays open and the pool is not paused. Only
    the zero address holds its minimum supply. PQ-19, INFORMATIONAL (re-rated from LOW), candidate. Refuter agrees;
    no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers to owner with no ERC-1271 (permit-sel, ecrecover-owner, no-1271 ok) and approve is the direct call (approve-sel ok): fits PQ-19"
  claims: "cf07a57caf47be2d8cb9c41392c36e4e6eb772cc4f76aeff20aa28c06c179147"
related: []
---

## What happens

This Balancer pool token for USDC and USDT accepts a signed permit, checked with ECDSA against the holder. A holder whose account takes real code loses permit but can still call approve itself. At the block, nobody holds its tokens beyond the minimum locked at the zero address.

## Evidence

- The [contract code](https://etherscan.io/address/0xa96c13734ae2d57c30307027f17ccbca67a3eac3#code) has permit; it recovers the signer with ecrecover and requires it to equal the owner.
- The same [code](https://etherscan.io/address/0xa96c13734ae2d57c30307027f17ccbca67a3eac3#code) has approve, which a holder calls without a signature.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler's output. The dispatcher routes permit (0xd505accf). The permit path builds the EIP-712 digest, calls the ecrecover precompile with all gas (offset 0x1592), then requires the recovered address to be nonzero and equal to the owner argument (offsets 0x15b5-0x15dc), else it reverts with Balancer error code 0x1f8. There is no ERC-1271 call: selector 0x1626ba7e is absent. approve (0x095ea7b3) sets allowance[msg.sender][spender] with no signature. The pool is registered in the Balancer V2 Vault under pool id 0xa96c...07c9; its total supply is 1e6 wei, all of it held by the zero address (Balancer's minimum supply), and the Vault holds 1 base unit each of USDC and USDT for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code has no 0x1626ba7e selector.
- Ruled out: path closed for good: the pool is not paused at the block (getPausedState returns false), so new holders can still join through the Vault and use permit.
- Ruled out: a rated issue: the recovery call forwards all gas, and no other party holds a signature that the contract rechecks later; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
