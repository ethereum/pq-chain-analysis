---
id: sharkzgenesisv1-1-0-91220b88-rotate-signer-before-migrating
format: 2
title: 'Sharkz Genesis: rotate the mint signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and an admin can replace it first with
  setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  name: SharkzGenesisV1_1_0
  code: verified
  code_url: https://etherscan.io/address/0x8cae40df246a29f08f575c3853175a68f90f4048#code
  proxy_of: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code, and before reopening a mint
  window or upgrading.
evidence_level: source
checks:
- id: recover
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/lib-upgradeable/712/EIP712WhitelistTypedUpgradeable.sol
  line: 88
  has: return digest.recover(_signature);
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery ends in the ecrecover precompile
  for:
  - what
- id: compare
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/lib-upgradeable/712/EIP712WhitelistTypedUpgradeable.sol
  line: 66
  has: 'require(eip712Signer == _recoverSigner(_signature, _type), "EIP712: Invalid Signature");'
  says: the recovered address must equal the signer kept in storage
  for:
  - evidence-1
  - justification
- id: free-mint
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/sharkz-upgradeable/SharkzGenesisV1_1_0.sol
  line: 172
  has: checkWhitelist(_signature,"freemint")
  says: freeMint takes a mint only with that signature
  for:
  - evidence-1
- id: presale
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/sharkz-upgradeable/SharkzGenesisV1_1_0.sol
  line: 185
  has: checkWhitelist(_signature,"presale")
  says: presaleMint takes a mint only with that signature
  for:
  - evidence-1
