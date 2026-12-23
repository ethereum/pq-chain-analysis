---
id: kgears-ea3c9839-signer-upgrade-only
format: 2
title: KGears reward claims stop if the deployer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the deployer takes real code; claimants cannot make it vouch, and a new key needs
  an upgrade.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea3c9839e32ec34b8ec2f207369bd70bb016458d'
  name: KGears
  code: verified
  code_url: https://etherscan.io/address/0xd8ba11bccf554055b451c2b730e536e18f9361f0#code
  proxy_of: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x70d0161204051a26cc1bbe392a2af27a09ebb7d0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that trusts a replaceable key before the deployer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  line: 145
  has: address signer = ECDSAUpgradeable.recover(digest, signature);
  says: claimReward recovers the signer of the claim digest
  for:
  - evidence-1
  - what
- id: match
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  line: 149
  has: require(signer == DEPLOYER_ADDRESS, "Invalid Signature");
  says: claimReward reverts unless the recovered address is DEPLOYER_ADDRESS
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  line: 30
  has: address private constant DEPLOYER_ADDRESS = address(0x70d0161204051A26cc1BBe392a2Af27a09eBB7d0);
  says: the trusted key is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  lines:
  - 150
  - 151
  has: _mint(to, tokenId, claimAmount, new bytes(0));
  says: a valid claim mints the tokens to the address the claim names
  for:
  - what
- id: open-call
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  lines:
  - 133
  - 139
  has: ) public whenNotPaused {
  says: claimReward is public with no caller restriction besides the pause
  for:
  - justification
  - what
- id: lib
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: lib/operator-filter-registry/lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with a plain ecrecover
  for:
  - what
- id: upgrade-auth
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  lines:
  - 171
  - 175
  has: onlyOwner
  says: upgrades are authorized for the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-fn
  selector: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  fn: upgradeToAndCall(address,bytes)
  says: the running implementation has the UUPS upgrade function
  for:
  - action
  - evidence-2
- id: impl
  storage: '0xea3c9839e32ec34b8ec2f207369bd70bb016458d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d8ba11bccf554055b451c2b730e536e18f9361f0'
  says: the proxy runs implementation 0xd8ba11bc
  for:
  - action
- id: owner
  call: '0xea3c9839e32ec34b8ec2f207369bd70bb016458d'
  fn: owner()(address)
  is: '0x70d0161204051a26cc1bbe392a2af27a09ebb7d0'
  says: the owner is the deployer key itself
  for:
  - action
  - evidence-2
  - what
- id: key-eoa
  code: '0x70d0161204051a26cc1bbe392a2af27a09ebb7d0'
  is: empty
  says: the deployer account has no code at the block
  for:
  - evidence-2
- id: key-live
  nonce: '0x70d0161204051a26cc1bbe392a2af27a09ebb7d0'
  is: 93
  says: the deployer account has sent 93 transactions
  for:
  - notes
- id: paused
  call: '0xea3c9839e32ec34b8ec2f207369bd70bb016458d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so claimReward is open
  for:
  - what
- id: pause
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  lines:
  - 59
  - 61
  has: function pause() public onlyOwner {
  says: the owner can pause claims
  for:
  - evidence-2
- id: owner-mint
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  lines:
  - 67
  - 72
  has: onlyOwner
  says: the owner can mint to any account without a signature
  for:
  - evidence-2
- id: domain
  source: '0xd8ba11bccf554055b451c2b730e536e18f9361f0'
  file: src/KGears.sol
  lines:
  - 51
  - 53
  has: function setEIP712Domain(string memory name, string memory version) public onlyOwner {
  says: the owner can change the signing domain, which voids vouchers signed for the old one
  for:
  - notes
- id: initialized
  call: '0xea3c9839e32ec34b8ec2f207369bd70bb016458d'
  fn: initialize()
  from: '0x70d0161204051a26cc1bbe392a2af27a09ebb7d0'
  reverts_with: 'Initializable: contract is already initialized'
  says: the proxy is initialized and setup cannot run again
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea3c9839, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KGears proxy; PQ-17, INFORMATIONAL, unfixed: third-party. Claimants submit vouchers of a key
    that is a constant in the code and also the owner. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward compares ECDSA with a constant (line 149) and any claimant sends it; only the owner's UUPS upgrade replaces the constant."
  claims: "1bd506471d797efe48a91471842d0d10cb8c3768ba0f26aec77cbe065921dd45"
related: []
---

## What happens

KGears mints reward tokens to whoever a claim names, when the claim carries a signature of the deployer key written into its code. If that account takes real code, claims sent by users revert; they cannot make it vouch, and a new key needs the owner's upgrade. Claims are open at the block.

## Evidence

- [claimReward](https://etherscan.io/address/0xd8ba11bccf554055b451c2b730e536e18f9361f0#code) reverts unless the recovered address is the constant deployer key.
- The [deployer](https://etherscan.io/address/0x70d0161204051a26cc1bbe392a2af27a09ebb7d0) is also the owner, who can upgrade the code, pause claims or mint without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 (UUPS) proxy running KGears at 0xd8ba11bc. claimReward (lines 133-152) builds an EIP-712 digest of (to, tokenId, maxAmount), recovers it with OpenZeppelin's ECDSA library (a plain ecrecover with all gas forwarded, ECDSAUpgradeable line 152), and requires the result to equal DEPLOYER_ADDRESS, a constant (line 30); it then mints claimAmount of tokenId to `to`. It has no caller check, so a claimant (or anyone) sends it. Under EIP-8151 a deployer account with real code recovers to nothing, so the require fails. An EIP-7702 delegation keeps working. The claimant sends the transaction and loses the claim; the deployer's account would have to vouch, which needs its own code to run first in the claimant's transaction: unfixed third-party. Only an upgrade replaces the constant: _authorizeUpgrade (lines 171-175) is onlyOwner, and the owner at the block is the deployer itself, an account without code that has sent 93 transactions. The owner can also pause claimReward (whenNotPaused), change the EIP-712 domain (setEIP712Domain, which voids outstanding vouchers), and mint without a signature (mint, mintBatch, massAirdrop). The deployer could also relay a claim itself and vouch in it; claimants have no such way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a deployer with code: claimReward uses ECDSAUpgradeable.recover, a plain ecrecover, and asks no account.
- Ruled out: A setter for the key: DEPLOYER_ADDRESS is a constant in the implementation; only an upgrade by the owner replaces it.
- Ruled out: An unused implementation: this address is the proxy, it is initialized (initialize reverts as already initialized) and points at 0xd8ba11bc.
- Ruled out: A path closed for good: claimReward is not paused at the block.
- Ruled out: A signature checked later after others relied on it (PQ-15): the owner, who holds the key, can pause claims or change the signing domain without migrating, so migrating adds nothing.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover with the gas left.
- Ruled out: Use of the signed path: the dossier has no use data and logs were not read; activity stays empty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
