---
id: contract-55555708-rotate-signer-before-migrating
format: 2
title: Store gate signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Gate signatures stop counting if the signer takes real code; the admin can swap the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x555557082ad261925643a86a8c87a1855a2f0846'
  code: bytecode
  code_url: https://etherscan.io/address/0x555557082ad261925643a86a8c87a1855a2f0846#code
  proxy_of: '0xfcd35f73ef41357cf7a89c33947b509a9f326782'
  copies: 2
  family: b602fee033d7624defd9766aebcda221
  upgradeable: 'yes'
  admin: '0x55001c4a10500c3a9c2ae1761dca144f5852092e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the admin replace the gate signer with updateGateSigner before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xfcd35f73ef41357cf7a89c33947b509a9f326782'
  has: 60015afa15
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xfcd35f73ef41357cf7a89c33947b509a9f326782'
  has: 516020612da95f395f51905f52546001600160a01b0390811691160361299a57
  says: after recovery the code loads the gate signer slot and compares it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xfcd35f73ef41357cf7a89c33947b509a9f326782'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: signer
  storage: '0x555557082ad261925643a86a8c87a1855a2f0846'
  slot: '0x223acbc0bac270d460ff9d2f4293549c339293f0ebbcd47486d748a3c605cd02'
  is: '0x55ff7c846749c7b7febd259b8c68daf10f43bc7d'
  says: the gate signer slot holds this account
  for:
  - what
- id: admin
  storage: '0x555557082ad261925643a86a8c87a1855a2f0846'
  slot: '0x223acbc0bac270d460ff9d2f4293549c339293f0ebbcd47486d748a3c605cd00'
  is: '0x55a1ca4ca0936c9ad70fdcf3be4825fb47988f3e'
  says: the admin slot holds a plain account
  for:
  - action
- id: signer-eoa
  code: '0x55ff7c846749c7b7febd259b8c68daf10f43bc7d'
  is: empty
  says: the gate signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x55ff7c846749c7b7febd259b8c68daf10f43bc7d'
  is: 0
  says: the gate signer account has sent no transaction
  for:
  - what
- id: setter
  call: '0x555557082ad261925643a86a8c87a1855a2f0846'
  fn: updateGateSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x55a1ca4ca0936c9ad70fdcf3be4825fb47988f3e'
  is: null
  says: updateGateSigner succeeds when the admin calls it (simulated)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-auth
  call: '0x555557082ad261925643a86a8c87a1855a2f0846'
  fn: updateGateSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x55001c4a10500c3a9c2ae1761dca144f5852092e'
  reverts_with: '0x82b42900'
  says: the same call from the owner reverts with Unauthorized
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-55555708, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: card never says what the gate protects (a product store, product ''Points'' set by the admin on
    2026-10-29) so whose money is at stake cannot be read from it; not a wrong fact'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Store gate signer must be replaced before its account takes real code. This contract checks gate
    signatures with ECDSA against a gate signer key in its storage. That key is a plain account that has sent no
    transaction; it stops counting if it takes real code (an EIP-7702 delegation keeps working). The admin can replace
    it with updateGateSigner; the owner is refused. Have the admin replace the gate signer with updateGateSigner
    before that signer''s account takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter
    agree.'
related: []
---

## What happens

This contract checks gate signatures with ECDSA against a gate signer key in its storage. That key is a plain account that has sent no transaction; it stops counting if it takes real code (an EIP-7702 delegation keeps working). The admin can replace it with updateGateSigner; the owner is refused.

## Evidence

- The [implementation](https://etherscan.io/address/0xfcd35f73ef41357cf7a89c33947b509a9f326782#code) recovers a signature with ECDSA and compares it with the stored gate signer.
- The [proxy](https://etherscan.io/address/0x555557082ad261925643a86a8c87a1855a2f0846#readProxyContract) accepts updateGateSigner from its admin and refuses its owner.

## Reviewer notes

### Mechanism

The code behind the proxy is unverified; this is read from its disassembly. A function that takes a buyer's signed message builds an EIP-712 digest, recovers the signer with OpenZeppelin ECDSA (a staticcall to address 1 that gets all remaining gas), loads the storage word at the namespaced slot ending cd02 and reverts unless the two addresses are equal; on a match it emits GateSignatureConsumed(buyer, nonce). The slot ending cd00 holds the admin; updateGateSigner (0x88db4bd9) is callable only by that admin and writes cd02. Nothing in the code asks the signer account itself: the 1626ba7e and 20c13b0b selectors are absent.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with real code: the 1626ba7e and 20c13b0b selectors are absent from the implementation.
- Ruled out: A signer that is unset or already a contract: slot cd02 holds a plain account with no code and nonce 0.
- Ruled out: Closed for good: the admin is a plain account with one transaction, so updateGateSigner is callable.
- Ruled out: No gas-limit fault: the recovery gets all remaining gas, not a fixed amount.
- Ruled out: Copies: one other address runs the same code (its own state is not read here).

### Questions

- The implementation is unverified. Which public functions need the gate signature, and whether any path moves tokens without it, was read from bytecode only; verified source or a replay of a purchase would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
