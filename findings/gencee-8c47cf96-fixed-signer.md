---
id: gencee-8c47cf96-fixed-signer
format: 2
title: Gencee signed mints stop if a signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the keys are fixed in the code and minters cannot
  make them vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  name: Gencee
  code: verified
  code_url: https://etherscan.io/address/0x8c47cf966230e75a130f0fe081fdb42633ddcbd7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the Oddworx signer account an EOA or an EIP-7702 delegation and ask Wolla to do the same; changing
  the keys needs a new deployment.
evidence_level: source
checks:
- id: wolla-name
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 961
  has: https://wolla.io signer
  says: the source names the Wolla allowlist signer
  for:
  - action
  - what
- id: wolla-imm
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  lines:
  - 960
  - 967
  has: _wollaSigner = wollaSigner;
  says: the Wolla signer is an immutable address assigned in the constructor
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: wolla-cmp
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  lines:
  - 982
  - 987
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature)
  says: checkIfInAllowlist compares the recovered ECDSA signer with the immutable Wolla signer
  for:
  - evidence-1
  - justification
  - what
- id: wolla-hash
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  lines:
  - 974
  - 979
  has: hash != keccak256(abi.encode(_wollaHash, msg.sender, address(this)))
  says: the Wolla signature hash names the caller and this contract
  for:
  - justification
  - what
- id: oddx-name
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1011
  has: Address of Oddworx Signer Authority
  says: the source names the Oddworx Signer Authority
  for:
  - action
  - what
- id: oddx-imm
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  lines:
  - 1041
  - 1051
  has: _oddxSigner = oddxSigner;
  says: the Oddworx signer is an immutable address assigned in the constructor
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: oddx-cmp
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  lines:
  - 1194
  - 1200
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature)
  says: mintWithOddworxSignature compares the recovered ECDSA signer with the immutable Oddworx signer
  for:
  - evidence-1
  - justification
  - what
- id: oddx-hash
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  lines:
  - 1184
  - 1192
  has: abi.encode(msg.sender, address(this), nonce, amount)
  says: the Oddworx signature hash names the caller, contract, nonce and amount
  for:
  - evidence-1
  - justification
  - what
- id: vip-allow
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1149
  has: checkIfInAllowlist(hash, signature);
  says: mintVIP checks the Wolla allowlist signature before minting
  for:
  - evidence-1
  - what
- id: vip-mint
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1153
  has: _safeMint(msg.sender, ++totalMinted);
  says: a passing mintVIP mints to the caller
  for:
  - what
- id: allow-allow
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1250
  has: checkIfInAllowlist(hash, signature);
  says: mintAllowlist checks the Wolla allowlist signature
  for:
  - evidence-1
  - what
- id: oddx-mintto
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1211
  has: _safeMint(msg.sender, baseIndex + i);
  says: a passing mintWithOddworxSignature mints to the caller
  for:
  - what
- id: recover
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 559
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer through the ecrecover precompile
  for:
  - action
  - evidence-1
  - what
- id: paused-bits
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  lines:
  - 1027
  - 1033
  has: mintAllowlist - 0x4 == 0b100
  says: the low bits of paused gate the four open mint functions
  for:
  - evidence-2
  - what
