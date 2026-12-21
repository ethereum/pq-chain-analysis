---
id: contract-7bd1f688-rotate-signer-before-migrating
format: 2
title: Rarityswap pool refuses rarity proofs once its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the factory owner can allow a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bd1f688142c56e331f647e2b1bc77a54325d2b4'
  project: rarityswap
  code: bytecode
  code_url: https://etherscan.io/address/0x7bd1f688142c56e331f647e2b1bc77a54325d2b4#code
  copies: 6
  family: 109283fa6c89103a9a5281e84ebbbc6a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Allow a new signer with setSignerAllowed on the factory before moving the current signer's account to real
  code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x7bd1f688142c56e331f647e2b1bc77a54325d2b4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ask
  bytecode: '0x7bd1f688142c56e331f647e2b1bc77a54325d2b4'
  has: 7f0000000000000000000000009982ba16e47ac23287195d0779cc0cce078e361e90911690635f38d2da
  says: the code calls signerAllowed(address) on the factory 0x9982ba16
  for:
  - evidence-1
  - justification
  - what
- id: err
  bytecode: '0x7bd1f688142c56e331f647e2b1bc77a54325d2b4'
  has: 5665726966696564204e465420726172697479206572726f72
  says: the code holds the revert reason Verified NFT rarity error
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x7bd1f688142c56e331f647e2b1bc77a54325d2b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0x7bd1f688142c56e331f647e2b1bc77a54325d2b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: factory
  call: '0x7bd1f688142c56e331f647e2b1bc77a54325d2b4'
  fn: factory()(address)
  is: '0x9982ba16e47ac23287195d0779cc0cce078e361e'
  says: the pool's factory is 0x9982ba16
  for:
  - evidence-1
  - what
- id: name
  call: '0x7bd1f688142c56e331f647e2b1bc77a54325d2b4'
  fn: name()(string)
  is: Rarityswap V1
  says: the pool names itself Rarityswap V1 on chain
  for:
  - project
  - what
- id: allowed
  call: '0x9982ba16e47ac23287195d0779cc0cce078e361e'
  fn: signerAllowed(address)(bool)
  args:
  - '0xce8b69548559088b7d2a43706a082a2806473b15'
  is: true
  says: the factory allows 0xce8b6954 as a signer
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x9982ba16e47ac23287195d0779cc0cce078e361e'
  fn: owner()(address)
  is: '0xce8b69548559088b7d2a43706a082a2806473b15'
  says: the factory's owner is 0xce8b6954, the allowed signer
  for:
  - action
  - evidence-2
  - what
- id: signereoa
  code: '0xce8b69548559088b7d2a43706a082a2806473b15'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: setter
  bytecode: '0x9982ba16e47ac23287195d0779cc0cce078e361e'
  has: 6001600160a01b03919091166000908152600860205260409020805460ff1916911515919091179055
  says: setSignerAllowed writes the given flag into mapping slot 8 for the given address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: getter
  bytecode: '0x9982ba16e47ac23287195d0779cc0cce078e361e'
  has: 60086020526000908152604090205460ff16
  says: signerAllowed reads the same mapping slot 8
  for:
  - action
  - evidence-2
- id: onlyowner
  call: '0x9982ba16e47ac23287195d0779cc0cce078e361e'
  fn: setSignerAllowed(address,bool)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - true
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot change the allowed signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerok
  call: '0x9982ba16e47ac23287195d0779cc0cce078e361e'
  data: '0xe62b774300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xce8b69548559088b7d2a43706a082a2806473b15'
  is: 0x
  says: the owner can call setSignerAllowed
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bd1f688, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rarityswap V1 pool (unverified): NFT liquidity and swaps need a rarity proof from a factory-allowed
    signer (signerAllowed); the factory owner (the same no-code account) allows a new one with setSignerAllowed;
    liquidity removal needs no proof. Candidate on bytecode. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pool bytecode ecrecovers and asks factory 0x9982ba16 signerAllowed, reverting otherwise, no ERC-1271; factory setSignerAllowed is onlyOwner and the owner 0xce8b6954 is the allowed signer"
  claims: "4559ea7b24d35f04ece1d26313333db6e8c7dfe70780cba051c580613d168c84"
related: []
---

## What happens

This Rarityswap pool takes NFT liquidity and swaps with a rarity proof signed by an account its factory allows. If that signer's account moves to real code, its proofs stop verifying; an EIP-7702 delegation keeps working. The factory owner, today the signer itself, can allow a new signer.

## Evidence

- [The pool's code](https://etherscan.io/address/0x7bd1f688142c56e331f647e2b1bc77a54325d2b4#code) recovers the signer with ecrecover, asks the factory's signerAllowed, and else reverts with "Verified NFT rarity error".
- [The factory](https://etherscan.io/address/0x9982ba16e47ac23287195d0779cc0cce078e361e#code) lets only its owner change the allowed signers with setSignerAllowed; the owner is the allowed signer.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Four internal call sites (after the ETH and NFT checks of the pool's liquidity and swap functions) jump to one validation routine: it checks the NFT address against the pool's immutable NFT ("NFT address error"), checks the length of the liquidity NFT list, hashes the signed rarity data, recovers the signer with OpenZeppelin ECDSA (ecrecover precompile, all gas forwarded), and calls signerAllowed(recovered) on the immutable factory 0x9982ba16e47ac23287195d0779cc0cce078e361e; false reverts with "Verified NFT rarity error". In the factory (unverified), signerAllowed reads mapping slot 8; setSignerAllowed(address,bool), behind Ownable's onlyOwner, writes the same slot 8. The factory owner at the block is 0xce8b69548559088b7d2a43706a082a2806473b15, an account without code, and it is also an allowed signer (slot 8 entry is 1). The pool is not upgradeable. The owner check is on the caller, so the owner can still allow a new signer from its own account after it moves to real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the pool's code holds neither the final nor the legacy isValidSignature selector, and the recovered address goes straight to signerAllowed.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: an unused implementation: the address is a pool with its own state (its own LP token supply, one NFT and a little ETH) and the factory reports 6 pools; the other copies of this code are those pools, each its own row.
- Ruled out: OpenZeppelin ECDSA as a not-affected reason: it recovers with ecrecover and has no contract-signer branch.

### Questions

- Which other addresses does the factory allow as signers? Only the factory's logs or a list of its setSignerAllowed calls show that.
- Unverified code: a second check (a review of the bytecode or a replay) is needed before this card is confirmed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
