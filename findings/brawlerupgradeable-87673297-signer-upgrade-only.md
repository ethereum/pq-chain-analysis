---
id: brawlerupgradeable-87673297-signer-upgrade-only
format: 2
title: Brawler minting stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the signed mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  name: BrawlerUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8#code
  proxy_of: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  copies: 2
  family: e76f4e4f3bacb1e26372e50f7e7563b3
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Use the admin role to upgrade the implementation and replace the stored signer key before the signer's account
  takes real code.
evidence_level: source
checks:
- id: impl-proxy
  storage: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  says: the proxy delegates to BrawlerUpgradeable 0xd0a6…16c8
  for:
  - evidence-1
- id: signer-decl
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  line: 3831
  has: address internal _signer ;
  says: the signer is an internal address variable in storage
  for:
  - what
- id: signer-slot
  storage: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  slot: '0x196'
  is: '0x395f467a7feca8d5cc96d6af098cadbd5642ba3d'
  says: storage slot 406, the signer variable, holds 0x395f…ba3d
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0x395f467a7feca8d5cc96d6af098cadbd5642ba3d'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x395f467a7feca8d5cc96d6af098cadbd5642ba3d'
  is: 0
  says: the stored signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: recover
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  line: 3613
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: create-nft
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  lines:
  - 3976
  - 3978
  has: require(msgHash.recover(signature_) == _signer , "SIGNER_INVALID");
  says: createNft requires the recovered signer to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: create-nfts
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  lines:
  - 4009
  - 4011
  has: require(msgHash.recover(signature_) == _signer , "SIGNER_INVALID");
  says: createNfts requires the recovered signer to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: init-write
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  line: 3851
  has: _signer = signer_;
  says: __NFTUpgradeable_init writes the stored signer
  for:
  - evidence-2
