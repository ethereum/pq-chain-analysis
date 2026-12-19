---
id: moolah-f820fb46-signed-shortcut-lost
format: 2
title: Moolah's signed authorization stops for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a user that moves its account to real code loses the signed form; setAuthorization stays open
  to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  name: Moolah
  project: lista-dao
  code: verified
  code_url: https://etherscan.io/address/0xd7c983093065e0169e955c44ab8370110231d3cf#code
  proxy_of: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61'
value:
  usd: 9619219
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users whose accounts take real code to call setAuthorization directly; a 7702 delegation keeps the
  signed form.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d7c983093065e0169e955c44ab8370110231d3cf'
  says: the proxy runs Moolah at 0xd7c98309
  for:
  - notes
- id: sig-recover
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  line: 648
  has: address signatory = ecrecover(digest, signature.v, signature.r, signature.s);
  says: the signed authorization is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-match
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  line: 650
  has: require(signatory != address(0) && authorization.authorizer == signatory, ErrorsLib.INVALID_SIGNATURE);
  says: the recovered address must be non-zero and equal the authorizer named in the message
  for:
  - evidence-1
  - justification
  - what
- id: sig-set
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  line: 654
  has: isAuthorized[authorization.authorizer][authorization.authorized] = authorization.isAuthorized;
  says: a valid signature sets the authorizer's authorization for the authorized address
  for:
  - what
- id: direct
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  lines:
  - 632
  - 635
  has: isAuthorized[msg.sender][authorized] = newIsAuthorized;
  says: setAuthorization sets the caller's own authorization with no signature and no modifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-use
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  lines:
  - 665
  - 666
  has: return msg.sender == onBehalf || isAuthorized[onBehalf][msg.sender];
  says: an authorized address may act on the authorizer's positions
  for:
  - what
- id: sel-direct
  selector: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  fn: setAuthorization(address,bool)
  says: setAuthorization is in the deployed implementation
  for:
  - notes
- id: sel-sig
  selector: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  fn: setAuthorizationWithSig((address,address,bool,uint256,uint256),(uint8,bytes32,bytes32))
  says: setAuthorizationWithSig is in the deployed implementation
  for:
  - notes
- id: no-1271
  bytecode: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: not-paused
  call: '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  fn: paused()(bool)
  is: false
  says: the market is not paused at the block
  for:
  - action
- id: author
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  line: 32
  has: /// @author Lista DAO
  says: the verified source names Lista DAO as author
  for:
  - notes
- id: upgrade-gate
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  line: 881
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: only DEFAULT_ADMIN_ROLE can upgrade
  for:
  - admin
- id: admin-count
  call: '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - admin
- id: admin-member
  call: '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61'
  says: DEFAULT_ADMIN_ROLE is held by 0xa18ae79a
  for:
  - admin
- id: admin-timelock
  call: '0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61'
  fn: getMinDelay()(uint256)
  is: '86400'
  says: the admin is a timelock with a one-day minimum delay
  for:
  - admin
- id: supply-credit
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  line: 325
  has: position[id][onBehalf].supplyShares += shares;
  says: supplied loan tokens are credited to the supplier's position
  for:
  - whose
- id: collat-credit
  source: '0xd7c983093065e0169e955c44ab8370110231d3cf'
  file: src/moolah/Moolah.sol
  line: 481
  has: position[id][onBehalf].collateral += assets.toUint128();
  says: collateral is credited to the borrower's position
  for:
  - whose
- id: vault-moolah
  call: '0x1a9bee2f5c85f6b4a0221fb1c733246af5306ae3'
  fn: MOOLAH()(address)
  is: '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  says: the Lista USD1 Vault supplies to this market
  for:
  - whose
- id: vault-shares
  call: '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  fn: position(bytes32,address)(uint256,uint128,uint128)
  args:
  - '0xed7856d2ed4fb7f2e8e989065024bdd16af4f33390be824430ce723846531c9a'
  - '0x1a9bee2f5c85f6b4a0221fb1c733246af5306ae3'
  is:
  - '120623202090755940641477266'
  - '0'
  - '0'
  says: the vault holds most supply shares of the USD1 / WETH market (121.92e24 in all)
  for:
  - whose
- id: vault-open
  call: '0x1a9bee2f5c85f6b4a0221fb1c733246af5306ae3'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '2719999677807256328718196873'
  says: the vault accepts deposits from any address
  for:
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  is: '457639139661'
  says: the market holds 457,639 USDT
  for:
  - notes
- id: wsteth-held
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf820fb4680712cd7263a0d3d024d5b5aea82fd70'
  is: '805969898925472031288'
  says: the market holds 805.97 wstETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f820fb46, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Lista DAO''s Moolah proxy in use (the implementation row 0xd7c9...31cf
    was removed). setAuthorizationWithSig (Moolah.sol 641-662) needs the recovered signer to equal the authorizer,
    with no ERC-1271; setAuthorization (632-638) writes the same entry directly with no signature, role or pause
    check; the only ecrecover is line 648. Upgradeable only by DEFAULT_ADMIN_ROLE, held by one 1-day timelock 0xa18a...0d61
    (stated as admin with checks; the tool read none). Users'' supply and collateral positions (~.6M). INFORMATIONAL
    PQ-19, as the row was added. Refuter agreed with no objection; reader read the sheet.'
related: []
---

## What happens

This Lista DAO lending market lets a user authorize another address to manage its positions, by an ECDSA-signed message or by calling setAuthorization. A user whose account takes real code loses the signed form; the direct call still works, and an EIP-7702 delegation keeps the signature working.

## Evidence

- [setAuthorizationWithSig](https://etherscan.io/address/0xd7c983093065e0169e955c44ab8370110231d3cf#code) requires the recovered signer to be the authorizer; setAuthorization needs no signature.

## Reviewer notes

### Mechanism

The proxy delegates to Moolah at 0xd7c98309 (EIP-1967 slot). setAuthorizationWithSig (Moolah.sol lines 641-662) checks the deadline and the authorizer's nonce, hashes the EIP-712 Authorization, recovers the signer with the ecrecover precompile (line 648), requires it to be non-zero and equal to the authorizer (line 650), then sets isAuthorized[authorizer][authorized] (line 654). _isSenderAuthorized (lines 665-667) lets an authorized address withdraw, borrow and withdraw collateral for the authorizer. Under EIP-8151 the recovery returns nothing for an authorizer whose account has real code, so the signed form reverts for it; a 7702 delegation still recovers. setAuthorization (lines 632-638) sets isAuthorized[msg.sender][authorized] with no signature and no modifier, so the same act stays open by a direct call. The market holds users' supplied loan tokens and collateral, credited to the supplier's position (lines 325, 481); the Lista USD1 Vault, which takes deposits from any address, holds most supply shares of one of its markets. The contract is not paused at the block. Upgrades need DEFAULT_ADMIN_ROLE (line 881), held by one account, a timelock with a one-day minimum delay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: setAuthorizationWithSig calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas (line 648).
- Ruled out: a pause or role gate on either function: neither setAuthorization nor setAuthorizationWithSig has a modifier (lines 632, 641), and paused() is false at the block.
- Ruled out: the implementation 0xd7c98309 has its own card; this card is the proxy that holds the funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
