---
id: classyape-9232ef15-rotate-signer-before-migrating
format: 2
title: Classy Ape claims and costume changes stop if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  name: ClassyApe
  code: verified
  code_url: https://etherscan.io/address/0x9232ef1597c02400b3efe443311f3bb55c9915b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with changeSystem before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  file: ClassyApe.sol
  line: 1703
  has: return signedHash.recover(signature) == systemAddress;
  says: the recovered ECDSA signer must equal the stored systemAddress
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  file: ClassyApe.sol
  line: 1338
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls Solidity's ecrecover with no gas amount set
  for:
  - notes
- id: signer
  storage: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  slot: 9
  is: '0x000000000000000000000000b6e3cb9a9e0aad7926e8b83b8b36da016f3e5c8a'
  says: the stored signer systemAddress is 0xb6e3cb9a9e0aad7926e8b83b8b36da016f3e5c8a
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xb6e3cb9a9e0aad7926e8b83b8b36da016f3e5c8a'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  file: ClassyApe.sol
  lines:
  - 1721
  - 1724
  has: function changeSystem(address newAddr) external onlyOwner { systemAddress=newAddr;
  says: changeSystem, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: rotate-owner
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  data: '0xb8b54f1e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: 0x
  says: changeSystem called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  fn: changeSystem(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: 'Ownable: caller is not the owner'
  says: changeSystem called by another account reverts
  for:
  - evidence-2
  - justification
  - what
- id: alpha-gate
  source: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  file: ClassyApe.sol
  lines:
  - 1535
  - 1542
  has: isValidSignature(msgHash, signature),
  says: alpha claims need phase 1, room under the cap, a first claim and the signature
  for:
  - what
- id: alpha-phase
  storage: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  slot: 10
  is: 1
  says: startClaim is 1, the alpha phase, at the block
  for:
  - evidence-3
  - what
- id: alpha-made
  storage: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  slot: 18
  is: 7
  says: 'alphaClaimed: 7 alpha claims made'
  for:
  - what
- id: alpha-cap
  storage: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  slot: 17
  is: 1200
  says: 'alphaNfts: the alpha cap is 1,200'
  for:
  - what
- id: alpha-open
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  fn: claimTokensAlpha(bytes)
  args:
  - 0x
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: 'ECDSA: invalid signature length'
  says: an alpha claim from a fresh account passes every gate and stops at the signature
  for:
  - evidence-3
  - what
- id: partner-gate
  source: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  file: ClassyApe.sol
  lines:
  - 1555
  - 1562
  has: isValidSignature(msgHash, signature),
  says: partner claims need phase 2 and the signer's signature
  for:
  - what
- id: partner-closed
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  fn: claimTokensPartner(bytes)
  args:
  - 0x
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: Partnership claim is not started yet.
  says: partner claims are closed at the block
  for:
  - what
- id: phase-set
  source: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  file: ClassyApe.sol
  lines:
  - 1485
  - 1490
  has: onlyOwner { startClaim = _startClaim;
  says: setStartClaim, owner only, sets the claim phase
  for:
  - what
- id: costume-sig
  source: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  file: ClassyApe.sol
  lines:
  - 1706
  - 1711
  has: require(isValidSignature(msgHash, signature),"Invalid signature"); uris[tokenId]=cid;
  says: changeCostume sets a token's URI only with the signer's signature
  for:
  - what
- id: costume-open
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  fn: changeCostume(string,uint256,bytes)
  args:
  - x
  - 4727
  - 0x
  from: '0xc0e8cd57e13a5213bc4fcee838a244d6d0e870ce'
  reverts_with: 'ECDSA: invalid signature length'
  says: a costume change by token 4727's holder gets to the signature check
  for:
  - what
- id: costume-owner
  source: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  file: ClassyApe.sol
  lines:
  - 1715
  - 1719
  has: function changeCostumeByOwner(string memory cid, uint tokenId) external onlyOwner {
  says: changeCostumeByOwner lets the owner set a token's URI with no signature
  for:
  - what
- id: costume-owner-call
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  data: '0x2062051a0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000127700000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: 0x
  says: changeCostumeByOwner called by the owner succeeds with no signature
  for:
  - what
- id: claim-tx
  tx: '0xe66fcc436e76742e90e7815a2aacdb174e73e4c294dad77aa47d1a3ea06a34d1'
  to: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  ok: true
  says: a successful alpha claim sent to this contract
  for:
  - evidence-3
- id: signer-alpha
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  fn: claimTokensAlpha(bytes)
  args:
  - 0x
  from: '0xb6e3cb9a9e0aad7926e8b83b8b36da016f3e5c8a'
  reverts_with: 'ECDSA: invalid signature length'
  says: an alpha claim sent by the signer itself still needs a signature
  for:
  - notes
- id: available
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  fn: getAvailableTokens()(uint256)
  is: 5933
  says: 5,933 tokens are left to claim at the block
  for:
  - what
- id: holder
  call: '0x9232ef1597c02400b3efe443311f3bb55c9915b6'
  fn: ownerOf(uint256)(address)
  args:
  - 4727
  is: '0xc0e8cd57e13a5213bc4fcee838a244d6d0e870ce'
  says: token 4727's holder at the block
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
- who: r-9232ef15, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: alpha claims live, partner claims closed until the owner opens them; the owner can
    replace the signer; PQ-17 not PQ-19 (the signer has no direct claim). INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer checked at line 1703 vs systemAddress (slot 9, no code); owner's changeSystem call succeeds, others revert; alpha phase live per startClaim=1 and a fresh-account call reaching the signature"
  claims: "b90ab4fb420de758c7d677e29e19bb4bfc382ddec909a0f607731b4202266b43"
related: []
---

## What happens

Alpha claims (open, 7 of 1,200 made), partner claims (closed until the owner opens them) and costume changes need an ECDSA signature from one stored signer. If its account takes real code they stop; an EIP-7702 delegation works. The owner can replace it via changeSystem and set costumes itself.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x9232ef1597c02400b3efe443311f3bb55c9915b6#code) recovers the signature with ECDSA and compares it with the stored signer, an account with no code.
- [changeSystem](https://etherscan.io/address/0x9232ef1597c02400b3efe443311f3bb55c9915b6#code) lets the [owner](https://etherscan.io/address/0x99834733c91aae2f5bb0725105c9e843cb297a27) replace the signer; a call from another account reverts.
- An [alpha claim](https://etherscan.io/tx/0xe66fcc436e76742e90e7815a2aacdb174e73e4c294dad77aa47d1a3ea06a34d1) used the signed path; at the block the alpha phase is still open.

## Reviewer notes

### Mechanism

isValidSignature (line 1703) hashes an Ethereum signed message, recovers it with the ECDSA library and compares the result with systemAddress (slot 9). claimTokensAlpha (lines 1530-1547) needs startClaim == 1, alphaClaimed below alphaNfts, one claim per sender and that signature over the sender's address; claimTokensPartner (lines 1550-1567) the same with startClaim == 2. changeCostume (lines 1706-1712) lets a token's holder set its URI with a signature over the URI and the holder's address. At the block startClaim is 1, alphaClaimed 7 of 1,200, 5,933 tokens are available, and a claim from a fresh account and a costume change by a holder both get as far as the signature check. The owner (an account with no code) can call setStartClaim to open or close a phase, changeSystem to replace the signer and changeCostumeByOwner to set a URI without a signature; changeSystem from another account reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares the recovered address with the stored one (line 1703).
- Ruled out: a direct call by the signer itself: an alpha claim sent from the signer's address with no signature reverts at the signature check.
- Ruled out: a gas amount fixed in the code: the recovery goes through Solidity's ecrecover with all gas (line 1338).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
