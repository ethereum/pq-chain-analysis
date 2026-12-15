---
id: fluidnftclaimer-638bc21b-rotate-signer-before-migrating
format: 2
title: A minter key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the minter's account takes real code; updateMinter then sets a new minter's count.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x638bc21b096e1be1434172c46a1aafeb40604a68'
  name: FluidNFTClaimer
  code: verified
  code_url: https://etherscan.io/address/0x638bc21b096e1be1434172c46a1aafeb40604a68#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9800020b610194dba52cf606e8aa142f9f256166'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the minter with updateMinter before that minter's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x638bc21b096e1be1434172c46a1aafeb40604a68'
  file: contracts/periphery/nft/claimNFT.sol
  line: 12
  has: contract FluidNFTClaimer is Owned
  says: the contract is named FluidNFTClaimer
  for:
  - name
- id: recover
  source: '0x638bc21b096e1be1434172c46a1aafeb40604a68'
  file: contracts/periphery/nft/claimNFT.sol
  line: 98
  has: address minter_ = ECDSA.recover(digest_, hash_);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: decrement
  source: '0x638bc21b096e1be1434172c46a1aafeb40604a68'
  file: contracts/periphery/nft/claimNFT.sol
  line: 99
  has: minter[nft_][minter_] -= 1;
  says: the recovered address's count for the NFT drops by one
  for:
  - evidence-1
  - what
- id: setter
  source: '0x638bc21b096e1be1434172c46a1aafeb40604a68'
  file: contracts/periphery/nft/claimNFT.sol
  line: 86
  has: function updateMinter(address nft_, address minter_, uint32 count_) public onlyOwner()
  says: updateMinter sets a minter count and carries the owner-only modifier
  for:
  - action
  - justification
- id: grant
  logs: '0x638bc21b096e1be1434172c46a1aafeb40604a68'
  topic: '0xa6a94ad149ecbf8c4553b9c2dd16a165562d1d4335250dcf074a1df775c83459'
  topics:
  - '0x000000000000000000000000f76d8e5c6d94ace0321f927b83a977bef6d1a9f2'
  - '0x000000000000000000000000814659ff3c6f9fc260f5f158872c336659104af7'
  from: 20387028
  to: 20387028
  count: 1
  says: in this block the minter count of this address was set for this NFT
  for:
  - what
- id: count
  storage: '0x638bc21b096e1be1434172c46a1aafeb40604a68'
  slot: '0x9d19adf63e17fa94714ecc50b1ed67eb73aa5a9dde259579017fc2a95d154f73'
  is: '0x0000000000000000000000000000000000000000000000000000000000001ec2'
  says: the minter count for that NFT and address reads 7874 at the block
  for:
  - what
- id: minter-code
  code: '0x814659ff3c6f9fc260f5f158872c336659104af7'
  is: empty
  says: the minter address has no code
  for:
  - action
  - what
- id: minter-nonce
  nonce: '0x814659ff3c6f9fc260f5f158872c336659104af7'
  is: 0
  says: the minter address has sent no transaction
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x638bc21b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the minter''s account takes real code; updateMinter then sets
    a new minter''s count. (candidate); the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ECDSA.recover and minter[nft_][minter_] -= 1 (claimNFT.sol:98-99), onlyOwner updateMinter (:86), minter count 7874, no code, nonce 0."
  claims: "6c0a86a765b4af035e8747ef96690545a14c63a12dd0e2225e0ea76672e15946"
related: []
---

## What happens

A signature that recovers to an address with a minter count for the NFT is accepted, and the count drops by one. One minter read from the logs at the block has no code, has sent no transaction, and holds a nonzero count for one NFT.

## Evidence

- [ECDSA.recover](https://etherscan.io/address/0x638bc21b096e1be1434172c46a1aafeb40604a68#code) gives the minter address that the count is checked against.

## Reviewer notes

### Mechanism

recover: the signature is recovered with ECDSA. decrement: the recovered address's count is reduced. setter: updateMinter sets a count and has the owner-only guard line. grant, count, minter-code, minter-nonce: the minter read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 branch was claimed: only the lines in recover and decrement were read.

### Questions

- The owner at the block is 0x9800020b610194dba52cf606e8aa142f9f256166; whether it is a contract and how it reaches updateMinter is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
