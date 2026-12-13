---
id: contract-ba033116-signed-shortcut-lost
format: 2
title: 'KKS token: permit and delegateBySig stop for holders with real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed paths; a holder can still call approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  code: bytecode
  code_url: https://etherscan.io/address/0xba0331168aa584b9efaeb1e65f882aea189b9e0c#code
  copies: 4
  family: b936d6e66af970e2392251497856a673
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate by direct call before their account takes real code.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  fn: symbol()(string)
  is: KKS
  says: the token's symbol is KKS
  for:
  - what
- id: supply
  call: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  fn: totalSupply()(uint256)
  is: '69000000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-ok
  call: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be4fde5de64970af84f2afbca4fa73740a082ee05d7dc027b2f2a23fb3614b98d56f68dc744791ed8fd83dcc1ef84d969c1f4c9f56c5e99b59220ffb09d8d022e'
  is: 0x
  says: a permit for holder 0x7e5f...5bdf signed with that address's ECDSA key (private key 1, a public test key)
    is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-other
  call: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be4fde5de64970af84f2afbca4fa73740a082ee05d7dc027b2f2a23fb3614b98d56f68dc744791ed8fd83dcc1ef84d969c1f4c9f56c5e99b59220ffb09d8d022e'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature offered for another holder is refused: the recovered signer must equal the holder'
  for:
  - evidence-1
  - what
- id: delegatebysig-fn
  call: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '4611686018427387904'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: delegateBySig recovers a delegator from the signature and checks that address's nonce
  for:
  - what
- id: approve-call
  call: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a holder sets its own allowance with a direct call and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-call
  call: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a holder delegates its votes with a direct call and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: ecrecover-shape
  bytecode: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to address 1 (ecrecover) that forwards all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba0331168aa584b9efaeb1e65f882aea189b9e0c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba033116, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KKS token (unverified): permit and delegateBySig rely on one all-gas ecrecover, no ERC-1271 selector;
    approve and delegate work by direct call; not paused. PQ-19, INFORMATIONAL (re-rated from LOW), candidate (bytecode).
    Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the holder's ECDSA key (permit-ok/permit-other), no 1271 selector, approve and delegate work by direct call: a PQ-19 signed shortcut lost"
  claims: "aeb4d92593b820bb90217bcca45a7324606055933b11885f3a3c528468d56acd"
related: []
---

## What happens

The KKS token lets a holder approve a spender, or delegate votes, by an ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xba0331168aa584b9efaeb1e65f882aea189b9e0c#code) accepts an ECDSA signature from the holder's key and refuses it for another holder; the holder's account is never asked.
- [approve and delegate](https://etherscan.io/address/0xba0331168aa584b9efaeb1e65f882aea189b9e0c#code) do the same acts by a direct call, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (12,925 bytes, solc 0.8.19, no proxy), read from bytecode and by calls at block 26,438,999. Its strings and selectors are those of an OpenZeppelin 4.9 ERC20 with ERC20Permit, ERC20Votes, AccessControl and Pausable, plus a transfer allow-list, a maximum transfer amount and a tax account. permit hashes the EIP-2612 Permit typehash with the EIP-712 domain, recovers the signer with ECDSA.recover and reverts with 'ERC20Permit: invalid signature' unless it equals the holder: a permit signed by a fresh key for its own address passes in a call, and the same signature offered for another holder reverts. delegateBySig recovers the delegator the same way and checks its nonce ('ERC20Votes: invalid nonce'). The code's single STATICCALL goes to the ecrecover precompile with all gas (GAS then STATICCALL). Neither isValidSignature selector is in the code, so a holder with real code is never asked. approve and delegate act on the caller without a signature. paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 is preceded by GAS, so it forwards all gas.
- Ruled out: an unused copy or implementation: the address holds the token itself (symbol KKS, supply 69,000,000,000,000 tokens) and is not a proxy; the study counts 4 addresses with this code, each its own row.
- Ruled out: a missing direct path: approve returns true and delegate succeeds in calls from an arbitrary holder with no signature.
- Ruled out: a rated issue: nothing fails with nobody migrating. paused() is false at the block; whether a pause would also stop permit or approve is not read from the bytecode, and the card does not claim it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
