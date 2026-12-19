---
id: contract-caed49b7-rotate-signer-before-migrating
format: 2
title: NFT lending pool valuation signer must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Borrowing works until the valuation key's account takes real code; the pool owner can then install
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  code: bytecode
  code_url: https://etherscan.io/address/0xcaed49b77ad08345fba620a10ca4e4915a9c6f56#code
  proxy_of: '0xc07ff956c81961f6f0bfe65e27d149235a3535ac'
  copies: 11
  family: 9a77591e86ad497096b70b9ec1c01f5a
  upgradeable: 'no'
  admin: '0x73022f157779872885b378ee6f93f4af70214f1b'
value:
  usd: 937
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the valuation signer with setValuationSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: clone
  code: '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  is: contract
  bytes: 45
  says: the address is a minimal clone of the pool code
  for:
  - notes
- id: sel-borrow
  selector: '0xc07ff956c81961f6f0bfe65e27d149235a3535ac'
  fn: borrowETH(uint256,uint256,uint256,uint256,uint256,bytes)
  says: the pool code has the signed borrow function
  for:
  - what
- id: fake
  call: '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  fn: borrowETH(uint256,uint256,uint256,uint256,uint256,bytes)(bool)
  args:
  - 1
  - 1
  - 1
  - 1
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SignatureVerifier: fake valuation provided!'
  says: a borrow without the valuation signer's signature is refused
  for:
  - evidence-1
  - justification
  - what
- id: recover-bytes
  bytecode: '0xc07ff956c81961f6f0bfe65e27d149235a3535ac'
  has: 6020604051602081039080840390855afa15
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - evidence-1
- id: no1271
  bytecode: '0xc07ff956c81961f6f0bfe65e27d149235a3535ac'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer
  call: '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  fn: _valuationSigner()(address)
  is: '0x6C42f568a9D8A42f0672C6B01021c8aEC8981C5F'
  says: the stored valuation signer
  for:
  - what
  - whose
- id: signer-eoa
  code: '0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f'
  is: empty
  says: the valuation signer's account has no code
  for:
  - what
- id: owner
  call: '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  fn: owner()(address)
  is: '0x73022F157779872885B378ee6f93f4AF70214F1B'
  says: the pool's owner
  for:
  - action
  - justification
  - whose
- id: owner-eoa
  code: '0x73022f157779872885b378ee6f93f4af70214f1b'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: set-owner-only
  call: '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  fn: setValuationSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can replace the valuation signer
  for:
  - justification
  - whose
- id: set-owner-ok
  call: '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  fn: setValuationSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x73022F157779872885B378ee6f93f4AF70214F1B'
  is: 0x
  says: the owner's call to replace the signer succeeds
  for:
  - action
  - justification
  - what
- id: withdraw-ok
  call: '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  fn: withdraw(uint256)()
  args:
  - 1
  from: '0x73022F157779872885B378ee6f93f4AF70214F1B'
  is: 0x
  says: the owner withdraws ETH without a signature
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcaed49b77ad08345fba620a10ca4e4915a9c6f56'
  is: '518998305842169200'
  says: the pool holds about 0.519 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-caed49b7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified lending pool: borrowETH, the only way to borrow, lends ETH only against a valuation
    signed by one stored key (0x6c42…5c5f), with no ERC-1271 path. The owner (0x7302…1f1b) can replace that key
    and can withdraw the pool''s 0.519 ETH directly. Re-rated LOW -> INFORMATIONAL PQ-17 (migration notice). Value
    is this address''s own ETH (about $937), not the 11 copies''. No project named: ''Pine'' comes only from the
    explorer label. Candidate on bytecode evidence. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrowETH reverts 'fake valuation provided' unless stored _valuationSigner (EOA) signed, no 1271; owner-only setValuationSigner succeeds for owner: node checks all ok"
  claims: "c09758c3331264c1f3a6aef6982a62feb25030d52da1d79aca62a93cda2786c8"
related: []
---

## What happens

This NFT lending pool lends ETH only against a valuation signed with one stored ECDSA key. If that key's account takes real code, new loans stop; an EIP-7702 delegation keeps working. The owner can replace the key and withdraw the pool's ETH directly.

## Evidence

- [Pool bytecode](https://etherscan.io/address/0xc07ff956c81961f6f0bfe65e27d149235a3535ac#code): borrowETH reverts "fake valuation provided" unless the valuation signer signed.

## Reviewer notes

### Mechanism

The address is a minimal clone of unverified code at 0xc07f...35ac. borrowETH(uint256,uint256,uint256,uint256,uint256,bytes) hashes the loan terms (getMessageHash, getEthSignedMessageHash), recovers the signer through a STATICCALL with all gas and reverts with 'SignatureVerifier: fake valuation provided!' unless it is the stored _valuationSigner (0x6c42...5c5f, an account without code). setValuationSigner(address) is owner-only (a non-owner gets 'Ownable: caller is not the owner'); the owner 0x7302...1f1b is an account without code and its call succeeds. withdraw(uint256) by the owner succeeds, so the 0.519 ETH held is reachable without any signature. Repay and liquidation take no valuation signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: key unset or already code: _valuationSigner is 0x6c42...5c5f, which has no code at the block.
- Ruled out: a dead owner: owner() is an account without code that has sent 128 transactions, and setValuationSigner from it succeeds.
- Ruled out: unused implementation: this address is the clone, holds 0.519 ETH, is not paused and is initialized (slot 0 is 1); its code is shared by 10 other clones whose state was not read here.
- Ruled out: a fault without migration: the recovery call forwards all gas, so the higher price alone breaks nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
