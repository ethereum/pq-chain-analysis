---
id: personhoodpassport-cf553bef-fixed-signer
format: 2
title: Personhood passport mints stop if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints need the fixed signer's ECDSA signature; if that account takes real code, mints revert until
  a new deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  name: PersonhoodPassport
  code: verified
  code_url: https://etherscan.io/address/0xcf553bef97a83eb05d3e694da8803a2ab2466338#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd74dffee5aa83340dc6237f02fa7165c4e8687fc'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with a new signer before the signer account takes real code; no function replaces
  it here.
evidence_level: source
checks:
- id: create
  source: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  file: contracts/PersonhoodPassport.sol
  lines:
  - 17
  - 31
  has: address player = msg.sender;
  says: createPassport sets player to msg.sender, checks verify(owner, player, ...) and mints to the caller
  for:
  - evidence-1
  - what
- id: verify
  source: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  file: contracts/VerifySignature.sol
  lines:
  - 69
  - 80
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verify compares the recovered address with _signer, passed as owner by createPassport
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  file: contracts/VerifySignature.sol
  lines:
  - 82
  - 88
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer address is recovered with the ecrecover precompile
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: digest
  source: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  file: contracts/VerifySignature.sol
  lines:
  - 33
  - 39
  has: return keccak256(abi.encodePacked(_to, _amount, _message, _nonce));
  says: the signed hash covers _to, the player address taken from msg.sender
  for:
  - what
- id: mint
  source: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  file: contracts/PersonhoodPassport.sol
  line: 28
  has: _mint(player, newItemId);
  says: a valid signature mints the passport to the calling player
  for:
  - evidence-1
  - what
  - whose
