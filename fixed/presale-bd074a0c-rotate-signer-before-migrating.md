---
id: presale-bd074a0c-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both NFTs accept mints only from a newer presale. If repointed here, a signer with real code breaks purchases.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0xbd074a0cd91dba50e892a863842501795bc59a99#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b764564639032f61fda5360727577a4cbce75cb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  file: contracts/PreSale.sol
  line: 513
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  file: contracts/PreSale.sol
  line: 345
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  fn: signerWallet()(address)
  is: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  says: The signer it keeps in storage is 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  file: 'contracts/PreSale.sol'
  line: 262
  has: 'nodeNft.mint(msg.sender, quantity);'
  says: 'purchaseNodeNFT mints through the node NFT'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  file: 'contracts/PreSale.sol'
  line: 472
  has: 'minerNft.mint(msg.sender, i, quantity);'
  says: 'purchaseMinerNFTDiscount mints through the miner NFT'
  for: [what, justification, notes]
- id: shut-node
  call: '0x020b1594ccd0eba1a39e854af22e7f0083ae3ae6'
  fn: 'presale()(address)'
  is: '0xf3d3841b8b719031b8050659e6fb94d61c5cf111'
  says: 'the node NFT now accepts mints from another presale'
  for: [what, evidence-2, notes]
- id: shut-miner
  call: '0x825778e24b6f059549294710c67f4539d9960e54'
  fn: 'presale()(address)'
  is: '0xf3d3841b8b719031b8050659e6fb94d61c5cf111'
  says: 'so does the miner NFT'
  for: [what, evidence-2, notes]
- id: shut-node-mint
  call: '0x020b1594ccd0eba1a39e854af22e7f0083ae3ae6'
  fn: 'mint(address,uint256)'
  args: ['0x0000000000000000000000000000000000000001', 1]
  from: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  reverts: true
  says: 'a node mint from this presale reverts'
  for: [what, notes]
- id: shut-miner-mint
  call: '0x825778e24b6f059549294710c67f4539d9960e54'
  fn: 'mint(address,uint256,uint256)'
  args: ['0x0000000000000000000000000000000000000001', 0, 1]
  from: '0xbd074a0cd91dba50e892a863842501795bc59a99'
  reverts: true
  says: 'a miner mint from this presale reverts'
  for: [what, notes]
- id: shut-setter
  source: '0x020b1594ccd0eba1a39e854af22e7f0083ae3ae6'
  file: 'contracts/nfts/NodeNft.sol'
  line: 66
  has: 'function updatePresaleAddress(address newPresale) external onlyOwner {'
  says: 'the NFT owner can point it back at this presale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x020b1594ccd0eba1a39e854af22e7f0083ae3ae6'
  fn: 'owner()(address)'
  is: '0x3b764564639032f61fda5360727577a4cbce75cb'
  says: 'the owner of both NFTs'
  for: [what, evidence-2, notes]
- id: shut-owner-2
  call: '0x825778e24b6f059549294710c67f4539d9960e54'
  fn: 'owner()(address)'
  is: '0x3b764564639032f61fda5360727577a4cbce75cb'
  says: 'the same account owns the miner NFT'
  for: [notes]
- id: shut-owner-code
  code: '0x3b764564639032f61fda5360727577a4cbce75cb'
  is: empty
  says: 'the NFT owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0x3b764564639032f61fda5360727577a4cbce75cb'
  min: 1
  says: 'the NFT owner has sent transactions'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: PreSale.sol:513 checks ECDSA.recover against the stored signerWallet, the code has no 1271 selector, changeSigner (line 345) lets the owner replace it, and the signer 0x8002\u2026b9d5 has no code."
  claims: "987bc43fb781dca48c9cf210151fd0f0cd2afca566cef9aa82b79a0912975050"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: node and miner NFTs name presale 0xf3d3\u2026f111 and mints from this contract revert; updatePresaleAddress (NodeNft.sol:66) is their codeless owner's"
  claims: "82fc24d06f33851d4cd12bf5342bb8b06627cfd73f0372de5129c788541a1cfa"
related: []
---

## What happens

This PreSale's purchaseNodeNFT and purchaseMinerNFTDiscount check the stored signer's ECDSA signature and are shut at the block: both NFT contracts now accept mints only from a newer presale. If their owner points them back, a signer with real code breaks purchases; EIP-7702 delegations still work.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xbd074a0cd91dba50e892a863842501795bc59a99#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0xbd074a0cd91dba50e892a863842501795bc59a99#code) changes the signer; the node and miner NFTs name presale 0xf3d3…f111, so purchases here are shut at the block.
- The signer at the block is [0x8002…b9d5](https://etherscan.io/address/0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/PreSale.sol, line 512) recovers a signer on line 513 and tests it on line 513 against the signer it keeps in storage (signerWallet() returns 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 345) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the node NFT (line 262) and the miner NFT (line 472) revert OnlyPresale for this contract, since both name 0xf3d3…f111 as their presale. Their owner, an account without code that has sent transactions, can point them back with updatePresaleAddress (NodeNft.sol:66); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
