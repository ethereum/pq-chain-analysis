---
id: structerc721-2b14c3b0-rotate-signer-before-migrating
format: 2
title: NFT allowlist signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist minting stops once the signer's account takes real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b14c3b073d61263203a4d2666cdbf85e9e12636'
  name: StructERC721
  code: verified
  code_url: https://etherscan.io/address/0x2b14c3b073d61263203a4d2666cdbf85e9e12636#code
  copies: 10
  family: de7742dbd80d0e90b58cbe6c8533496b
  admin: '0x2fcc6ab076804a5244e013b8fe8176e989b26fd2'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setConfig before the current signer's account moves to real code.
evidence_level: source
checks:
- id: proxy
  source: '0x2b14c3b073d61263203a4d2666cdbf85e9e12636'
  file: struct/mint/proxy/StructERC721.sol
  line: 13
  has: _IMPLEMENTATION_ADDRESS = 0xe880d8577A001e1Bf3b60A709875788Fe9e60a7F
  says: the address delegates to the fixed StructERC721_V1 implementation
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xe880d8577a001e1bf3b60a709875788fe9e60a7f'
  file: contracts/mint/logic/erc721/StructERC721_V1.sol
  lines:
  - 288
  - 291
  has: if (config.signer != ECDSAUpgradeable.recover(
  says: privateMint recovers the signer with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: status
  source: '0xe880d8577a001e1bf3b60a709875788fe9e60a7f'
  file: contracts/mint/logic/erc721/StructERC721_V1.sol
  lines:
  - 286
  - 287
  has: if (config.status != MintStatus.PRIVATE && config.status != MintStatus.BOTH)
  says: privateMint runs only when the status is PRIVATE or BOTH
  for:
  - what
- id: config
  call: '0x2b14c3b073d61263203a4d2666cdbf85e9e12636'
  fn: config()(address,uint32,uint32,uint16,uint8,bool,bool,bool,uint120,uint120)
  is:
  - '0xe75717fb6dc68cca09525c357d2633ad61f400fc'
  - 100
  - 0
  - 1
  - 1
  - true
  - true
  - false
  - 1000000000000000
  - 1000000000000000
  says: 'the stored signer, and status 1 (PUBLIC): allowlist minting is off at the block'
  for:
  - what
- id: rotate
  source: '0xe880d8577a001e1bf3b60a709875788fe9e60a7f'
  file: contracts/mint/logic/erc721/StructERC721_V1.sol
  lines:
  - 231
  - 237
  has: function setConfig(Config memory _config) external payable lockable onlyOwner {
  says: the owner writes a new config, signer and status included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2b14c3b073d61263203a4d2666cdbf85e9e12636'
  fn: owner()(address)
  is: '0x2fcc6ab076804a5244e013b8fe8176e989b26fd2'
  says: the owner who can call setConfig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x2fcc6ab076804a5244e013b8fe8176e989b26fd2'
  is: 115
  says: the owner account has sent transactions
  for:
  - notes
- id: unlocked
  call: '0x2b14c3b073d61263203a4d2666cdbf85e9e12636'
  fn: functionLocked(bytes4)(bool)
  args:
  - '0x7764f3e8'
  is: false
  says: setConfig is not locked
  for:
  - action
  - evidence-2
  - justification
- id: signer-eoa
  code: '0xe75717fb6dc68cca09525c357d2633ad61f400fc'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: splitter
  source: '0xe880d8577a001e1bf3b60a709875788fe9e60a7f'
  file: contracts/mint/logic/erc721/StructERC721_V1.sol
  line: 139
  has: __PaymentSplitter_init(_payees, _shares);
  says: mint revenue is split among the payees the deployer set
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b14c3b073d61263203a4d2666cdbf85e9e12636'
  is: 1000000000000000
  says: the collection holds 0.001 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b14c3b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. StructERC721 proxy 0x2b14c3b0 (a test collection, 1 of 100 minted) runs
    a fixed implementation whose privateMint checks one stored ECDSA signer with no ERC-1271 path; the owner 0x2fcc..6fd2
    (115 transactions) can replace it with setConfig, which is not locked: PQ-17 migration notice, INFORMATIONAL.
    Allowlist minting is off (status PUBLIC) but the owner can turn it back on, so the path is dormant. The signer
    0xe757..00fc has never sent a transaction; the 0.001 ETH is the operator''s (the only payee is the owner). The
    refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint checks config.signer via ECDSA recover only (StructERC721_V1.sol:288-291); owner's unlocked setConfig (231-237) replaces the signer; node reads match."
  claims: "c8dfd128fca7892857b98374812adf215a8ed395c5f9bf36f46e774b5d235e33"
related: []
---

## What happens

This NFT collection lets allowlisted buyers mint with an ECDSA signature from one stored signer key. If that key's account takes real code, every allowlist signature fails; an EIP-7702 delegation keeps working. At this block allowlist minting is switched off; the owner can switch it on again.

## Evidence

- [privateMint](https://etherscan.io/address/0xe880d8577a001e1bf3b60a709875788fe9e60a7f#code) recovers the signer of the buyer's address with ECDSA and compares it with the stored signer.
- [setConfig](https://etherscan.io/address/0xe880d8577a001e1bf3b60a709875788fe9e60a7f#code) lets the owner replace the whole configuration, the signer included.

## Reviewer notes

### Mechanism

The address is a proxy that delegates every call to the fixed implementation 0xe880d8577a001e1bf3b60a709875788fe9e60a7f (StructERC721.sol line 13). privateMint (StructERC721_V1.sol lines 284-294) requires the mint status to be PRIVATE or BOTH, recovers the signer of the eth-signed hash of msg.sender with OpenZeppelin ECDSA, and reverts unless it equals config.signer. setConfig (lines 231-240) is onlyOwner and lockable, keeps only revealed, maxSupply, offsetEnabled and reserveAmount, and writes the rest of the new config, the signer included. At block 26,438,999 config() returns signer 0xe75717fb6dc68cca09525c357d2633ad61f400fc (no code, nonce 0), status 1 (PUBLIC), so privateMint reverts on the status check before any recovery; the owner 0x2fcc6ab076804a5244e013b8fe8176e989b26fd2 (an account without code, nonce 115) can set status back to PRIVATE or BOTH with setConfig, which is not locked. The collection holds 0.001 ETH of mint revenue, paid out to payees through the PaymentSplitter.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: privateMint calls ECDSAUpgradeable.recover only (lines 288-291).
- Ruled out: path closed for good: status PUBLIC closes allowlist minting now, but setConfig is not locked (functionLocked false) and the owner has no code and has sent 115 transactions; commitMetadata locks only setProvenanceHash and setRevealed (lines 328-329).
- Ruled out: a signature another party already acted on: the allowlist signature is checked once, at the mint the buyer pays for, so nothing paid relies on it before the check.
- Ruled out: the signer key unset or a contract: it is a nonzero account without code at the block.
- Ruled out: an effect without anyone migrating: the dossier lists no replays and the recovery does not use a fixed gas amount (OpenZeppelin ECDSA through a plain ecrecover).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