- id: noxfr
  source: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  file: contracts/PersonhoodPassport.sol
  lines:
  - 33
  - 47
  has: function transferFrom(address from, address to, uint256 tokenId) public override {
  says: transferFrom and safeTransferFrom revert, so a passport cannot be transferred
  for:
  - notes
- id: constructor
  source: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  file: contracts/PersonhoodPassport.sol
  lines:
  - 9
  - 11
  has: owner = msg.sender;
  says: the constructor sets owner once to the deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  fn: owner()(address)
  is: '0xd74dffee5aa83340dc6237f02fa7165c4e8687fc'
  says: owner() at the block is 0xd74dffee5aa83340dc6237f02fa7165c4e8687fc
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xd74dffee5aa83340dc6237f02fa7165c4e8687fc'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xd74dffee5aa83340dc6237f02fa7165c4e8687fc'
  is: 4
  says: the signer account has sent 4 transactions
  for:
  - evidence-2
- id: no-set-owner
  selector: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  fn: setOwner(address)
  absent: true
  says: the runtime has no setOwner(address) selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-transfer-owner
  selector: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  fn: transferOwnership(address)
  absent: true
  says: the runtime has no transferOwnership(address) selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip1967-impl
  storage: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - action
  - what
- id: eip1967-admin
  storage: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is zero at the block
  for:
  - what
- id: eip1967-beacon
  storage: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is zero at the block
  for:
  - what
- id: no-1271
  selector: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: supply
  call: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply is 0 at the block, so no passport is minted
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: empty-recovery
  call: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  fn: verify(address,address,uint256,string,uint256,bytes)(bool)
  args:
  - '0xd74dffee5aa83340dc6237f02fa7165c4e8687fc'
  - '0x00000000000000000000000000000000000000aa'
  - '0'
  - ''
  - '1'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: false
  says: verify returns false for a signature that recovers no address, since owner is not zero
  for:
  - what
- id: gas
  bytecode: '0xcf553bef97a83eb05d3e694da8803a2ab2466338'
  has: 60018682858560405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the ecrecover call passes all remaining gas to precompile 1
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf553bef, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PersonhoodPassport 0xcf553bef: mint requires an ECDSA signature from the signer fixed once in the
    constructor (no setter, no upgrade); the signed digest names the caller (_to = msg.sender), and minting is open
    at the block (totalSupply 0). Migration notice (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party):
    if the signer account takes real code, users who submit its signature cannot mint while the signer loses nothing;
    the digest binds msg.sender so the signer cannot send the call and vouch for it. Fix: deploy a new contract
    with a replaceable signer, or keep the signer account free of real code, before it takes real code. Author and
    refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: createPassport compares ecrecover to the constructor-fixed owner over a digest naming msg.sender, no setter or upgrade, minting open; users lose, third-party"
  claims: "b195ec38ec098b9e332686fd4bdbe8e12baeb294429650357d47c128812942f8"
related: []
---

## What happens

This ERC-721 mints a PersonhoodPassport with the fixed signer's ECDSA signature. If the signer's account takes real code, mints revert; no function replaces the key. A user submitting the signature cannot make the signer vouch; the signed message names the caller. Minting is open; total supply is 0.

## Evidence

- [The verified source](https://etherscan.io/address/0xcf553bef97a83eb05d3e694da8803a2ab2466338#code) mints only when the ECDSA-recovered signer equals owner, set once in the constructor.
- [The signer](https://etherscan.io/address/0xd74dffee5aa83340dc6237f02fa7165c4e8687fc) has no code and has sent 4 transactions; no selector replaces it. An EIP-7702 delegation still recovers.
- [At the block](https://etherscan.io/address/0xcf553bef97a83eb05d3e694da8803a2ab2466338) totalSupply is 0, so no passport exists, and the contract holds no ETH.

## Reviewer notes

### Mechanism

createPassport (PersonhoodPassport.sol lines 17-31) sets player = msg.sender, calls verify(owner, player, 0, tokenURI, _nonce, signature), requires balanceOf(player) == 0 and _nonce > totalSupply(), then mints tokenId totalSupply() to player and sets its tokenURI. verify (VerifySignature.sol lines 69-80) hashes abi.encodePacked(player, 0, tokenURI, nonce), applies the Ethereum signed-message prefix, and compares recoverSigner(...) == owner. recoverSigner (lines 82-88) calls ecrecover, which forwards all remaining gas (GAS then STATICCALL at 0x17fa-0x17fb). owner is a public state variable (line 7) assigned only in the constructor (line 10); the runtime has no setter or upgrade selector and the EIP-1967 slots are zero. Transfers revert (lines 33-47). The signed hash names the caller, so the signer cannot submit the same signature for a user. At the block owner is 0xd74dffee5aa83340dc6237f02fa7165c4e8687fc, an account with no code and nonce 4; totalSupply is 0 and the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verify calls ecrecover only, and isValidSignature(bytes32,bytes) is absent from the runtime.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS then STATICCALL at 0x17fa-0x17fb), so the EIP-8151 price change does not stop mints.
- Ruled out: a way to replace the signer: owner is assigned only in the constructor (line 10); setOwner, transferOwnership and upgradeTo selectors are absent and the EIP-1967 implementation, admin and beacon slots are zero; only a new deployment changes it.
- Ruled out: an empty recovery taken as a match: owner() is 0xd74dffee5aa83340dc6237f02fa7165c4e8687fc (not zero) and verify returns false for a signature that recovers no address.
- Ruled out: a closed or paused path: createPassport has no owner or pause check, totalSupply is 0 and the signer account has nonce 4; the path is open at the block.
- Ruled out: a signature another party already acted on: the signature is checked in the same createPassport call that mints, and nothing is delivered against it first.
- Ruled out: coverage by the amended vouch: the user who submits the signature cannot make the signer's account vouch, and the signed message names the caller, so the signer cannot submit the same signature itself (third-party).
- Ruled out: an EIP-7702 delegation at the signer: it still recovers; only real code at the signer stops mints.
- Ruled out: other copies: the dossier lists none; this address alone runs the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