- id: init-once
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  line: 3952
  has: initializer public {
  says: initialize is protected by the initializer modifier
  for:
  - evidence-2
- id: init-call
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  lines:
  - 3951
  - 3953
  has: __NFTUpgradeable_init(name_,symbol_,minPrice_,tokenAddress_,signer_);
  says: initialize passes its signer argument to the initializer helper
  for:
  - notes
- id: init-locked
  call: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  fn: initialize(string,string,string,uint256,address,address,address)
  args:
  - ''
  - ''
  - ''
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize reverts now, so the signer cannot be set again
  for:
  - evidence-2
- id: upgrade-hook
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  line: 3859
  has: function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: only a holder of the default admin role may authorize an upgrade
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: upgrade-fn
  selector: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  fn: upgradeTo(address)
  says: the implementation's runtime code has the upgradeTo selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-src
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  lines:
  - 1753
  - 1755
  has: _authorizeUpgrade(newImplementation);
  says: upgradeTo calls the authorization hook before changing the implementation
  for:
  - action
- id: admin-role
  call: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x88bcb49826fcb01e15373378f706307f214d5492'
  is: true
  says: 0x88bc…5492 holds the default admin role at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-withdraw
  call: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  fn: getWithdrawAddress()(address)
  from: '0x88bcb49826fcb01e15373378f706307f214d5492'
  is: '0x88bcb49826fcb01e15373378f706307f214d5492'
  says: 0x88bc…5492 passes the admin-only getter and is the withdraw address
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0x88bcb49826fcb01e15373378f706307f214d5492'
  min: 1
  says: the admin account has sent transactions, so it is a live account
  for:
  - notes
- id: paused
  call: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: minprice
  call: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  fn: minPrice()(uint256)
  is: 0
  says: minPrice is 0, so createNft accepts any amount
  for:
  - notes
- id: payment
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  line: 3981
  has: IERC20(tokenAddress).transferFrom(msg.sender, _withdrawAddress, amount_),"BALANCE_NOT_ENOUGH"
  says: createNft sends the payment from the caller to the withdraw address, not to this contract
  for:
  - notes
- id: packages-set
  source: '0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8'
  file: BrawlerUpgradeable.sol
  lines:
  - 3963
  - 3969
  has: function setPackageSize(uint32[] memory sizes_)
  says: the admin can set package sizes and prices
  for:
  - notes
- id: package-size
  call: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  fn: packageSize(uint256)(uint32)
  args:
  - 0
  reverts: true
  says: no package size is set, so createNfts reverts at the block
  for:
  - notes
- id: package-price
  call: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  fn: packagePrice(uint256)(uint256)
  args:
  - 0
  reverts: true
  says: no package price is set at the block
  for:
  - notes
- id: supply
  call: '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  fn: totalSupply()(uint256)
  is: 0
  says: no Brawler NFT has been minted at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8767329789a2f93c16fdd5d69905de1c1101ec2a'
  is: 0
  says: the contract holds no USDT at the block
  for:
  - notes
- id: "who-sends"
  source: "0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8"
  file: "BrawlerUpgradeable.sol"
  line: 3981
  has: "IERC20(tokenAddress).transferFrom(msg.sender, _withdrawAddress, amount_),\"BALANCE_NOT_ENOUGH\""
  says: "createNft acts for its sender: users send it with the signature"
  for:
  - what
  - justification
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
- who: r-87673297, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BrawlerUpgradeable proxy 0x87673297 (implementation 0xd0a6ff6b): moved from rotate-signer-before-migrating
    to signer-upgrade-only (PQ-17, INFORMATIONAL, candidate, source). createNft and createNfts (BrawlerUpgradeable.sol
    lines 3976-3978 and nearby) recover with ecrecover and require the result to equal _signer in slot 406 (0x395f467a,
    no code, nonce 0); initialize set it once and is locked (slot 0 holds 1), so only an implementation upgrade
    can replace it; the admin role authorizes upgradeTo and is held by 0x88bcb498. No ERC-1271 path; holds 0 ETH/0
    USDT. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: createNft and createNfts compare ecrecover's result with the stored _signer in slot 406 (0x395f..., no code, nonce 0); only an implementation upgrade can change it, authorized by the admin role held by 0x88bc...5492; initialize is locked; no ERC-1271 path; checks all re-ran green at block 26,438,999. Correctly moved to signer-upgrade-only (PQ-17)."
  claims: "47b8151dc53b2d596c3ff66a337e6c2e8a604fb6a627813eb2b40e617a65826b"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A signed mint is a refused act: the contract holds no ETH or USDT, payments go to the withdraw address; the signer is initialize-only and a live admin role holder authorizes upgrades; 28 checks pass."
  claims: "8aedb61c147a3504173cefcb76dca218236ac1659711ab246f490c6d96ff3bbf"
related: []
---

## What happens

This contract's createNft and createNfts recover a signature with ECDSA and require it to equal the stored signer key. If that key's account takes real code, recovery fails and both revert until an admin upgrades the implementation to replace the key. Users cannot make it vouch.

## Evidence

- [Verified source](https://etherscan.io/address/0xd0a6ff6bd9861c6dd9928f9f9093dba165b616c8#code) recovers the signer with ecrecover and requires it to equal the stored signer in createNft and createNfts.
- The stored signer is [0x395f…ba3d](https://etherscan.io/address/0x395f467a7feca8d5cc96d6af098cadbd5642ba3d), an account with no code and no transactions; initialize set it once and only an upgrade can change it.
- [0x88bc…5492](https://etherscan.io/address/0x88bcb49826fcb01e15373378f706307f214d5492), the withdraw address, holds the admin role that authorizes upgradeTo, so an upgrade can replace the signer.

## Reviewer notes

### Mechanism

0x8767…ec2a is an ERC1967Proxy whose implementation slot holds BrawlerUpgradeable 0xd0a6…16c8; its admin slot is empty (UUPS). The signer is storage slot 406 (address internal _signer, line 3831), written only at line 3851 in __NFTUpgradeable_init, called from initialize (lines 3951-3953). initialize has the initializer modifier (line 3952), slot 0 holds 1, and calling it again reverts. createNft (lines 3972-3992) hashes network, claim name, owner, amount, nft id, source and info and requires msgHash.recover(signature_) == _signer (line 3978); createNfts (lines 3993-4036) does the same over network, claim name, msg.sender, pack id and encoded ids and infos (line 4011). ECDSA.recover calls tryRecover, which calls ecrecover (line 3613). Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and both mint functions revert; an EIP-7702 delegation still recovers. No setter writes _signer, so only an upgrade can replace it. _authorizeUpgrade requires DEFAULT_ADMIN_ROLE (line 3859); upgradeTo (lines 1753-1755) calls it. 0x88bc…5492, the withdraw address, holds DEFAULT_ADMIN_ROLE and has sent transactions; the signer 0x395f…ba3d has no code and nonce 0. The contract is not paused and minPrice is 0; createNfts reverts today because packageSize and packagePrice are empty arrays the admin can set. Payments in createNft and createNfts go to _withdrawAddress (line 3981), not this contract. Amended text: users need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer whose account has code: createNft and createNfts call ECDSA.recover directly on the signature (lines 3978 and 4011) and never ask the signer account.
- Ruled out: a setter for the signer: _signer is written only at line 3851 inside __NFTUpgradeable_init, which initialize calls; initialize has already run and reverts now.
- Ruled out: an uninitialized proxy anyone could re-initialize: slot 0 holds 1 and calling initialize reverts with 'Initializable: contract is already initialized'.
- Ruled out: a signature another party relied on that is re-checked later: the signature is checked in the same call that mints, so this is a migration notice, not a later re-check.
- Ruled out: locked funds: the contract holds 0 ETH and 0 USDT at the block, totalSupply is 0, and the payment transfer runs only after the signature check passes and goes to _withdrawAddress.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
