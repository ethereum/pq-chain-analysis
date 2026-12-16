---
id: marketmanager-247140a6-rotate-signer-before-migrating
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
  address: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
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
  - what
- id: mint
  source: '0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1'
  file: contracts/MarketManager.sol
  line: 135
  has: _originsNFT.mint(msg.sender, tokenId_);
  says: on a valid signature buyNFT mints the token to the buyer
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
  storage: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  slot: '0x130'
  is: '0x0000000000000000000000005375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  says: slot 304, the trusted signer after the upgradeable gaps, is 0x5375…cc0f
  for:
  - evidence-2
  - justification
  - what
- id: nft
  storage: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  slot: '0x12f'
  is: '0x000000000000000000000000067e890843915e255f69309a77d8e9349e0a9613'
  says: slot 303, the NFT contract it mints on, is 0x067e…9613
  for:
  - what
- id: nft-name
  call: '0x067e890843915e255f69309a77d8e9349e0a9613'
  fn: name()(string)
  is: 'Origins & Ancestries: Genesis'
  says: 'the NFT contract is named Origins & Ancestries: Genesis'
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
  call: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  fn: owner()(address)
  is: '0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f'
  says: the owner is the same account as the signer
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
  call: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: init
  storage: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy was initialized
  for:
  - notes
- id: live
  call: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0xb47d1447000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416181ddff2ecedff9585d51df768abbf45eb846d0603068bfca47c426543b8d473bcd33cce1921bf8eeebfe23565d6015ed8562472272d1ebf4e2ad59b076dfc70000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x247140a6c1efdf34f44d159282db18e77ed26aa6':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000130': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with the signer stubbed to a test key, a purchase that key signs succeeds at the block
  for:
  - what
- id: forged
  call: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  from: '0x000000000000000000000000000000000000cafe'
  data: '0xb47d1447000000000000000000000000000000000000000000000000000000003ade68b1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416181ddff2ecedff9585d51df768abbf45eb846d0603068bfca47c426543b8d473bcd33cce1921bf8eeebfe23565d6015ed8562472272d1ebf4e2ad59b076dfc70000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same purchase without the stub reverts InvalidSignature
  for:
  - what
- id: mint-ok
  call: '0x067e890843915e255f69309a77d8e9349e0a9613'
  fn: mint(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '987654321'
  from: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  is: 0x
  says: the NFT contract accepts a mint sent by this proxy at the block
  for:
  - what
- id: rotate-sim
  call: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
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
  call: '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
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
  - '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: nft-held
  call: '0x067e890843915e255f69309a77d8e9349e0a9613'
  fn: balanceOf(address)(uint256)
  args:
  - '0x247140a6c1efdf34f44d159282db18e77ed26aa6'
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
- who: r-247140a6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MarketManager proxy (added from implementation 0x20f2e18b): buyNFT mints Origins & Ancestries Genesis
    NFTs only when the signature recovers to the stored trusted signer (no code), no ERC-1271; that signer is also
    the owner and ProxyAdmin owner and can call setTrustedSigner (simulated call succeeds). Not paused. Migration
    notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyNFT compares ecrecover to stored _trustedSigner (MarketManager.sol:321,327); not paused, stubbed-signer buy succeeds, owner setTrustedSigner sim succeeds"
  claims: "51dca8a58d75a5f38acde8764da809b9472eef69412d8f0f6c4115126de240a5"
related: []
---

## What happens

It mints Origins & Ancestries: Genesis NFTs to buyers only with an ECDSA signature of its trusted signer, and it is not paused. If that signer's account takes real code, purchases fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [buyNFT](https://etherscan.io/address/0x20f2e18bb1e5d86e7455189ea8bed53b6afebaa1#code) recovers the signature with ecrecover and requires it to equal the stored trusted signer.
- The trusted signer, [0x5375…cc0f](https://etherscan.io/address/0x5375cf2497fdc167d2a59cdd5351e6bda767cc0f), has no code and is also the owner, who can call setTrustedSigner.

## Reviewer notes

### Mechanism

buyNFT (lines 115-140) is payable, nonReentrant and whenNotPaused; _verifySignature (lines 297-328) builds an EIP-712 digest over the token id, release date and the revenue and royalty arrays, recovers it with ecrecover (line 321) and returns whether it equals _trustedSigner (line 327); on a match the proxy calls mint on the NFT 0x067e…9613 for msg.sender, otherwise it reverts InvalidSignature. _trustedSigner is storage slot 304 after the OpenZeppelin upgradeable gaps (slot 101 holds the owner, 306 the DOMAIN_SEPARATOR, which match owner() and DOMAIN_SEPARATOR()). At the block it is 0x5375…cc0f, an account without code that has sent 55 transactions and is also owner() here and owner of the ProxyAdmin 0xa601…3198. With slot 304 stubbed to a test key, a buyNFT that key signs succeeds at the block, and the NFT accepts mint from this proxy; without the stub it reverts InvalidSignature. setTrustedSigner (line 214, onlyOwner) sent by the owner succeeds; from another account it reverts. The owner check is msg.sender-based, so the owner can still rotate after its account takes real code. Neither isValidSignature selector is in the implementation's code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the final nor the legacy isValidSignature selector is in the implementation's code.
- Ruled out: a closed path: the contract is not paused, a buyNFT signed by a stubbed signer succeeds, and the NFT accepts mint from this proxy at the block.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: an unused implementation: this address is an initialized EIP-1967 proxy (slot 0 is 1, owner and signer set); the implementation 0x20f2…aa1 is its code. The other proxy running it, 0xf12c97e459497c6cc810a08ac87b0992ccd57b5a, has the same signer in slot 304 and is its own row.
- Ruled out: funds locked by migration: the proxy holds no ETH and no NFT of 0x067e…9613; withdrawETH pays the owner with a 2,300-gas transfer, but the same owner can upgrade the proxy through the ProxyAdmin.
- Ruled out: recent use: purchase events could not be read (the node limits log reads to 2,000 blocks), so the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