- id: pause-vip
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1068
  has: function setMintVIPPaused(bool pause) external onlyOwner {
  says: setMintVIPPaused is owner-only
  for:
  - evidence-2
  - what
- id: pause-oddx
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1074
  has: function setMintWithOddworxSignaturePaused(bool pause) external onlyOwner {
  says: setMintWithOddworxSignaturePaused is owner-only
  for:
  - evidence-2
  - what
- id: pause-allow
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1080
  has: function setMintAllowlistPaused(bool pause) external onlyOwner {
  says: setMintAllowlistPaused is owner-only
  for:
  - evidence-2
  - what
- id: pause-eth
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1086
  has: function setMintWithEthPaused(bool pause) external onlyOwner {
  says: setMintWithEthPaused is owner-only
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1104
  has: function withdraw() external onlyOwner {
  says: withdraw is owner-only and sends the contract ETH to the payout address
  for:
  - notes
- id: ownermint
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1114
  has: function ownerMint(address to, uint256 tokenId) external onlyOwner {
  says: ownerMint is owner-only and needs no signature
  for:
  - notes
- id: mintwitheth
  source: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  file: Gencee.sol
  line: 1267
  has: function mintWithEth(uint256 amount) external payable {
  says: mintWithEth needs no signature and charges the unit price
  for:
  - notes
- id: owner
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: owner()(address)
  is: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
  says: the owner account at the block is 0x8048e8224253ff04f3662e8dc8a07e51c0fe212f
  for:
  - evidence-2
  - what
- id: paused
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: paused()(uint8)
  is: 15
  says: all four pause bits are set at the block
  for:
  - evidence-2
  - what
- id: total
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: totalMinted()(uint256)
  is: '809'
  says: the contract records 809 tokens minted at the block
  for:
  - evidence-2
- id: price
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: unitPrice()(uint256)
  is: '100000000000000000'
  says: the mint price is 0.1 ETH
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: paused-revert
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: mintVIP(bytes32,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x9e87fac8'
  says: mintVIP reverts Paused at the block
  for:
  - what
- id: unpause-ok
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: setMintVIPPaused(bool)()
  args:
  - false
  from: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
  is: 0x
  says: the owner can clear the mintVIP pause bit
  for:
  - evidence-2
  - what
- id: unpause-gate
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: setMintVIPPaused(bool)()
  args:
  - false
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot clear the pause bit
  for:
  - what
- id: vip-reaches
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: mintVIP(bytes32,bytes)
  args:
  - '0xdb685c73c99b8ec51348789a8b38fa9dbda8a10868dfab86de9152f05ffeaed7'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a caller reaches the Wolla signer comparison in mintVIP and fails on a wrong signature
  for:
  - justification
  - what
- id: allow-reaches
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: mintAllowlist(bytes32,bytes,uint8)
  args:
  - '0xdb685c73c99b8ec51348789a8b38fa9dbda8a10868dfab86de9152f05ffeaed7'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a caller reaches the Wolla signer comparison in mintAllowlist
  for:
  - justification
  - what
- id: oddx-reaches
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: mintWithOddworxSignature(uint256,uint256,bytes32,bytes)
  args:
  - 999999999
  - 1
  - '0xad50800c25a098559de35b29c288f91190e530217eb015355bb53a6d9fbbc43c'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a caller reaches the Oddworx signer comparison and fails on a wrong signature
  for:
  - justification
  - what
- id: cap-under
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: mintWithOddworxSignature(uint256,uint256,bytes32,bytes)
  args:
  - 999999998
  - 301
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x0af806e0'
  says: a mint of 301 more passes the cap check, so the cap is not reached
  for:
  - notes
- id: cap-over
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: mintWithOddworxSignature(uint256,uint256,bytes32,bytes)
  args:
  - 999999998
  - 302
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x73c604b5'
  says: a mint of 302 more hits the cap, so the cap is 1111 tokens
  for:
  - notes
- id: mintwith-eth
  call: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: mintWithEth(uint256)
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf7760f25'
  says: with the pause cleared, mintWithEth needs its price in ETH
  for:
  - notes
- id: owner-code
  code: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x8048e8224253ff04f3662e8dc8a07e51c0fe212f'
  is: 132
  says: the owner account has sent 132 transactions
  for:
  - evidence-2
  - what
- id: not-proxy
  storage: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - action
  - evidence-3
- id: no-upgrade
  selector: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  fn: upgradeTo(address)
  absent: true
  says: the upgradeTo selector is absent from the runtime code
  for:
  - action
  - evidence-3
- id: no-1271
  bytecode: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - evidence-3
- id: wolla-in-code
  bytecode: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  has: ec9d3401a1f11a4681d82e09b88238759f96817b
  says: the runtime code embeds 0xec9d3401a1f11a4681d82e09b88238759f96817b
  for:
  - notes
- id: oddx-in-code
  bytecode: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  has: c757a630f0387fdb47f80405e6e6767030736fa4
  says: the runtime code embeds 0xc757a630f0387fdb47f80405e6e6767030736fa4
  for:
  - notes
- id: wolla-code
  code: '0xec9d3401a1f11a4681d82e09b88238759f96817b'
  is: empty
  says: the account 0xec9d3401a1f11a4681d82e09b88238759f96817b has no code at the block
  for:
  - action
  - justification
  - what
- id: oddx-code
  code: '0xc757a630f0387fdb47f80405e6e6767030736fa4'
  is: empty
  says: the account 0xc757a630f0387fdb47f80405e6e6767030736fa4 has no code at the block
  for:
  - action
  - justification
  - what
- id: code-size
  code: '0x8c47cf966230e75a130f0fe081fdb42633ddcbd7'
  is: contract
  bytes: 9541
  says: the address runs the verified 9,541-byte contract
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8c47cf96, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gencee is a PQ-17 migration notice (INFORMATIONAL, liveness): three mint functions compare ECDSA
    signatures with the immutable Wolla and Oddworx keys; all four open mints are paused at the block and the live
    owner can unpause them. Minters submit and cannot make either signer vouch, so unfixed third-party; no setter
    and no ERC-1271. Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three mint functions compare ECDSA signatures with the fixed Wolla and Oddworx keys; minters submit and cannot make them vouch, so unfixed third-party; all checks pass at block 26,438,999."
  claims: "3222ae8fc4baf7b9f4cfed4fdc7c8a2ab8804ac28c24ca87ec2024db78475bed"
related: []
---

## What happens

Three of Gencee's mint functions mint NFTs on ECDSA signatures from two keys fixed at deployment, Wolla's and Oddworx's. If either account takes real code, those mints revert and the caller cannot make it vouch. All four open mint functions are paused at the block; the owner can unpause them.

## Evidence

- [Gencee's mint functions](https://etherscan.io/address/0x8c47cf966230e75a130f0fe081fdb42633ddcbd7#code) compare the ECDSA signer with an immutable key in mintVIP, mintAllowlist and mintWithOddworxSignature.
- [The contract](https://etherscan.io/address/0x8c47cf966230e75a130f0fe081fdb42633ddcbd7) records 809 tokens minted; all four open mints are paused at the block and the owner can unpause them.
- [The deployed code](https://etherscan.io/address/0x8c47cf966230e75a130f0fe081fdb42633ddcbd7#code) has no function that replaces either key and no ERC-1271 signature check.

## Reviewer notes

### Mechanism

Gencee is a Solmate ERC-721 with Ownable and a Wolla mixin. checkIfInAllowlist (Gencee.sol 970-988) requires hash == keccak256(abi.encode(_wollaHash, msg.sender, address(this))) (976) and _wollaSigner == ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature) (983-985); mintVIP (1132-1155) and mintAllowlist (1221-1264) call it and mint to msg.sender (1149, 1250, 1153). mintWithOddworxSignature (1161-1215) requires hash == keccak256(abi.encode(msg.sender, address(this), nonce, amount)) (1185-1192) and _oddxSigner == ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature) (1195-1200). _wollaSigner (962) and _oddxSigner (1012) are immutable, written only in constructors (966, 1047); not a proxy, no upgrade function. ECDSA.recover calls ecrecover (559) and reverts on a zero address (560-562). At block 26,438,999 paused() is 15, totalMinted is 809, owner() is 0x8048e8224253ff04f3662e8dc8a07e51c0fe212f (no code, nonce 132); the pause setters are onlyOwner. The runtime code embeds 0xec9d3401a1f11a4681d82e09b88238759f96817b and 0xc757a630f0387fdb47f80405e6e6767030736fa4, both accounts with no code at the block. Once either signer account has real code, EIP-8151 makes ecrecover return nothing and the mint fails; the minter sends the transaction and cannot make the signer vouch, so unfixed: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: both checks call ECDSA.recover only (983-985, 1195-1200), which calls ecrecover (559); no ERC-1271 selector in the code.
- Ruled out: a setter or upgrade: both keys are immutable (962, 1012), written only in the constructors (966, 1047); the EIP-1967 slot is zero and upgradeTo is absent.
- Ruled out: the empty recovery matching a key: the two signer constants in the runtime code are nonzero, so a failed recovery fails the comparison.
- Ruled out: a closed path: not a proxy, runs its own code; the pause setters are onlyOwner and the owner has no code and nonce 132, so the paused mints can be reopened.
- Ruled out: a signature another party relied on (PQ-15): the voucher is checked in the same call that mints (1149, 1250, 1195-1200), and the signer can withhold it without migrating.
- Ruled out: a fixed gas amount or a failing transaction with nobody migrating: ECDSA.recover uses the ecrecover builtin with all gas (559); no replay in the dossier.
- Ruled out: a direct path for users: mintWithEth needs no signature but charges unitPrice (1267-1297) and is paused; ownerMint (1114-1117) is onlyOwner.
- Ruled out: the keys today: both accounts have no code at the block; a 7702 delegation still recovers under EIP-8151.
- Ruled out: the cap: totalMinted is 809; a mint of 301 more passes the cap check and 302 reverts MoreThanMaxTokens.
- Ruled out: value: the contract holds 0 ETH; no copies.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
