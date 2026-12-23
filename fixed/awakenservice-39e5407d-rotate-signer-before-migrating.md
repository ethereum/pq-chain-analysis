---
id: awakenservice-39e5407d-rotate-signer-before-migrating
format: 2
title: VirtueSekai awakening stops if its server key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the server key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  name: AwakenService
  code: verified
  code_url: https://etherscan.io/address/0x39e5407da66cae57e44e906bcd31cea8ddaefbe7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb1faddeca6cbccd536355a4efe0e2d5517a1f04f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the server key with setSigner, from the owner account, before that key's account moves to real code.
evidence_level: source
checks:
- id: purpose
  source: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  file: awakenService.sol
  line: 11
  has: Stores character awakening data (stats + abilities) for VirtueSekai NFTs.
  says: the source describes the contract as storing awakening data for VirtueSekai NFTs
  for:
  - what
- id: nft
  call: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  fn: virtueNFT()(address)
  is: '0xbb8728dd981f8c508ac8f298e6d84639bdb9d966'
  says: the NFT contract this service checks ownership against
  for:
  - what
- id: nft-name
  call: '0xbb8728dd981f8c508ac8f298e6d84639bdb9d966'
  fn: name()(string)
  is: VirtueSekai
  says: the NFT contract is named VirtueSekai
  for:
  - what
- id: recover
  source: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  file: awakenService.sol
  line: 123
  has: if (ethSignedHash.recover(signature) != signer) revert InvalidSignature();
  says: awaken reverts unless the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover and treats an empty result as an invalid signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  file: awakenService.sol
  lines:
  - 196
  - 201
  has: function setSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: admin-awaken
  source: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  file: awakenService.sol
  lines:
  - 154
  - 158
  has: ) external onlyOwner {
  says: adminAwaken lets the owner write awakening data with no signature
  for:
  - evidence-2
- id: owner
  call: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  fn: owner()(address)
  is: '0xb1faddeca6cbccd536355a4efe0e2d5517a1f04f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xb1faddeca6cbccd536355a4efe0e2d5517a1f04f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, not a dead address
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xb1faddeca6cbccd536355a4efe0e2d5517a1f04f'
  min: 1142
  says: the owner has sent over a thousand transactions, so it is live
  for:
  - action
  - justification
- id: server-key
  source: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  file: awakenService.sol
  line: 52
  has: address public signer; // authorized server key for stat signatures
  says: the signer is the team's server key
  for:
  - action
- id: signer
  call: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  fn: signer()(address)
  is: '0xa6102095a55fc7004759d7d2281b30887623d96d'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xa6102095a55fc7004759d7d2281b30887623d96d'
  is: empty
  says: the signer has no code at the block, so its signatures recover today
  for:
  - what
- id: total
  call: '0x39e5407da66cae57e44e906bcd31cea8ddaefbe7'
  fn: totalAwakened()(uint256)
  is: 0
  says: no character has been awakened at the block
  for:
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
- who: r-39e5407d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: AwakenService awakening needs one stored server key''s signature; owner can setSigner.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "bf571b0f8791c9289506ce057003fbaedd95bac8a6c567be694f29de0d72ac84"
related: []
---

## What happens

This contract stores one-time awakening stats for VirtueSekai NFTs; a holder awakens a character only with stats signed by one stored server key, checked with ECDSA. If that key's account moves to real code, awakening stops; an EIP-7702 delegation keeps working. No character has been awakened yet.

## Evidence

- [awaken](https://etherscan.io/address/0x39e5407da66cae57e44e906bcd31cea8ddaefbe7#code) reverts unless the address recovered from the server's signature equals the stored signer.
- [setSigner](https://etherscan.io/address/0x39e5407da66cae57e44e906bcd31cea8ddaefbe7#code) lets the owner replace the signer; the owner can also set stats without a signature through adminAwaken.

## Reviewer notes

### Mechanism

awaken (awakenService.sol lines 99-148) requires the token not yet awakened (line 105) and the caller to be its owner on the VirtueSekai NFT (line 106), checks the stats ranges (lines 108-110), hashes tokenId, stats, abilities, caller and chain id (lines 113-122) and reverts with InvalidSignature unless ECDSA.recover of that hash equals the stored signer (line 123). OpenZeppelin 5.6 ECDSA calls the ecrecover builtin (ECDSA.sol line 190) with all gas, and recover reverts when it returns address(0) (lines 191-192, 276-277), so under EIP-8151 a signer with real code makes every awaken revert. setSigner (lines 196-201) is onlyOwner and stores any non-zero address. At the block the signer 0xa6102095a55fc7004759d7d2281b30887623d96d has no code (nonce 7); the owner 0xb1faddeca6cbccd536355a4efe0e2d5517a1f04f is an account with an EIP-7702 delegation and nonce 1142, so it is live. totalAwakened is 0. adminAwaken (lines 154-190) lets the owner write stats with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: awaken has none (line 123 compares the recovered address only).
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin (ECDSA.sol line 190), which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: path closed: the signer is set and non-zero, and the owner is a live account that can call setSigner; the contract has no pause flag.
- Ruled out: a rated signature-rechecked issue: the server signs stats for one caller who submits them at once; no other party holds the signature and acts on it before the contract checks it.
- Ruled out: funds at stake: the contract has no payable function and no transfer of ETH or tokens in its source; it records game data only, so impact is liveness and whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
