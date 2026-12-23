---
id: contract-3dd57775-signed-shortcut-lost
format: 2
title: Dtest holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  code: bytecode
  code_url: https://etherscan.io/address/0x3dd57775a96d14e4f407a41f26d463da778b4088#code
  copies: 1
  upgradeable: 'no'
  admin: '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  is: contract
  bytes: 18638
  says: the address holds the 18,638-byte runtime code read here
  for:
  - notes
- id: permit-fn
  selector: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  bytecode: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  has: 60208060805f60015afa
  says: permit calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  has: 5afa93853d510361098b57
  says: right after the recovery the code compares the returned address with the owner and jumps to the InvalidPermit
    revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: invalid-permit
  bytecode: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  has: 5b63ddafbaef5f526004601cfd
  says: the jump target reverts with InvalidPermit()
  for:
  - evidence-1
  - what
- id: approve-caller
  bytecode: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  has: 637f5e9f20600c52335f52
  says: approve writes the allowance keyed by the caller's own address (CALLER), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  fn: totalSupply()(uint256)
  is: 997115
  says: the token has a supply of 997,115 units at this address
  for:
  - what
- id: dead-bal
  call: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: 1000
  says: 1,000 units of the supply are the locked minimum at the dead address
  for:
  - what
- id: symbol
  call: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  fn: symbol()(string)
  is: Dtest
  says: the token's symbol is Dtest
  for:
  - what
- id: initialized
  call: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  fn: initialized()(bool)
  is: true
  says: the contract was initialized at this address
  for:
  - notes
- id: dead-addr
  call: '0x3dd57775a96d14e4f407a41f26d463da778b4088'
  fn: DEAD_ADDRESS()(address)
  is: '0x000000000000000000000000000000000000dEaD'
  says: the contract's dead address is 0x…dEaD
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3dd57775, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified hook token read from bytecode (candidate); supply above the dead-address minimum, holders unknown.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts InvalidPermit unless ecrecover returns the owner, approve direct, no 1271 selector; supply above the dead-address minimum"
  claims: "e1a319ef28ff3fe7a2540afb8f741b2cb8bae1bcecd4012d42d6aa33b9d0fbeb"
related: []
---

## What happens

Dtest lets a holder set an allowance by permit or by approve; 996,115 of its 997,115 units are outside the 1,000-unit minimum at the dead address. Permit needs the holder's ECDSA signature, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Approve stays.

## Evidence

- [permit](https://etherscan.io/address/0x3dd57775a96d14e4f407a41f26d463da778b4088#code) recovers the signer with ecrecover and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3dd57775a96d14e4f407a41f26d463da778b4088#code) writes the caller's own allowance, with no signature.

## Reviewer notes

### Mechanism

Unverified code; read from the runtime bytecode (Solady-style ERC20 inside a Uniswap v4 hook). permit (0xd505accf, dispatched to 0x07ec) checks the deadline (reverts PermitExpired 0x1a15a3cc), reverts 0x3f68539a when the spender is Permit2 and the value is not the maximum, loads the holder's nonce, builds the EIP-712 digest (domain typehash, version hash of "1", chain id, this address; Permit typehash 0x6e71edae...), then calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x0944) and reverts InvalidPermit (0xddafbaef) unless the returned address equals the owner argument. On success it bumps the nonce, writes the allowance under seed 0x7f5e9f20 and logs Approval. approve (0x095ea7b3, dispatched to 0x1ff1) writes the same allowance slot keyed by CALLER, with the same Permit2 guard, and needs no signature. A holder whose account takes real code gets an empty recovery under EIP-8151 and loses permit only; approve stays open to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: a second recovery: the precompile call sequence (PUSH1 0x20 DUP1 PUSH1 0x80 PUSH0 PUSH1 0x01 GAS STATICCALL) occurs once; the other four STATICCALLs target addresses taken from arguments or storage (decimals() and other external reads).
- Ruled out: a fixed gas amount (PQ-14): the recovery forwards GAS, not a constant.
- Ruled out: Permit2: holders give Permit2 an unlimited allowance by default; Permit2 checks its own signatures, not this contract, so it is not part of this card.
- Ruled out: a proxy or unused deployment: the runtime code has no DELEGATECALL in its executable part, and initialized() is true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
