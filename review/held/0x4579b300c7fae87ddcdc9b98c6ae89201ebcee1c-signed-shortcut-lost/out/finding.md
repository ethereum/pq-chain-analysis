---
id: test-4579b300-signed-shortcut-lost
format: 2
title: TEST holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  name: Test
  code: bytecode
  code_url: https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code
  copies: 3
  family: 526ca47d2b48e412a12da6831d9cc1c2
  upgradeable: 'no'
  admin: '0x0fcceeb1eb0bfa9c078b28b976c0bc00d8d092d3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-3009
  bytecode: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  has: e3ee160e
  absent: true
  says: the code holds no transferWithAuthorization selector
  for:
  - notes
- id: no-3009-receive
  bytecode: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  has: ef55bec6
  absent: true
  says: the code holds no receiveWithAuthorization selector
  for:
  - notes
- id: gas-forward
  bytecode: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  has: 0390855afa
  says: the precompile call is made with the GAS opcode, not a fixed amount
  for:
  - notes
- id: sig-ok
  call: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  data: '0xd505accf000000000000000000000000ae66977c425716e838035e0901db5eda1dfd963a000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006cde4307000000000000000000000000000000000000000000000000000000000000001bf7636f90c4a7203c993d2a5cde3ad659313c7444632cf243cc6872fb9214e1357818ee38df3d48abc747bada91aced60a46915287bd62920848f199471c799fc'
  is: 0x
  says: permit accepts a fresh key's ECDSA signature over this token's domain, nonce 0
  for:
  - evidence-1
  - justification
  - what
- id: sig-bad
  call: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  data: '0xd505accf000000000000000000000000ae66977c425716e838035e0901db5eda1dfd963a000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006cde4307000000000000000000000000000000000000000000000000000000000000001cfce5d8314bf2a22930029e43a3ccaed3f6b550143526e87e71b66c6e7f9aa2677f07794f9d282e724f9bff93102e4d5202f4a8ca32df63536dfdf02cc9e11eca'
  reverts: true
  says: a permit whose signature recovers another address reverts
  for:
  - evidence-1
- id: direct-ok
  call: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0xae66977C425716e838035E0901DB5EDa1DFD963A'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a direct approve call from a holder's own address succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use'
  for:
  - notes
- id: symbol
  call: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - notes
- id: name-call
  call: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  fn: name()(string)
  is: Test
  says: the token's on-chain name is Test
  for:
  - name
- id: pool-balance
  call: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: 999999999999999999999996444
  says: the Uniswap v4 pool manager holds nearly all of the token's supply
  for:
  - notes
- id: code
  code: '0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c'
  is: contract
  bytes: 7807
  says: this address runs 7,807 bytes of contract code, not a delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The TEST token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The signed path is live: a permit signed by a fresh key is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code) recovers the signer with ECDSA and requires it to equal the holder; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0x4579b300c7fae87ddcdc9b98c6ae89201ebcee1c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; the runtime code and simulated calls guide the reading. permit(address,address,uint256,uint256,uint8,bytes32,bytes32) reverts on an expired deadline, increments the holder's nonce in slot 7, builds the EIP-712 digest from DOMAIN_SEPARATOR, recovers the signer with the ecrecover precompile through a STATICCALL that forwards all gas, and reverts with a two-address error unless the recovered address equals the holder; it then writes the allowance and emits Approval. A simulated call with a fresh key's signature, nonce 0, succeeds at block 26,438,999; the same digest signed by another key reverts with that error. approve(address,uint256) writes msg.sender's allowance and returns true. There is no ERC-1271 path: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permit is refused; a delegated account still recovers. Nothing is locked: the holder still approves directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or legacy isValidSignature path for holders with real code: neither selector is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the code makes its precompile call with the GAS opcode, not a fixed amount, so nothing fails with nobody migrating.
- Ruled out: another signed function left out of this card: the runtime code has no transferWithAuthorization or receiveWithAuthorization selector, and its one external call is the ecrecover STATICCALL.
- Ruled out: an unused contract: totalSupply() is 1,000,000,000 TEST at this address and the Uniswap v4 pool manager holds nearly all of it, so the token is in use.
- Ruled out: a closed or dormant signed path: a permit signed by a fresh key, nonce 0, is accepted in a simulated call at the block, so permit is open.
- Ruled out: the two other addresses the row says run this code: the dossier does not name them, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
