---
id: automintererc721-348119a7-rotate-signer-before-migrating
format: 2
title: Signed NFT mint approvals stop if the signing keys' accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The allow-list key has no setter; approvals then need the owner's key, which ownership transfer can
  replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x348119a721bf36efd7e2f7886ed3ada120490abe'
  name: AutoMinterERC721
  code: verified
  code_url: https://etherscan.io/address/0x78c543013ffdea141f1f0f8502e23b81948a9150#code
  proxy_of: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  copies: 481
  family: 17d3e9ea136d66b5fee1460f5e47b12b
  upgradeable: 'no'
  admin: '0x3753fa57980fd180655c281158e428ca994d6dfa'
value:
  usd: 271
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sign approvals with the owner's key, or transfer ownership to a new key, before the current keys take real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  file: contracts/AutoMinterERC721.sol
  line: 122
  has: address signer = ECDSA.recover(
  says: mintWithSignature recovers the approver with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  file: contracts/AutoMinterERC721.sol
  line: 126
  has: require(signer == owner() || signer == whiteListSignerAddress
  says: the recovered address must be the owner or the stored allow-list signer
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  file: contracts/AutoMinterERC721.sol
  lines:
  - 155
  - 158
  has: function mintToAccount(address to, uint256 tokenID) onlyOwner() public
  says: the owner mints a chosen token to any account without a signature
  for:
  - evidence-2
- id: dsel
  selector: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  fn: mintToAccount(address,uint256)
  says: mintToAccount is in the code the clone runs
  for:
  - evidence-2
- id: pub
  source: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  file: contracts/AutoMinterERC721.sol
  lines:
  - 102
  - 105
  has: require(mintRandomEnabled == true
  says: mintRandom is open to anyone paying the fee when random minting is on
  for:
  - notes
- id: pubon
  call: '0x348119a721bf36efd7e2f7886ed3ada120490abe'
  fn: isPublicMintingEnabled()(bool)
  is: 'true'
  says: the public random sale is on at the block
  for:
  - notes
- id: owner
  call: '0x348119a721bf36efd7e2f7886ed3ada120490abe'
  fn: owner()(address)
  is: '0x3753FA57980fd180655c281158E428Ca994d6dfA'
  says: the owner at the block
  for:
  - whose
- id: ownercode
  code: '0x3753fa57980fd180655c281158e428ca994d6dfa'
  is: empty
  says: the owner's account has no code today
  for:
  - notes
- id: wlsigner
  storage: '0x348119a721bf36efd7e2f7886ed3ada120490abe'
  slot: 208
  is: '0x000000000000000000000000a4d348a737d4c536477710de5dbe1eac166fbb40'
  says: the stored allow-list signer
  for:
  - whose
- id: noset
  source: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  file: contracts/AutoMinterERC721.sol
  line: 76
  has: whiteListSignerAddress = whiteListSignerAddress_;
  says: the allow-list signer is written only in initialize
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x348119a721bf36efd7e2f7886ed3ada120490abe'
  is: '150000000000000000'
  says: the clone holds 0.15 ETH
  for:
  - notes
- id: free
  source: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  file: contracts/AutoMinterERC721.sol
  line: 129
  has: if(!isFree){
  says: a signed mint can skip payment
  for:
  - what
- id: pubfee
  source: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  file: contracts/AutoMinterERC721.sol
  line: 105
  has: require(msg.value == mintFee
  says: the public sale always charges mintFee
  for:
  - what
- id: n1271
  bytecode: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call
  for:
  - what
- id: xfer
  source: '0x78c543013ffdea141f1f0f8502e23b81948a9150'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 68
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership, and with it the right to sign approvals, to a new key
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-348119a7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17, not PQ-19: the stored allow-list signer (no setter, line 76) has no direct mint
    of its own; the owner''s mintToAccount is another key''s path, and the public mintRandom is not the same act
    (signed mints can be free, custom-fee, any recipient, chosen token) (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AutoMinterERC721 clone (verified; 480 other clones). mintWithSignature accepts an approval signed
    by owner() or by the allow-list signer 0xa4d3…bb40 (line 126). That signer is fixed in initialize, with no setter;
    the owner''s key can be handed on with transferOwnership. No ERC-1271 path. Re-rated LOW -> INFORMATIONAL PQ-17,
    liveness. Not PQ-19: the allow-list signer has no direct call, and the owner''s mintToAccount is another key''s
    path (#591). Not affected is ruled out too: the public mintRandom is a different act (always charges mintFee,
    a random token, to the caller); a signed mint can be free, at a custom fee, to any account, for a chosen token.
    Holds 0.15 ETH, whose operator. Reader correction from the refuter: pattern PQ-17, with the title, justification,
    what-2 and action rewritten.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature (AutoMinterERC721.sol:126) accepts only owner() or whiteListSignerAddress, set only in initialize (:76); no ERC-1271; owner and signer have no code at the block"
  claims: "2a6c4e367e92b6c75101d2b34aee2eb278251a741e2f84aaac0b346cfb2e8ceb"
related: []
---

## What happens

This NFT collection mints a token to an account the owner or a stored allow-list signer approves with an ECDSA signature. If those keys' accounts take real code, signed approvals stop; an EIP-7702 delegation keeps working. Free and custom-fee mints exist only by signature.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x78c543013ffdea141f1f0f8502e23b81948a9150#code) accepts a signature only from owner() or the stored allow-list signer.
- [mintToAccount](https://etherscan.io/address/0x78c543013ffdea141f1f0f8502e23b81948a9150#code) lets the owner mint any token to any account without a signature.

## Reviewer notes

### Mechanism

This address is a minimal clone of AutoMinterERC721. mintWithSignature (lines 117-152) recovers an ECDSA signature over (isFree, to, tokenID, isRandom, customFee) and requires the signer to be owner() or whiteListSignerAddress, then mints to `to`. The owner at the block is an account without code (slot 151); the allow-list signer (slot 208) is an account without code that has sent no transaction. mintToAccount (lines 155-159, onlyOwner) mints a chosen token to any account with no signature, so the owner keeps the same act by a direct call. mintRandom is open at the block (isPublicMintingEnabled true, fee 0.05 ETH, 97 tokens left). The owner can be replaced with transferOwnership; whiteListSignerAddress is set only in initialize and has no setter. Pattern (reader, after the refuter): PQ-17, not PQ-19: the checked signature is the owner's or the fixed allow-list signer's; the allow-list signer has no direct path and no setter, and the owner's direct mint is another party's path (#591).

### Checks

- Header facts: this address alone, at block 26,438,999; 481 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mintWithSignature has none (lines 122-126).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover calls the precompile with all gas.
- Ruled out: ETH held by this clone (0.15 ETH): the owner withdraws it with transferBalance, a direct call with no signature.
- Ruled out: PQ-19: the allow-list signer has no direct call of its own; the owner's mintToAccount is another key's path, which does not count for it (#591). Not affected: the public mintRandom is a different act (always charges mintFee, a random token, to the caller), while a signed mint can be free, at a custom fee, to any account, for a chosen token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
