---
id: contract-80b5b2ce-signed-shortcut-lost
format: 2
title: AS token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  code: bytecode
  code_url: https://etherscan.io/address/0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2d22a47ae0a97003dd904211e2c3f0a71df1c89e'
value:
  usd: 35
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: call approve directly instead of signing a permit once your account takes real code.'
evidence_level: bytecode
checks:
- id: name
  call: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  fn: symbol()(string)
  is: AS
  says: the token's symbol is AS
  for:
  - what
- id: permit-ecdsa
  bytecode: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  has: 6001600160a01b03891615801590611865575060408051600081526020810180835283905260ff871691810191909152606081018590526080810184905260019060a0016020604051602081039080840390855afa158015611846573d6000803e3d6000fd5b505050602060405103516001600160a01b0316896001600160a01b0316145b6118a257
  says: permit requires a non-zero owner and calls the ecrecover precompile with all gas, then requires the recovered
    address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271 isValidSignature
  for:
  - justification
  - what
- id: permit-ok
  call: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  data: '0xd505accf000000000000000000000000e944c086101ccc2c468b2ade91cc4eba7e7a5af1000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf6bc7562c36921d7a45fc259f8fe3cb119dd36efefc952875b172aaed648a88e403bd8ba1e81caa1cbb90e218c097635f2b6bb7994d7ddb05a347626636e53df'
  is: 0x
  says: 'a permit signed with ECDSA by a fresh key is accepted at the block: the signed path is live'
  for:
  - evidence-2
  - justification
  - what
- id: permit-bad
  call: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  data: '0xd505accf000000000000000000000000e944c086101ccc2c468b2ade91cc4eba7e7a5af1000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bf6bc7562c36921d7a45fc259f8fe3cb119dd36efefc952875b172aaed648a88e403bd8ba1e81caa1cbb90e218c097635f2b6bb7994d7ddb05a347626636e53df'
  reverts_with: Invalid-permit
  says: 'the same signature over another value is refused: permit accepts only the owner''s own ECDSA signature'
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0xe944c086101ccc2c468b2ade91cc4eba7e7a5af1'
  is: true
  says: a holder sets the same allowance by calling approve directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  is: 19608665634157823
  says: the contract holds about 0.0196 ETH
  for:
  - whose
- id: owner
  call: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  fn: owner()(address)
  is: '0x2d22a47ae0a97003dd904211e2c3f0a71df1c89e'
  says: the owner is the deployer's account
  for:
  - whose
- id: withdraw-owner-only
  call: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  fn: withDrawLeftoverETH(address)()
  args:
  - '0xe944c086101ccc2c468b2ade91cc4eba7e7a5af1'
  from: '0xe944c086101ccc2c468b2ade91cc4eba7e7a5af1'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner is refused when withdrawing the contract's ETH
  for:
  - whose
- id: withdraw-owner-ok
  call: '0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3'
  data: '0x743942b60000000000000000000000002d22a47ae0a97003dd904211e2c3f0a71df1c89e'
  from: '0x2d22a47ae0a97003dd904211e2c3f0a71df1c89e'
  is: 0x
  says: the owner can withdraw the contract's ETH, so what it holds is the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80b5b2ce, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AS token permit: ecrecover only, approve stays open; PQ-19 INFORMATIONAL, candidate on bytecode.
    Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode permit is ecrecover-only, as simulated by permit-ok and permit-bad, and approve stays direct; operator whose is backed by owner-only withdraw. PQ-19 INFORMATIONAL, a candidate on bytecode."
  claims: "a734b18c23cfd1c979b48dc66ca4a6ac24943b0c01641455172899e09b9d9d47"
related: []
---

## What happens

The AS token lets a holder grant an allowance with an ECDSA-signed permit or by calling approve. Permit checks the signature with ecrecover only, never asking the account. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [The code](https://etherscan.io/address/0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3#code) recovers the permit signer with ecrecover and reverts with Invalid-permit unless it equals the owner.
- [The code](https://etherscan.io/address/0x80b5b2ce3629cc04f8e17b93926272ee14ac4bc3#code) accepts a signed permit at the pinned block and lets any holder call approve directly.

## Reviewer notes

### Mechanism

The code is unverified; read from its bytecode. permit (selector 0xd505accf, entry at 0x1664) reverts with Permit-expired after the deadline, builds the EIP-712 digest from the stored domain separator (recomputed if the chain id is not 1), PERMIT_TYPEHASH 0x6e71edae... and the owner's nonce (mapping at slot 0x0e, incremented), calls the ecrecover precompile with all gas (GAS STATICCALL at 0x1835), and requires owner != 0 and recovered == owner, else Invalid-permit. It then writes the allowance mapping. There is no isValidSignature call in the code. approve (0x095ea7b3) sets the caller's allowance without a signature. Permit has no pause or trading flag on its path: a fresh signature for a fresh key is accepted by eth_call at the block. The contract's ETH (tax proceeds) can be withdrawn only by the owner through withDrawLeftoverETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards GAS, so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: a signature checked later by another party: permit uses the signature in the same call, so this is not a rated issue.
- Ruled out: a closed path: permit has only a deadline guard and succeeds at the block for a newly signed permit.
- Ruled out: a proxy or copies: the dossier lists no copies or proxies for this code, and the address runs its own code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
