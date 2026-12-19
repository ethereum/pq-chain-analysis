---
id: staker-6a050d4d-signed-shortcut-lost
format: 2
title: Staker's signed factory approval is lost if a key owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner keeps the direct call; the signed path is closed today because the owner is a contract.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a050d4d492735f8cdec62fdb118fdbea59daaff'
  name: Staker
  code: verified
  code_url: https://etherscan.io/address/0x6a050d4d492735f8cdec62fdb118fdbea59daaff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x49c037287ee60231ca049651c147c9ec5baec47f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve factories with approveFactory, not by signature, once a new owner's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0x6a050d4d492735f8cdec62fdb118fdbea59daaff'
  file: src/Staker.sol
  line: 75
  has: require(_owner == ECDSA.tryRecoverCalldata(digest, signature), InvalidSignature());
  says: the signed approval needs the owner to equal the recovered signer
  for:
  - evidence-1
  - what
- id: direct
  source: '0x6a050d4d492735f8cdec62fdb118fdbea59daaff'
  file: src/Staker.sol
  line: 47
  has: function approveFactory(address _factory, bool approval) external payable onlyOwner {
  says: the owner approves or revokes a factory by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x6a050d4d492735f8cdec62fdb118fdbea59daaff'
  fn: owner()(address)
  is: '0x49c037287Ee60231Ca049651c147c9eC5BAEc47F'
  says: the owner at the block is 0x49c0...
  for:
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x49c037287ee60231ca049651c147c9ec5baec47f'
  is: contract
  says: the owner address has real contract code, not a delegation
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x6a050d4d492735f8cdec62fdb118fdbea59daaff'
  file: dependencies/solady-0.1.26/src/auth/Ownable.sol
  line: 174
  has: function transferOwnership(address newOwner) public payable virtual onlyOwner {
  says: the owner can name a new owner
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6a050d4d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Staker''s signed factory approval is lost if a key owner takes real code. Staker approves factories
    when its owner calls it, or when anyone submits the owner''s ECDSA signature. The owner is a contract account,
    so the signed path is closed today. A new key owner whose account takes real code would lose it and keep the
    direct call. Approve factories with approveFactory, not by signature, once a new owner''s account takes real
    code. INFORMATIONAL PQ-19 (confirmed), moved from the old entry. Refuter agree. Reader (overnight rule): whose
    set to null (no check shows whose money it is).'
related: []
---

## What happens

Staker approves factories when its owner calls it, or when anyone submits the owner's ECDSA signature. The owner is a contract account, so the signed path is closed today. A new key owner whose account takes real code would lose it and keep the direct call.

## Evidence

- [approveFactoryWithSignature](https://etherscan.io/address/0x6a050d4d492735f8cdec62fdb118fdbea59daaff#code) requires the owner to equal the recovered signer.
- The [owner](https://etherscan.io/address/0x49c037287ee60231ca049651c147c9ec5baec47f#code) is a contract account, not a key.
- [approveFactory](https://etherscan.io/address/0x6a050d4d492735f8cdec62fdb118fdbea59daaff#code) does the same act for the owner by a direct call.

## Reviewer notes

### Mechanism

approveFactoryWithSignature (Staker.sol, lines 61-78) hashes an EIP-712 approval and requires owner() to equal ECDSA.tryRecoverCalldata of the signature (line 75). It is not owner-only, so anyone submits the signed approval. approveFactory (lines 47-54) sets the same flag for the owner by a direct call. The owner at the block is a contract, so a recovered key address cannot equal it. transferOwnership (Solady Ownable, onlyOwner) lets that owner name a new one, which could be a key; that key would then lose the signed path if its account took real code, and keep approveFactory.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the signature function only compares the recovered address with owner() (line 75).
- Ruled out: rotate-signer-before-migrating (the old root issue): the compared value is the owner, and the owner has the same act by a direct call, so it is a shortcut notice.
- Ruled out: a recovery that matters today: the owner is a contract, so the signed path does not accept anything now; Staker holds no ETH or tokens at the block.
- Ruled out: a fixed gas amount or other breakage with nobody migrating: the only recovery is ECDSA.tryRecoverCalldata, with no constant gas in this source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
