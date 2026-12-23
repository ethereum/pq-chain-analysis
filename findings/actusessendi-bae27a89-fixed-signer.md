---
id: actusessendi-bae27a89-fixed-signer
format: 2
title: Collectors lose the art transition if the creator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Fixed creator key: if its account takes real code, collectors'' transitions revert; no function
  or upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  name: ActusEssendi
  code: verified
  code_url: https://etherscan.io/address/0xfaf29f632d24c018fbb043ea21f1d6c28657108a#code
  proxy_of: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the creator's account free of real code until collectors finish their transitions, or deploy a collection
  with a replaceable signer.
evidence_level: source
checks:
- id: creator-src
  source: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  file: contracts/ActusEssendi.sol
  line: 40
  has: address immutable public creator = msg.sender;
  says: creator is immutable and set to the deployer at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: creator
  call: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: creator()(address)
  is: '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
  says: creator() returns the creator address at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: creator-code
  code: '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
  is: empty
  says: the creator account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: creator-nonce
  nonce: '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
  is: 201
  says: the creator account has sent 201 transactions
  for:
  - evidence-3
- id: actus-src
  source: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  file: contracts/ActusEssendi.sol
  lines:
  - 92
  - 100
  has: creator != baseline().recoverCalldata(
  says: actusEssendi requires the recovered signer to equal creator, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: caller-src
  source: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  file: contracts/ActusEssendi.sol
  line: 99
  has: msg.sender != baseline().__ownerOf(tokenId)
  says: only the token's owner can send the transition
  for:
  - action
  - evidence-1
  - what
- id: state-src
  source: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  file: contracts/ActusEssendi.sol
  line: 102
  has: tokenState[tokenId] = 2;
  says: a passing call sets the token state to 2, the Actus Essendi state
  for:
  - evidence-1
  - what
- id: recover-src
  source: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  file: contracts/ERC721BaselineImplementation.sol
  line: 561
  has: return Utils.recoverCalldata(Utils.toEthSignedMessageHash(hash), signature);
  says: recoverCalldata hashes the digest with the EIP-191 prefix and recovers with ECDSA
  for:
  - evidence-2
  - what
- id: ecrecover-src
  source: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  file: contracts/Utils.sol
  lines:
  - 96
  - 110
  has: if iszero(returndatasize())
  says: recovery forwards all gas to ecrecover and reverts when it returns no data
  for:
  - evidence-2
  - what
- id: gas-src
  source: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  file: contracts/Utils.sol
  line: 98
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all remaining gas, not a fixed amount
  for:
  - notes
- id: no-set-creator
  selector: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: setCreator(address)
  absent: true
  says: the contract has no function to replace creator
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 signature check
  for:
  - notes
- id: no-1271-legacy
  selector: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 signature check
  for:
  - notes
- id: impl-slot
  storage: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000faf29f632d24c018fbb043ea21f1d6c28657108a'
  says: the EIP-1967 implementation slot holds the implementation
  for:
  - action
  - justification
  - upgradeable
- id: admin-slot
  storage: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - action
  - justification
  - upgradeable
- id: no-upgrade-proxy-1
  selector: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: no-upgrade-proxy-2
  selector: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: no-upgrade-impl-1
  selector: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: no-upgrade-impl-2
  selector: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall function
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: impl-write-src
  source: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  file: erc721baseline/contracts/ERC721Baseline.sol
  lines:
  - 31
  - 52
  has: implementation.value = ERC721BaselineImplementation;
  says: the implementation address is written in the proxy's constructor only
  for:
  - action
  - justification
  - upgradeable
- id: name-src
  source: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  file: contracts/ActusEssendi.sol
  line: 33
  has: contract ActusEssendi is ERC721Baseline {
  says: the verified source at this address declares contract ActusEssendi
  for:
  - name
- id: token-state
  call: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: tokenState(uint256)(uint8)
  args:
  - 0
  is: 1
  says: token 0 is in the Essence state at the block, so its transition is open
  for:
  - action
  - evidence-1
  - evidence-3
- id: total-supply
  call: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: totalSupply()(uint256)
  is: 10
  says: the collection has 10 tokens at the block
  for:
  - evidence-3
- id: owner
  call: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: owner()(address)
  is: '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
  says: owner() returns the creator address at the block
  for:
  - notes
- id: is-admin
  call: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: isAdmin(address)(bool)
  args:
  - '0xe1e01dc3e6527d2fef00164f4e938a39e6628b39'
  is: true
  says: isAdmin returns true for the creator at the block
  for:
  - notes
- id: auth-src
  source: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  file: contracts/ActusEssendi.sol
  line: 212
  has: return impl.isAdmin(impl.recoverCalldata(digest, signature));
  says: _isAuthorized compares the recovered signer with isAdmin
  for:
  - notes
- id: setadmin-src
  source: '0xfaf29f632d24c018fbb043ea21f1d6c28657108a'
  file: contracts/ERC721BaselineImplementation.sol
  lines:
  - 486
  - 489
  has: function setAdmin(address addr, bool add) external {
  says: setAdmin lets an admin add or remove admins directly
  for:
  - notes
- id: admin-paths-src
  source: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  file: contracts/ActusEssendi.sol
  lines:
  - 139
  - 177
  has: false == _isAuthorized(
  says: mint and updateActusEssendiUri authorize through _isAuthorized
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a delegation still recovers
  for:
  - justification
  - what
- id: actus-revert
  call: '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  fn: actusEssendi(uint256,bytes)
  args:
  - 0
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x8baa579f'
  says: a transition call with an empty signature reverts InvalidSignature at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bae27a89, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: ActusEssendi''s actusEssendi
    compares the recovered signer with the immutable creator 0xe1e01dc3 and only the token''s owner sends the call;
    if the creator''s account takes real code, recovery returns nothing and collectors lose the art transition.
    No upgrade, creator setter or ERC-1271 path; token 0 is in the Essence state at the block. Author and refuter
    agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: actusEssendi compares the recovered signer with the immutable creator and only the token owner sends it; the proxy has no upgrade or creator setter; the creator account has no code and token 0 is in the Essence state; collectors lose, so unfixed third-party fits; no other card covers this contract."
  claims: "550a19b289e19ced07303696736a6ec0b8eed4d18120af42e3da98d46cec701d"
related: []
---

## What happens

A token moves from its Essence art to the physical piece only when the owner submits a signature from the immutable creator address. If the creator's account takes real code, recovery returns nothing and the call reverts, so collectors cannot complete it; an EIP-7702 delegation keeps working.

## Evidence

- [The contract](https://etherscan.io/address/0xbae27a895fa6c53d3ec55d8df9a96953867d7fe0#code) compares the signer recovered for a token's transition with the fixed creator address and requires the token's owner as caller.
- [The implementation](https://etherscan.io/address/0xfaf29f632d24c018fbb043ea21f1d6c28657108a#code) recovers with ecrecover and reverts when it returns no data; the proxy has no upgrade or creator setter.
- [The creator account](https://etherscan.io/address/0xe1e01dc3e6527d2fef00164f4e938a39e6628b39) has no code at the block and has sent 201 transactions; token 0 is in the Essence state, so the transition is still open.

## Reviewer notes

### Mechanism

ActusEssendi is an EIP-1967 proxy whose own code holds the collection's signature functions; all other calls delegate to ERC721BaselineImplementation 0xfaf29f632d24c018fbb043ea21f1d6c28657108a. creator is an immutable set to msg.sender at deployment (0xe1e01dc3e6527d2fef00164f4e938a39e6628b39). actusEssendi(tokenId, signature) requires tokenState[tokenId] == 1, creator == recoverCalldata(keccak256(abi.encodePacked(address(this), tokenId)), signature) and msg.sender == __ownerOf(tokenId); on a pass it sets tokenState[tokenId] = 2. recoverCalldata in the implementation hashes the digest with the EIP-191 prefix, and Utils.recoverCalldata calls the ecrecover precompile with all remaining gas and reverts InvalidSignature() when the precompile returns no data. Under EIP-8151 an account with real code recovers nothing, so the call reverts; the token's owner sends the call and cannot make the creator's account vouch, and the creator cannot send it for a collector's token. creator is immutable and no function sets it; the implementation slot is written only in the proxy's constructor, the admin slot is empty, and neither address has an upgrade function. mint and updateActusEssendiUri compare the recovered signer with isAdmin (the owner or an admin), an admin set that setAdmin changes, so they are not the fixed key. At the block token 0 is in state 1 and the collection has 10 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: neither isValidSignature selector is in the implementation's code.
- Ruled out: A replaceable creator key: creator is immutable and the contract has no setCreator selector; the admin set that mint and updateActusEssendiUri check through isAdmin is separate, and an admin changes it with setAdmin.
- Ruled out: An upgrade: the EIP-1967 implementation slot holds the implementation, the admin slot is empty, and neither the proxy nor the implementation has upgradeTo or upgradeToAndCall; the slot is written only in the proxy's constructor.
- Ruled out: A fixed gas amount: recovery forwards all remaining gas, so the amended 5,900-gas price does not stop it.
- Ruled out: A closed path: token 0 is in the Essence state at the block (tokenState(0) = 1), so the transition is still open.
- Ruled out: A vouch: only the creator's own code can vouch, the token's owner sends the call, and the creator cannot send it for the collector's token, so the collector cannot make the creator's account vouch.
- Ruled out: Other signature paths: mint and updateActusEssendiUri recover to isAdmin (the owner or an admin), not to creator.
- Ruled out: Who loses: the token's owner loses the transition; the creator's key does not lose funds.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
