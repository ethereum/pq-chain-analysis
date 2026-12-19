---
id: contract-00000000-signed-shortcut-lost
format: 2
title: CNV token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000e8321d50e51024518b0302112056aea'
  code: bytecode
  code_url: https://etherscan.io/address/0x000000000e8321d50e51024518b0302112056aea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x099ae6c3d1a2a6d999893b80e97146dda0582ad4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any holder that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x000000000e8321d50e51024518b0302112056aea'
  fn: symbol()(string)
  is: CNV
  says: the token's symbol is CNV
  for:
  - what
- id: permit-fn
  selector: '0x000000000e8321d50e51024518b0302112056aea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x000000000e8321d50e51024518b0302112056aea'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x000000000e8321d50e51024518b0302112056aea'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the precompile at address 1 (ecrecover) with all remaining gas
  for:
  - what
- id: invalid-signer
  bytecode: '0x000000000e8321d50e51024518b0302112056aea'
  has: 24a72b20a624a22fa9a4a3a722a9
  says: the code holds the revert reason INVALID_SIGNER (stored shifted by one bit) that permit's owner check uses
  for:
  - what
- id: no-1271
  bytecode: '0x000000000e8321d50e51024518b0302112056aea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x000000000e8321d50e51024518b0302112056aea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply-now
  call: '0x000000000e8321d50e51024518b0302112056aea'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0 at the block
  for:
  - evidence-2
  - what
- id: supply-20m
  call: '0x000000000e8321d50e51024518b0302112056aea'
  fn: totalSupply()(uint256)
  is: '0'
  at: 20000000
  says: total supply is 0 at block 20,000,000
  for:
  - what
- id: supply-17m
  call: '0x000000000e8321d50e51024518b0302112056aea'
  fn: totalSupply()(uint256)
  is: '0'
  at: 17000000
  says: total supply is 0 at block 17,000,000
  for:
  - what
- id: supply-155m
  call: '0x000000000e8321d50e51024518b0302112056aea'
  fn: totalSupply()(uint256)
  is: '0'
  at: 15500000
  says: total supply is 0 at block 15,500,000
  for:
  - what
- id: supply-145m
  call: '0x000000000e8321d50e51024518b0302112056aea'
  fn: totalSupply()(uint256)
  is: '0'
  at: 14500000
  says: total supply is 0 at block 14,500,000
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Concave token (CNV, unverified): permit recovers with ecrecover (all gas) and requires the owner,
    no ERC-1271, approve open; supply 0 at five blocks between 14.5M and 26.44M, stated with checks; the owner (an
    EOA) can setMinter then mint, so it is not closed for good and the card does not claim so; whose unestablished.
    Candidate INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show permit via ecrecover with INVALID_SIGNER, no 1271 selector, direct approve; supply 0 at all blocks, card states no holder is affected yet"
  claims: "68946012e7fd70a9eee097ba6c3d1c78ecb6f5a4b962a1e729c38c5cd43072b1"
related: []
---

## What happens

Concave Token (CNV) has a permit that recovers the signer with ecrecover and rejects anyone but the owner. An owner whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. Total supply is 0 at every block read, so no holder is affected yet.

## Evidence

- [The deployed code](https://etherscan.io/address/0x000000000e8321d50e51024518b0302112056aea#code) (unverified) has permit and approve, and no ERC-1271 selector.
- [Total supply](https://etherscan.io/address/0x000000000e8321d50e51024518b0302112056aea#readContract) is 0 at block 26,438,999, and at four earlier blocks back to 14,500,000.

## Reviewer notes

### Mechanism

Unverified 4,158-byte token (Solmate-style ERC20 with owner and minters). Read from the bytecode: permit builds the EIP-712 digest with nonces[owner]++ and the typehash 0x6e71edae..., calls the precompile at address 1 with all remaining gas (GAS before STATICCALL, so no fixed-gas fault), then requires recovered != 0 and recovered == owner, else reverts INVALID_SIGNER. On a match it writes allowance[recovered][spender]. There is no EXTCODESIZE, no second STATICCALL and no isValidSignature selector, so a signer with real code is never asked. approve(address,uint256) is a direct call open to the holder. totalSupply is 0 at blocks 14.5M, 15.5M, 17M, 20M and 26.44M, so nobody holds the token at the block; whether a minter exists was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the precompile call passes GAS (all gas), so it is not PQ-14.
- Ruled out: an ERC-1271 path: the code has neither isValidSignature selector (1626ba7e, 20c13b0b) and no second STATICCALL.
- Ruled out: other copies: the family has one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
