---
id: marketmanager-f12c97e4-rotate-signer-before-migrating
format: 2
title: 'Origins NFT sale: set a new trusted signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  name: MarketManager
  code: verified
  code_url: https://etherscan.io/address/0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1#code
  proxy_of: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa6015fab282891cb8af5269df19bccb1670a3198'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new trusted signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: buy-sig
  source: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  file: contracts/MarketManager.sol
  line: 138
  has: revert InvalidSignature();
  says: buyNFT reverts when the signature check fails
  for:
  - evidence-1
- id: mint
  source: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  file: contracts/MarketManager.sol
  line: 135
  has: _originsNFT.mint(msg.sender, tokenId_);
  says: on a valid signature buyNFT mints the token to the buyer through the NFT contract
  for:
  - what
- id: recover
  source: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  file: contracts/MarketManager.sol
  line: 321
  has: address recoveredAddress = ecrecover(
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  file: contracts/MarketManager.sol
  line: 327
  has: return recoveredAddress == _trustedSigner;
  says: the recovered address must equal the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  file: contracts/MarketManager.sol
  line: 214
  has: function setTrustedSigner(address trustedSigner_) public onlyOwner {
  says: the owner can replace the trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  slot: '0x130'
  is: '0x0000000000000000000000005375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  says: slot 304, the trusted signer, is 0x5375…cc0f
  for:
  - evidence-2
  - justification
  - what
- id: nft
  storage: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  slot: '0x12f'
  is: '0x000000000000000000000000fb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c'
  says: slot 303, the NFT contract this sale mints on, is 0xfb6d…079c
  for:
  - what
- id: nft-name
  call: '0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c'
  fn: name()(string)
  is: 'Origins & Ancestries: Genesis'
  says: the NFT contract is named Origins & Ancestries, Genesis
  for:
  - what
- id: signer-code
  code: '0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  is: 55
  says: the signer key has sent 55 transactions
  for:
  - evidence-2
- id: owner
  call: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  fn: owner()(address)
  is: '0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  says: the owner of this sale is the same account as the signer
  for:
  - action
  - evidence-2
  - what
- id: proxyadmin-owner
  call: '0xa6015fab282891cb8af5269df19bccb1670a3198'
  fn: owner()(address)
  is: '0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  says: the same account owns the ProxyAdmin that can upgrade this proxy
  for:
  - notes
- id: paused
  call: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - what
- id: init
  storage: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy was initialized
  for:
  - notes
- id: am-unset
  storage: '0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c'
  slot: '0x160'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 352 of the NFT, its auction manager after the upgradeable gaps, is zero
  for:
  - evidence-3
  - what
- id: nft-owner
  call: '0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c'
  fn: owner()(address)
  is: '0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  says: the NFT contract's owner is the same account as the signer
  for:
  - what
- id: mint-refused
  call: '0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c'
  fn: mint(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '987654321'
  from: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  reverts_with: '0x87944c26'
  says: the NFT refuses a mint from this sale with NotAuctionManager
  for:
  - evidence-3
  - what
- id: dormant
  call: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0xb47d1447000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cd9a6e4cf79d6dd2f8179adad4dc7b44c42ad64230a8ac0716a1b8155b8e07277e0e6e523159e3735b30309bcd9569de01773c65bd8950d38f40977ba3afd2da0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000130': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x87944c26'
  says: a purchase signed by a stubbed signer passes the signature check and reverts NotAuctionManager at the mint
  for:
  - evidence-3
  - what
- id: forged
  call: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0xb47d1447000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cd9a6e4cf79d6dd2f8179adad4dc7b44c42ad64230a8ac0716a1b8155b8e07277e0e6e523159e3735b30309bcd9569de01773c65bd8950d38f40977ba3afd2da0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same purchase without the stub reverts InvalidSignature
  for:
  - what
- id: reopened
  call: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0xb47d1447000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cd9a6e4cf79d6dd2f8179adad4dc7b44c42ad64230a8ac0716a1b8155b8e07277e0e6e523159e3735b30309bcd9569de01773c65bd8950d38f40977ba3afd2da0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000130': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
    '0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000160': '0x000000000000000000000000f12c97e459497c6cc810a08ac87b0992ccd57b5a'
  is: 0x
  says: with this sale also set as the NFT's auction manager, the stubbed purchase succeeds
  for:
  - what
- id: set-am
  call: '0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c'
  from: '0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  data: '0x95e4cacb000000000000000000000000f12c97e459497c6cc810a08ac87b0992ccd57b5a'
  is: 0x
  says: setAuctionManager naming this sale, sent by the NFT owner, succeeds at the block
  for:
  - what
- id: set-am-other
  call: '0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0x95e4cacb000000000000000000000000f12c97e459497c6cc810a08ac87b0992ccd57b5a'
  reverts_with: 'Ownable: caller is not the owner'
  says: setAuctionManager from another account reverts
  for:
  - what
- id: rotate-sim
  call: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  from: '0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  data: '0x56a1c701000000000000000000000000000000000000000000000000000000000000beef'
  is: 0x
  says: setTrustedSigner sent by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-owner
  call: '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0x56a1c701000000000000000000000000000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: setTrustedSigner from another account reverts
  for:
  - action
- id: no-1271
  bytecode: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: nft-held
  call: '0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf12c97e459497c6cc810a08ac87b0992ccd57b5a'
  is: 0
  says: the proxy holds none of the NFTs it mints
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
- who: r-f12c97e4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MarketManager proxy (added from implementation 0x20f2e18b): buyNFT mints only when ecrecover returns
    the stored trusted signer 0x5375 (no code), which is also the owner and can call setTrustedSigner. Dormant:
    its NFT has no auction manager, so purchases revert NotAuctionManager until the NFT owner (the same account)
    sets one. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed; the reader removed ''Second'' from the title,
    since nothing checks which proxy came first.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyNFT ecrecover vs _trustedSigner (MarketManager.sol:321,327), owner-signer rotation simulated, dormant state shown by am-unset, mint-refused and reopened checks"
  claims: "c99a20a12b8e15517eb92fcec05e381a3d0adb8363c2925b20d946a11480668a"
related: []
---

## What happens

It mints Origins & Ancestries: Genesis NFTs to buyers with an ECDSA signature of its trusted signer. Purchases fail today: the NFT has no auction manager, which its owner can set. If the signer's account takes real code, purchases also need a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [buyNFT](https://etherscan.io/address/0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1#code) recovers the signature with ecrecover and requires it to equal the stored trusted signer.
- The trusted signer, [0x5375…cc0f](https://etherscan.io/address/0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f), has no code and is also the owner, who can call setTrustedSigner.
- The [NFT contract](https://etherscan.io/address/0xfb6db3c0e7c9cf8b2b6d7b5be40cf05c7a05079c) has no auction manager set and refuses mints from this sale.

## Reviewer notes

### Mechanism

buyNFT (lines 115-140) is payable, nonReentrant and whenNotPaused; _verifySignature (lines 297-328) builds an EIP-712 digest, recovers it with ecrecover (line 321) and compares it with _trustedSigner, slot 304 (line 327). On a match the proxy calls mint on the NFT in slot 303, 0xfb6d…079c (Origins & Ancestries: Genesis), else it reverts InvalidSignature. That NFT's mint is onlyAuctionManager, and its _auctionManager (slot 352, layout confirmed by name at 101 and owner at 201) is zero, so mint from this sale reverts NotAuctionManager. With the signer stubbed to a test key, a purchase that key signs passes the signature check and reverts at the mint; with this sale also set as auction manager it succeeds. The signer 0x5375…cc0f has no code, has sent 55 transactions, and is owner() here, owner of the NFT and owner of the ProxyAdmin 0xa601…3198. It can call setAuctionManager on the NFT and setTrustedSigner here (both simulated); other accounts revert. The owner checks are msg.sender-based, so the owner can still rotate after its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed path: the sale is dormant, not closed. The NFT owner, a live account without code, can set this sale as auction manager (simulated), and a stubbed purchase then succeeds.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: an unused implementation: this address is an initialized EIP-1967 proxy (slot 0 is 1, owner and signer set). The other proxy running the same implementation, 0x247140a6c1efdf34f44d159282db18e77ed26aa6, has its own card; it mints on another NFT, 0x067e…9613.
- Ruled out: funds locked by migration: the proxy holds no ETH and no NFT of 0xfb6d…079c; withdrawETH pays the owner with a 2,300-gas transfer, but the same owner can upgrade the proxy through the ProxyAdmin.
- Ruled out: recent use: purchase events were not read (no log scans), so the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
