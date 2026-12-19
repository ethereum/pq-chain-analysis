---
id: receiptnft-883a0687-rotate-signer-before-migrating
format: 2
title: OmniCash receipt NFT mints stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can hand ownership to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  name: ReceiptNFT
  project: omnicash
  code: verified
  code_url: https://etherscan.io/address/0x883a06874f916529c410067b59f9f2aa11d2b95d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6539595fa52a70ae13822112ee447181c8309e49'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a fresh key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  file: contracts/ReceiptNFT.sol
  line: 57
  has: address signer = ECDSA.recover(digest, signature);
  says: the mint signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  file: contracts/ReceiptNFT.sol
  line: 58
  has: return signer == owner();
  says: the signature counts only if the recovered address equals the current owner
  for:
  - evidence-1
  - justification
  - what
- id: mint-sig
  source: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  file: contracts/ReceiptNFT.sol
  lines:
  - 63
  - 80
  has: require(_verifyMintSig(to, tokenId, uri, deadline, signature), "Invalid signature");
  says: mintReceiptWithSig, open to any caller, mints only with a valid owner signature
  for:
  - evidence-1
  - what
- id: batch-sig
  source: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  file: contracts/ReceiptNFT.sol
  lines:
  - 83
  - 106
  has: require(_verifyMintSig(to, tokenId, uris[i], deadlines[i], signatures[i]), "Invalid signature");
  says: mintReceiptBatchWithSig requires an owner signature for every token
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero ecrecover result is reported as an invalid signature
  for:
  - justification
  - what
- id: zero-throw
  source: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature, so the mint reverts
  for:
  - what
- id: rotate
  source: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 84
  - 90
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can set a new owner, whose signatures then count
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  fn: owner()(address)
  is: '0x6539595fa52a70ae13822112ee447181c8309e49'
  says: the owner, whose signature mints, is 0x6539...9e49
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x6539595fa52a70ae13822112ee447181c8309e49'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - action
  - justification
- id: no-1271
  selector: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 selector in its code
  for:
  - what
- id: no-mint
  selector: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  fn: mint(address,uint256)
  absent: true
  says: the contract has no unsigned mint function
  for:
  - what
- id: no-safemint
  selector: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  fn: safeMint(address,uint256)
  absent: true
  says: the contract has no unsigned safeMint function
  for:
  - what
- id: team
  source: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  file: contracts/ReceiptNFT.sol
  line: 10
  has: permissionless ERC-721 for OmniCash receipt NFTs
  says: the verified source names OmniCash as the project
  for:
  - project
- id: no-pause
  selector: '0x883a06874f916529c410067b59f9f2aa11d2b95d'
  fn: paused()
  absent: true
  says: the contract has no pause switch
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-883a0687, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ReceiptNFT (OmniCash receipt NFT) 0x883a0687. mintReceiptWithSig and mintReceiptBatchWithSig
    can be called by anyone, but each token needs an EIP-191 signature that OZ 5.1 ECDSA.recover checks against
    owner(). If ecrecover returns zero, recover reverts with ECDSAInvalidSignature, so under EIP-8151 every mint
    reverts once the owner''s account has real code. An EIP-7702 delegation keeps working. The owner is 0x6539...9e49,
    which holds no code at block 26438999. That owner can call Ownable.transferOwnership directly to hand the role
    to a new key. There is no other mint function, no pause and no ERC-1271 path, so the contract is live. It is
    a not-rated migration notice (INFORMATIONAL, PQ-17, rotate-signer-before-migrating). The contract was deployed
    at block 24624031. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned owner/code reads establish live owner-signed mints, no unsigned alternative, and transferOwnership rotation, supporting PQ-17; no duplicate is listed."
  claims: "ea4ead5bc2f275e0328cb055d03afed955cc4e245524da7cd0c59db459de30cd"
related: []
---

## What happens

OmniCash's receipt NFT contract mints a receipt to anyone who presents a signature from its owner key, checked with ECDSA. If the owner's account takes real code, every mint reverts until it hands ownership to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyMintSig](https://etherscan.io/address/0x883a06874f916529c410067b59f9f2aa11d2b95d#code) recovers the signer with ECDSA and accepts only the current owner; both mint functions require it.

## Reviewer notes

### Mechanism

ReceiptNFT (OpenZeppelin 5 ERC721URIStorage + Ownable). mintReceiptWithSig (lines 63-80) and mintReceiptBatchWithSig (lines 83-106) require _verifyMintSig for each token. _verifyMintSig (lines 38-59) hashes ("OMNICASH_RECEIPT_MINT", chainid, this, to, tokenId, keccak(uri), deadline) as an EIP-191 message, recovers it with OpenZeppelin ECDSA.recover and returns signer == owner(). ECDSA.tryRecover (OZ 5.1) maps a zero ecrecover result to InvalidSignature and recover reverts with ECDSAInvalidSignature. Under EIP-8151 a recovery of an owner whose account has real code returns zero, so both mint functions revert. owner() at the block is 0x6539...9e49, an account with no code. Ownable.transferOwnership (lines 84-90) lets the owner set a new owner by a direct call; that new key's signatures then count. The contract has no other mint function and no pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: _verifyMintSig compares the ECDSA result with owner() directly and the runtime holds no isValidSignature selector.
- Ruled out: a direct mint by the owner without a signature: the runtime has no mint(address,uint256) or safeMint(address,uint256) function.
- Ruled out: a closed path: owner() is a live account with no code at the block and no pause function exists.
- Ruled out: the owner already having real code: its account holds no code at the block.
- Ruled out: a break under EIP-8151 alone: ECDSA.recover uses the ecrecover builtin, which forwards all remaining gas.
- Ruled out: a proxy or implementation: the scaffold reads no proxy slot and no delegatecall; this address is the contract itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
