---
id: poolv3-8ef73f03-signed-shortcut-lost
format: 2
title: dcrvUSDV3 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0x8ef73f036feec873d0b2fd20892215df5b8bdd72#code
  copies: 10
  family: f7c36a9c8160e913f0f3a0a37a635be2
  upgradeable: 'no'
value:
  usd: 34088
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 136
  has: approve
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: supply
  call: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  fn: totalSupply()(uint256)
  is: 31044350945960998285069
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x8ef73f036feec873d0b2fd20892215df5b8bdd72'
  fn: symbol()(string)
  is: dcrvUSDV3
  says: the token's symbol is dcrvUSDV3
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:64-65 recovers with ECDSA and requires signer==owner; no isValidSignature selector; ERC20.sol:136 approve still works; token in use (supply, symbol)."
  claims: "9ed03bfd55373c9c05b671a36cbf7993a14d3a7a6532f49b623b247dbfc13c36"
related: []
---

## What happens

The dcrvUSDV3 pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8ef73f036feec873d0b2fd20892215df5b8bdd72#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8ef73f036feec873d0b2fd20892215df5b8bdd72#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol line 49) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (ERC20.sol line 136) sets the caller's own allowance. Neither isValidSignature selector is in the deployed code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address: name crvUSD v3, supply read here, not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() is non-zero here at the block.
- Ruled out: other copies of this code (10 in all) are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
