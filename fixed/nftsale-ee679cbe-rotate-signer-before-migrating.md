---
id: nftsale-ee679cbe-rotate-signer-before-migrating
format: 2
title: NFT sale's signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Unlocks stop once the signer's account takes real code (a 7702 delegation still works); the owner
  can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee679cbe271c0a638dd0d4800031d9750237e407'
  name: NFTSale
  code: verified
  code_url: https://etherscan.io/address/0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61#code
  proxy_of: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa7c10d2c61ed11dbf84719bf622efa24e0bf1461'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: contracts/NFTSale.sol
  line: 16
  has: contract NFTSale is
  says: the code behind the proxy is the verified contract NFTSale
  for:
  - name
- id: decouple
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: contracts/NFTSale.sol
  lines:
  - 363
  - 366
  has: ) external whenDecoupleTokenAuthorized(request_, signature_) {
  says: decoupleToken is guarded only by the signature modifier, with no pause or phase modifier
  for:
  - evidence-1
  - what
- id: setphase
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: contracts/NFTSale.sol
  lines:
  - 339
  - 342
  has: ) external whenSetTokenPhaseAuthorized(request_, signature_) {
  says: adminSetTokensPhase is guarded only by the signature modifier
  for:
  - what
- id: compare
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: contracts/NFTSale.sol
  lines:
  - 712
  - 713
  has: require(recoveredSigner == signer, "Unauthorized request");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and asks no contract
  for:
  - evidence-1
  - justification
  - what
- id: lock
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: contracts/NFTSale.sol
  lines:
  - 632
  - 637
  has: tokenPhases[tokenId_] != TokenPhase.Claimed
  says: a Claimed token cannot be transferred unless its transfer is allowed
  for:
  - what
  - whose
- id: holder
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: contracts/NFTSale.sol
  lines:
  - 367
  - 370
  has: msg.sender == ownerOf(request_.tokenId)
  says: only the token's holder can decouple it
  for:
  - whose
- id: token303
  call: '0xee679cbe271c0a638dd0d4800031d9750237e407'
  fn: tokenPhases(uint256)(uint8)
  args:
  - 303
  is: 1
  says: token 303 is in phase Claimed, locked
  for:
  - what
  - whose
- id: signer
  call: '0xee679cbe271c0a638dd0d4800031d9750237e407'
  fn: signer()(address)
  is: '0xae2d888d10d9757721b6f2052efbab070d4eedeb'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0xae2d888d10d9757721b6f2052efbab070d4eedeb'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: setter
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: contracts/NFTSale.sol
  lines:
  - 327
  - 329
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xee679cbe271c0a638dd0d4800031d9750237e407'
  fn: owner()(address)
  is: '0xf127c66383416094d5962928f30e2204b30272b9'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf127c66383416094d5962928f30e2204b30272b9'
  is: empty
  says: the owner is an account without code, able to send transactions
  for:
  - action
  - justification
- id: allow
  source: '0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61'
  file: contracts/NFTSale.sol
  lines:
  - 665
  - 670
  has: allowedTransfers[tokenId] = allow;
  says: an admin can allow a locked token to transfer
  for:
  - evidence-3
  - what
- id: admin
  call: '0xee679cbe271c0a638dd0d4800031d9750237e407'
  fn: isAdmin(address)(bool)
  args:
  - '0xf97d42302d3cc26dcdcfd3df3d0e1f2b846354e1'
  is: true
  says: 0xf97D... is an admin of the NFT contract
  for:
  - evidence-3
  - what
- id: pa-owner
  call: '0xa7c10d2c61ed11dbf84719bf622efa24e0bf1461'
  fn: owner()(address)
  is: '0xf97d42302d3cc26dcdcfd3df3d0e1f2b846354e1'
  says: the proxy's admin contract is owned by 0xf97D...
  for:
  - evidence-2
- id: pa-upgrade
  selector: '0xa7c10d2c61ed11dbf84719bf622efa24e0bf1461'
  fn: upgradeAndCall(address,address,bytes)
  says: the proxy's admin contract has upgradeAndCall, which upgrades the proxy's code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ee679cbe, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Co-Museum NFTSale proxy: unlocking and phase setting need one stored signer''s ECDSA signature;
    live; the owner can setSigner and an admin can upgrade. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFTSale proxy: decoupleToken and phase setting need one stored signer (OZ 4.9 ECDSA); live; owner can setSigner, admin can upgrade. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "c4bf0ab24a502cb30eb9459f4ab444070fc7e621055dc19fda934ec88dabaecf"
related: []
---

## What happens

Holders unlock their locked tokens, and token phases are set, by an ECDSA signature from one stored signer. This path is live: no pause guards it, and locked tokens exist. If the signer's account takes real code, unlocks stop until the owner replaces the key or an admin frees each token.

## Evidence

- [decoupleToken](https://etherscan.io/address/0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61#code) recovers the signer with ECDSA and requires it to equal the stored signer; it has no ERC-1271 path.
- [setSigner](https://etherscan.io/address/0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61#code) lets the owner replace the signer; the proxy's admin contract can also upgrade the code.
- [allowTokenTransfer](https://etherscan.io/address/0xa8b6011ddbce6201e447866ffd5e5fc006fc3f61#code) lets an admin let a locked token move without any signature.

## Reviewer notes

### Mechanism

The proxy runs NFTSale (OpenZeppelin 4.9 ECDSAUpgradeable). Three functions check an EIP-712 signature against the stored signer (0xaE2d..., no code, nonce 0): presale when the account amount is above zero (lines 672-688), adminSetTokensPhase (690-699) and decoupleToken (706-716), each by ECDSA recover and equality with signer. Tokens in phase Claimed cannot transfer unless allowedTransfers is set (626-640); token holders lock their own tokens without a signature (lockTokens, 354-361), and only a signed decoupleToken or adminSetTokensPhase unlocks them, or an admin's allowTokenTransfer per token (665-670). At the block 1,093 of 3,888 tokens are Claimed (getTokensPhase over ids 1-3888; token 303 is one). decoupleToken and adminSetTokensPhase have no pause or phase guard; presale is also open (phase 0 = Presale, paused false). setSigner (327-329) is onlyOwner; the owner 0xf127... is an account without code. The EIP-1967 admin is an OpenZeppelin 5.0.0 ProxyAdmin owned by 0xf97D..., an account without code that is also an NFT admin (isAdmin true); it can upgrade the implementation with upgradeAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the ECDSA library is OpenZeppelin 4.9 ECDSAUpgradeable (ecrecover at line 139) and the source has no isValidSignature call.
- Ruled out: a closed path: decoupleToken and adminSetTokensPhase carry no whenNotPaused or phase modifier, and 1,093 tokens are Claimed at the block.
- Ruled out: a rated issue: the contract holds no ETH and no signature already acted on by another party is rechecked later; the signer has nonce 0 and no code at the block.
- Ruled out: unused implementation: this is the proxy in use (totalSupply 3,888, name Co-Museum Artifact 001), not the implementation 0xa8b6011d alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
