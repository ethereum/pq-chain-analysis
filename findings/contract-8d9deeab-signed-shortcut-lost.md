---
id: contract-8d9deeab-signed-shortcut-lost
format: 2
title: Pool token permit is lost for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit stops for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  code: bytecode
  code_url: https://etherscan.io/address/0x8d9deeab7d38cb196070ab86a80464a59e9022bd#code
  copies: 11
  family: 9f9d180fd4a5ef49107f45a6ad2dead0
  admin: '0xfb8ca793323b04a5d724a3e02815e906a2eebccd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; their permit signatures stop counting.
evidence_level: bytecode
checks:
- id: name
  call: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  fn: name()(string)
  is: Gyroscope ECLP USDC/USDT3
  says: the token names itself a Gyroscope ECLP USDC/USDT pool token
  for:
  - what
- id: permit-sel
  selector: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: ecrecover
  bytecode: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  has: '60006001828888886040'
  says: the permit path pushes address 0x01 (the ecrecover precompile) as the target of its staticcall
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  has: 821615801590611b2057508b6001600160a01b0316826001600160a01b031614
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 9999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: BAL#504
  says: a permit whose signature does not recover the owner reverts with Balancer's invalid-signature error
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: approve
  call: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can set an allowance by calling approve directly, without a signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool tokens exist at the block
  for:
  - evidence-2
  - what
- id: vault
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getPoolTokens(bytes32)(address[],uint256[],uint256)
  args:
  - '0x8d9deeab7d38cb196070ab86a80464a59e9022bd0002000000000000000007eb'
  is:
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - - 0
    - 0
  - 0
  says: the Balancer Vault holds no USDC or USDT for this pool
  for:
  - notes
- id: gas-all
  bytecode: '0x8d9deeab7d38cb196070ab86a80464a59e9022bd'
  has: 855afa15
  says: the ecrecover staticcall passes all remaining gas (GAS before STATICCALL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8d9deeab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gyroscope ECLP USDC/USDT pool token (unverified): permit ECDSA only, approve direct; pool empty
    at the block. PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit requires the recovered address to equal the owner (BAL#504), no 1271; approve direct; empty pool stated. Candidate on bytecode; PQ-19 INFORMATIONAL fits."
  claims: "49cf57384d871b255e8be440150f77403ceaec26e5bd91fb5d37bd98079e3373"
related: []
---

## What happens

This Gyroscope ECLP pool token for USDC and USDT lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block the pool is empty: no pool tokens exist.

## Evidence

- The [contract code](https://etherscan.io/address/0x8d9deeab7d38cb196070ab86a80464a59e9022bd#code) (unverified) recovers the permit signer with ecrecover and requires it to equal the owner; it has no ERC-1271 call.
- The pool's [token page](https://etherscan.io/token/0x8d9deeab7d38cb196070ab86a80464a59e9022bd) shows its total supply, which is zero at the block.

## Reviewer notes

### Mechanism

Unverified bytecode, read from its disassembly. permit (selector 0xd505accf) hashes the EIP-712 digest, pushes address 0x01 and staticcalls the ecrecover precompile with all gas (offset 0x1a8b-0x1ad5), then requires the recovered address to be non-zero and equal to the owner argument, else reverts BAL#504 (0x1af8-0x1b27); on success it increments the owner's nonce (mapping at slot 7) and sets the allowance. approve (0x095ea7b3) sets allowance[msg.sender][spender] with no signature, so the act stays open by a direct call. The code holds no ERC-1271 selector. A call to permit with a bogus signature reverts BAL#504; approve from an arbitrary caller returns true. totalSupply is 0 at the block, and the Vault's getPoolTokens for pool id 0x8d9d...07eb lists USDC and USDT with balances 0 and 0: the pool holds nothing and has no holders, so nobody uses permit today; the notice applies once it gets liquidity.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount to the precompile: the ecrecover staticcall passes GAS (all remaining gas), offset 0x1ad4.
- Ruled out: an implementation behind proxies: the address is its own Balancer pool, registered in the Vault under pool id 0x8d9deeab...0002000000000000000007eb (getPoolId).
- Ruled out: no replay or recovery in the study's data for this code family; nothing breaks under the change with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