- id: setter
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/lib-upgradeable/712/EIP712WhitelistTypedUpgradeable.sol
  line: 59
  has: function setSigner(address _addr) public onlyAdmin {
  says: setSigner replaces the stored signer and only an admin can call it
  for:
  - action
  - evidence-2
  - justification
- id: admin-only
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/lib-upgradeable/sharkz/AdminableUpgradeable.sol
  lines:
  - 41
  - 43
  has: 'require(isAdmin(_msgSenderAdminable()), "Adminable: caller is not admin");'
  says: onlyAdmin reverts unless the caller is an admin
  for:
  - evidence-2
- id: signer
  call: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  fn: eip712Signer()(address)
  is: '0xdAd464430FDad967ED8a735650683D4ed1F8701f'
  says: the signer kept in storage at the block is 0xdAd46443...701f
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xdad464430fdad967ed8a735650683d4ed1f8701f'
  is: empty
  says: 'the signer''s account holds no code: an ECDSA key controls it'
  for:
  - justification
  - what
- id: admin-a
  call: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  fn: isAdmin(address)(bool)
  args:
  - '0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b'
  is: true
  says: 0x1ddf55d5...6c5b is an admin at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-b
  call: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  fn: isAdmin(address)(bool)
  args:
  - '0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d'
  is: true
  says: 0x64f67b9c...d56d is an admin at the block
  for:
  - evidence-2
  - evidence-3
- id: window
  call: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  fn: mintConfig()(uint32,uint32,uint16,uint16,uint32,uint32,uint16,uint32,uint32,uint16,uint256,uint256)
  is:
  - 1664539200
  - 1665144000
  - 1
  - 1
  - 1664541000
  - 1665144000
  - 10
  - 1664541000
  - 1665144000
  - 20
  - 20000000000000000
  - 50000000000000000
  says: both mint windows end at 1665144000, 7 October 2022
  for:
  - evidence-3
  - what
- id: supply
  call: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  fn: totalSupply()(uint256)
  is: 7777
  says: the collection's supply is 7,777 at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  fn: MAX_SUPPLY()(uint256)
  is: 7777
  says: the cap is 7,777, so every token is minted
  for:
  - evidence-3
  - what
- id: cap-blocks
  call: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  fn: freeMint(uint256,bytes)
  args:
  - 1
  - '0x00'
  reverts_with: Reached max supply of the collection
  says: a free mint call reverts at the cap before it reaches the window or the signature
  for:
  - evidence-3
- id: cap-check
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/sharkz-upgradeable/SharkzGenesisV1_1_0.sol
  line: 140
  has: require(_totalMinted() + _qty <= getMintSupply(), "Reached max supply of the collection");
  says: every mint path requires room under the cap before it mints
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: upgrade
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/sharkz-upgradeable/SharkzGenesisV1_1_0.sol
  line: 62
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: only an admin can upgrade the implementation
  for:
  - action
  - evidence-3
  - what
- id: windows-set
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/sharkz-upgradeable/MintSetupUpgradeable.sol
  lines:
  - 65
  - 67
  has: function setFreeMint(uint32 _startTime, uint32 _endTime, uint16 _soulIdMintPerWallet, uint16 _wlMintPerWallet)
    external onlyAdmin
  says: setFreeMint sets a new free-mint window and only an admin can call it
  for:
  - action
  - evidence-3
  - what
- id: presale-set
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/sharkz-upgradeable/MintSetupUpgradeable.sol
  line: 89
  has: function setPresale(uint256 _price, uint32 _startTime, uint32 _endTime, uint16 _maxPerWallet) external onlyAdmin
    {
  says: setPresale sets a new presale window and only an admin can call it
  for:
  - evidence-3
- id: proxy
  storage: '0x91220b88311dcd521e0d68466ef39514a1baeebc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  says: the proxy runs the implementation's code at the block
  for:
  - notes
- id: withdraw
  source: '0x8cae40df246a29f08f575c3853175a68f90f4048'
  file: contracts/sharkz-upgradeable/SharkzGenesisV1_1_0.sol
  line: 291
  has: function withdraw(address payable _to) public onlyAdmin {
  says: only an admin can take the contract's ETH out, to an address it picks
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-91220b88, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sharkz Genesis proxy 0x91220b88 (verified 19,285-byte implementation 0x8cae40df): freeMint and
    presaleMint accept a mint only when ECDSA recovers the stored signer 0xdad46443; two live admin EOAs can replace
    it with setSigner. The signed path is dormant, not closed: both windows ended 7 October 2022, supply is 7,777
    of 7,777, and setSigner, setFreeMint, setPresale and upgradeTo all succeed from admin 0x1ddf6c5b. PQ-17 INFORMATIONAL
    confirmed: rotate the signer before its account takes real code. No ERC-1271 path; the signer has no code and
    nonce 0. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint and presaleMint recover with ECDSA and compare the stored signer; setSigner and the windows are admin-only; the supply is at its cap and the windows ended, so the path is dormant."
  claims: "ed86d69687c531d586d453e3d6011556b5edd8357936d525eb3e5d4d8e29ed92"
related: []
---

## What happens

Free and presale mints need an ECDSA signature from the signer this collection stores. If that account takes real code those mints stop; an EIP-7702 delegation still works. The path is dormant: all 7,777 are minted, the windows ended in 2022, and admins can reopen it.

## Evidence

- [freeMint](https://etherscan.io/address/0x8cae40df246a29f08f575c3853175a68f90f4048#code) and presaleMint accept a mint only when an ECDSA signature recovers to the signer the contract stores; nothing asks that account.
- [setSigner](https://etherscan.io/address/0x8cae40df246a29f08f575c3853175a68f90f4048#code) replaces the signer and only an admin can call it; two admin accounts answer true at the block.
- Both mint windows ended in 2022 and every mint call reverts at the 7,777 cap; admins can upgrade the [proxy](https://etherscan.io/address/0x91220b88311dcd521e0d68466ef39514a1baeebc#code) and set a new window with setFreeMint or setPresale.

## Reviewer notes

### Mechanism

freeMint (SharkzGenesisV1_1_0.sol, line 166) and presaleMint (line 179) carry the checkWhitelist modifier (EIP712WhitelistTypedUpgradeable.sol, line 65), which requires eip712Signer to equal _recoverSigner (line 66). _recoverSigner builds the EIP-712 digest from the caller and the type and calls digest.recover (line 88), which ends in ecrecover (ECDSAUpgradeable.sol, line 171); no branch asks the signer's account. setSigner (line 59) writes eip712Signer and is onlyAdmin (AdminableUpgradeable.sol, line 41); isAdmin is true for 0x1ddf55d54c58fe239525bc3a3f65dc245a016c5b and 0x64f67b9cb7b6a967cd22e85d3c6803c24725d56d at the block. Minting is gated by checkMintQuantity (line 140) against MAX_SUPPLY 7777 (line 42) and by the windows in MintSetupUpgradeable (setFreeMint line 65, setPresale line 89, both onlyAdmin). At the block all 7,777 are minted and both windows ended in 2022, so every mint call reverts at the cap. The proxy's EIP-1967 slot points at 0x8cae40df246a29f08f575c3853175a68f90f4048, whose _authorizeUpgrade is onlyAdmin (line 62), so an admin can upgrade and reopen the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code test for the signer: neither isValidSignature selector is in the implementation's 19,285 bytes, and _recoverSigner has no branch that asks the signer's account.
- Ruled out: The signer doing the same act by a direct call: eip712Signer is not an admin (isAdmin false) and no function lets it mint for others; its only role is to sign whitelist messages.
- Ruled out: A path closed for good: all 7,777 are minted and the windows ended in 2022, but an admin can set a new window (setFreeMint, setPresale) and upgrade the implementation (_authorizeUpgrade is onlyAdmin), so the signed path is dormant, not closed.
- Ruled out: A second signed path: checkWhitelist is used only by freeMint and presaleMint; soulIdMint, publicMint and ownerMint take no signature.
- Ruled out: A break under the change with nobody migrating: the signer is an account without code and the recovery forwards all gas, so nothing fails by itself; the dossier holds no replay of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
