---
id: strongnftclaimerv4-1d972971-fixed-signer
format: 2
title: StrongBlock NFT claims refuse an admin key whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an admin account takes real code; no function replaces either key. Claims are off
  at present.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d972971f442b5f24d650da62cdba37b29931676'
  name: StrongNFTClaimerV4
  project: strongblock
  code: verified
  code_url: https://etherscan.io/address/0x1d972971f442b5f24d650da62cdba37b29931676#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before an admin account takes real code, deploy a claimer with a replaceable signer if claims are to reopen.
evidence_level: source
checks:
- id: claim-gate
  source: '0x1d972971f442b5f24d650da62cdba37b29931676'
  file: StrongNFTClaimerV4.sol
  lines:
  - 43
  - 45
  has: require(isEligible(_msgSender(), _signature), "not eligible");
  says: claim requires a signature over its caller's address and takes no recipient
  for:
  - evidence-2
  - what
- id: mint-call
  source: '0x1d972971f442b5f24d650da62cdba37b29931676'
  file: StrongNFTClaimerV4.sol
  line: 47
  has: NftToken.mint(_msgSender(), tokenCounter.current(), 1, "");
  says: claim mints one NFT to its caller through the NFT contract
  for:
  - evidence-2
  - what
- id: compare
  source: '0x1d972971f442b5f24d650da62cdba37b29931676'
  file: StrongNFTClaimerV4.sol
  lines:
  - 36
  - 41
  has: (signer == superAdmin || signer == serviceAdmin)
  says: the recovered signer must be superAdmin or serviceAdmin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1d972971f442b5f24d650da62cdba37b29931676'
  file: StrongNFTClaimerV4.sol
  line: 59
  has: return ecrecover(_hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: init-once
  source: '0x1d972971f442b5f24d650da62cdba37b29931676'
  file: StrongNFTClaimerV4.sol
  lines:
  - 27
  - 33
  has: require(initDone == false, "init done"); NftToken = IERC1155Preset(_tokenContract); serviceAdmin = _serviceAdminAddress;
    superAdmin = _superAdminAddress; tokenCounter = Counters.Counter(_counterValue); initDone = true;
  says: init writes both admin keys and refuses to run a second time
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-done
  call: '0x1d972971f442b5f24d650da62cdba37b29931676'
  fn: initDone()(bool)
  is: true
  says: init has already run
  for:
  - action
  - evidence-1
  - justification
  - what
- id: super
  call: '0x1d972971f442b5f24d650da62cdba37b29931676'
  fn: superAdmin()(address)
  is: '0x4b5057b2c87ec9e7c047fb00c0e406dff2fdacad'
  says: the superAdmin key at the block
  for:
  - what
- id: service
  call: '0x1d972971f442b5f24d650da62cdba37b29931676'
  fn: serviceAdmin()(address)
  is: '0xcaa6f3fa9357dc054332ba4ac026017de8a751dd'
  says: the serviceAdmin key at the block
  for:
  - what
- id: super-code
  code: '0x4b5057b2c87ec9e7c047fb00c0e406dff2fdacad'
  is: empty
  says: the superAdmin account has no code
  for:
  - notes
- id: service-code
  code: '0xcaa6f3fa9357dc054332ba4ac026017de8a751dd'
  is: empty
  says: the serviceAdmin account has no code
  for:
  - notes
- id: no-set-service
  selector: '0x1d972971f442b5f24d650da62cdba37b29931676'
  fn: updateServiceAdmin(address)
  absent: true
  says: no updateServiceAdmin function
  for:
  - justification
- id: no-set-super
  selector: '0x1d972971f442b5f24d650da62cdba37b29931676'
  fn: updateSuperAdmin(address)
  absent: true
  says: no updateSuperAdmin function
  for:
  - justification
- id: no-upgrade
  selector: '0x1d972971f442b5f24d650da62cdba37b29931676'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - justification
- id: no-1271
  bytecode: '0x1d972971f442b5f24d650da62cdba37b29931676'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - notes
- id: nft
  call: '0x1d972971f442b5f24d650da62cdba37b29931676'
  fn: NftToken()(address)
  is: '0x2e734269c869bda3ea6550f510d2514f2d66de71'
  says: the NFT contract this claimer mints on
  for:
  - what
- id: mint-role
  source: '0x2e734269c869bda3ea6550f510d2514f2d66de71'
  file: contracts/StrongNFTV2.sol
  line: 41
  has: 'require(hasRole(MINTER_ROLE, _msgSender()), ''ERC1155: must have minter role to mint'');'
  says: the NFT contract lets holders of the minter role mint
  for:
  - evidence-3
- id: no-role
  call: '0x2e734269c869bda3ea6550f510d2514f2d66de71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1d972971f442b5f24d650da62cdba37b29931676'
  is: false
  says: this claimer does not hold the minter role at the block
  for:
  - action
  - justification
  - what
- id: mint-refused
  call: '0x2e734269c869bda3ea6550f510d2514f2d66de71'
  fn: mint(address,uint256,uint256,bytes)
  args:
  - '0x4b5057b2c87ec9e7c047fb00c0e406dff2fdacad'
  - 3590
  - 1
  - 0x
  from: '0x1d972971f442b5f24d650da62cdba37b29931676'
  reverts_with: must have minter role to mint
  says: a mint sent by this claimer reverts for want of the minter role
  for:
  - evidence-3
  - what
- id: nft-admin
  call: '0x2e734269c869bda3ea6550f510d2514f2d66de71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfc1736d997450a6e6975dd2450a03403c635791d'
  is: true
  says: 0xfc1736d9 is the admin of the NFT contract's roles
  for:
  - evidence-3
  - what
- id: admin-minter
  call: '0x2e734269c869bda3ea6550f510d2514f2d66de71'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xfc1736d997450a6e6975dd2450a03403c635791d'
  is: true
  says: the NFT's admin also holds the minter role
  for:
  - notes
- id: can-grant
  call: '0x2e734269c869bda3ea6550f510d2514f2d66de71'
  fn: grantRole(bytes32,address)()
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1d972971f442b5f24d650da62cdba37b29931676'
  from: '0xfc1736d997450a6e6975dd2450a03403c635791d'
  is: []
  says: the NFT's admin can grant this claimer the minter role (a read-only call succeeds)
  for:
  - action
  - evidence-3
  - what
- id: nft-admin-nonce
  nonce: '0xfc1736d997450a6e6975dd2450a03403c635791d'
  is: 42
  says: the NFT's admin account has sent 42 transactions
  for:
  - notes
- id: nft-admin-code
  code: '0xfc1736d997450a6e6975dd2450a03403c635791d'
  is: empty
  says: the NFT's admin account has no code
  for:
  - notes
- id: fee-push
  source: '0x1d972971f442b5f24d650da62cdba37b29931676'
  file: StrongNFTClaimerV4.sol
  line: 51
  has: feeCollector.transfer(msg.value);
  says: each claim passes its fee on to the fee collector
  for:
  - whose
- id: collector
  call: '0x1d972971f442b5f24d650da62cdba37b29931676'
  fn: feeCollector()(address)
  is: '0x4b5057b2c87ec9e7c047fb00c0e406dff2fdacad'
  says: the fee collector is the superAdmin account, the operator's
  for:
  - whose
- id: team
  call: '0x2e734269c869bda3ea6550f510d2514f2d66de71'
  fn: uri(uint256)(string)
  args:
  - 1
  is: https://meta.strongblock.com/json/{id}.json
  says: the NFT contract's metadata address is StrongBlock's site
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched in that transaction;
    a 7702 delegation still recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d972971, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: StrongNFTClaimerV4: claims need a signature of one of two admin keys that no function replaces,
    and users submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant:
    the claimer lacks the NFT''s minter role at the block, and that role''s admin can grant it. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: StrongNFTClaimerV4: claims need a signature of one of two admin keys that no function replaces, and users submit it. PQ-17 INFORMATIONAL, livenes"
  claims: "c70b6647d0ae8645faef46300888385597ac10c034744dfb962be3c8ef1562e9"
related: []
---

## What happens

Users claim an NFT here with a signature from one of two admin keys set once. Claims are off: this contract lacks the NFT's minter role, which the NFT's admin can grant. If they reopen and an admin's account takes real code, its signatures fail; users send the claim, so it cannot vouch.

## Evidence

- [isEligible](https://etherscan.io/address/0x1d972971f442b5f24d650da62cdba37b29931676#code) recovers the signature with ECDSA and accepts two admin keys; init wrote both and cannot run again.
- [claim](https://etherscan.io/address/0x1d972971f442b5f24d650da62cdba37b29931676#code) checks and mints to its caller and takes no recipient, so an admin cannot claim for a user.
- [The NFT contract](https://etherscan.io/address/0x2e734269c869bda3ea6550f510d2514f2d66de71#code) refuses a mint from this contract; its admin account can grant the minter role.

## Reviewer notes

### Mechanism

claim (StrongNFTClaimerV4.sol 43-52) requires the exact fee and isEligible(caller, signature). isEligible (36-41) hashes the caller's address, recovers the signer with Solidity's ecrecover (59) and accepts superAdmin or serviceAdmin when the caller has not claimed. claim then calls mint on the NFT contract and pushes the fee to feeCollector. Both admins are written in init alone (30-31); initDone is true, so init reverts, and the four admin functions (80-103) change the claimed flags, the counter, the fee and the fee collector, never a key. The contract is not a proxy. Both keys are accounts with no code at the block. Dormant: the NFT contract requires MINTER_ROLE to mint and this contract does not hold it, so claim reverts whoever signed. The role's admin, 0xfc1736d9, is an account with 42 transactions and can grant the role again. Under the amended EIP-8151 an admin account with real code recovers to nothing unless its own code vouched in the same transaction; the claimant sends that transaction and gets nothing without it (third-party). An EIP-7702 delegation still recovers. If one admin migrates, signatures of the other still pass. superAdmin is also the fee collector and is paid by a 2,300-gas transfer (51); if its new code refuses that, claims with a fee revert until either admin calls updateFeeCollector or sets the fee to zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: the runtime code holds no isValidSignature selector (no-1271).
- Ruled out: a setter for either key: the source has none, and the likely selectors are absent (no-set-service, no-set-super); init is spent (init-done).
- Ruled out: a path closed for good: the claimer lacks the minter role, but the role's admin is an account that has sent 42 transactions, and grantRole from it succeeds in a read-only call (can-grant). The fee is a setting and there is no cap or date.
- Ruled out: a direct path in this contract: claim is its one function that mints. Outside it, holders of the NFT's minter role can mint to a user without this signature; the NFT's admin is one (admin-minter), so the team keeps another way to serve users.
- Ruled out: a signature relied on earlier and checked later: the signature is checked in the call that uses it, and nothing is given up for it before.
- Ruled out: a fixed gas amount: Solidity's ecrecover (line 59) forwards the remaining gas.
- Ruled out: holdings: the tool read no ETH and no priced token. Other tokens were not listed, so the card does not say that the contract holds nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
