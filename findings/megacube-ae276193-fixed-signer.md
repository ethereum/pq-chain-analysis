---
id: megacube-ae276193-fixed-signer
format: 2
title: Megacube reward claims stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only if the fixed signer's account takes real code; claimants cannot make it vouch and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  name: Megacube
  code: verified
  code_url: https://etherscan.io/address/0xae27619308aa2f5af83e04f061e46b4ac895f25e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79f70d99cd54240fe9032ef8b4e3ada95ebba018'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a replacement contract with a replaceable signer before the owner's account takes real code.
evidence_level: source
checks:
- id: code
  code: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  is: contract
  bytes: 5227
  says: the address runs 5,227 bytes of contract code at the block
  for:
  - notes
- id: owner-decl
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 12
  has: address public owner;
  says: owner is a public state variable
  for:
  - evidence-2
  - what
- id: constructor
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  lines:
  - 13
  - 15
  has: owner = msg.sender;
  says: the constructor sets owner to the deployer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-setter
  selector: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no transferOwnership selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-setowner
  selector: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  fn: setOwner(address)
  absent: true
  says: the runtime code has no setOwner selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-renounce
  selector: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  fn: renounceOwnership()
  absent: true
  says: the runtime code has no renounceOwnership selector
  for:
  - evidence-2
  - what
- id: owner
  call: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  fn: owner()(address)
  is: '0x79f70d99cd54240fe9032ef8b4e3ada95ebba018'
  says: owner is 0x79f7...Ba018 at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x79f70d99cd54240fe9032ef8b4e3ada95ebba018'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x79f70d99cd54240fe9032ef8b4e3ada95ebba018'
  is: 162
  says: the owner account has sent 162 transactions
  for:
  - notes
- id: getrewards
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  lines:
  - 17
  - 20
  has: function getRewards(
  says: getRewards takes a reward voucher and requires its signature to verify
  for:
  - evidence-1
  - what
- id: require
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 20
  has: require(verify(rewardId, signer, sender,id,amount,collection,signature),"Wrong signature");
  says: getRewards reverts Wrong signature when verify fails
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: hash
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 54
  has: return keccak256(abi.encodePacked(rewardId, signer, sender,id,amount,collection));
  says: the signed message covers the reward, signer, sender, id, amount and collection
  for:
  - what
- id: caller
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 22
  has: require(sender == msg.sender , "You are not the owner");
  says: the caller must be the sender named in the voucher
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: pay721
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 25
  has: contractAddress.safeTransferFrom(signer, msg.sender, id);
  says: an ERC-721 reward goes from the signer address to the caller
  for:
  - evidence-1
  - what
  - whose
- id: pay1155
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 32
  has: contractAddress.safeTransferFrom(signer,msg.sender, id ,amount,"");
  says: an ERC-1155 reward goes from the signer address to the caller
  for:
  - evidence-1
  - what
  - whose
- id: pay20
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 39
  has: contractAddress.transferFrom(signer,msg.sender,amount);
  says: an ERC-20 reward goes from the signer address to the caller
  for:
  - evidence-1
  - what
  - whose
- id: verify
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 78
  has: return recoverSigner(ethSignedMessageHash, signature) == owner;
  says: verify requires the recovered address to equal owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  file: Megacube.sol
  line: 87
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recovery calls ecrecover with all remaining gas
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: verify-false
  call: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  fn: verify(string,address,address,uint256,uint256,address,bytes)(bool)
  args:
  - r
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - 1
  - 1
  - '0x00000000000000000000000000000000000000cc'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: false
  says: a signature that recovers no address makes verify return false
  for:
  - what
- id: revert
  call: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  fn: getRewards(string,address,address,uint256,uint256,address,uint256,bytes)(bool)
  args:
  - r
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - 1
  - 1
  - '0x00000000000000000000000000000000000000cc'
  - 20
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: Wrong signature
  says: a claim whose signature recovers no address reverts Wrong signature
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP returns empty output for real code, keeps EIP-7702 delegations, and lets only the account's
    own code vouch
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: impl-slot
  storage: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall selector
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae27619308aa2f5af83e04f061e46b4ac895f25e'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae276193, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Megacube.getRewards pays a reward when a voucher recovers to the owner, set once in the constructor
    with no setter or upgrade. INFORMATIONAL PQ-17 fixed-signer: only an owner account that takes real code stops
    claims (liveness); claimants send the voucher and cannot make the owner''s key vouch, so unfixed: third-party.
    Fix: deploy a replacement with a replaceable signer before the owner''s account takes real code. Author and
    refuter agree; no correction needed.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: getRewards pays on the fixed owner's ECDSA signature; owner is set only in the constructor with no setter or upgrade, and claimants who send the call cannot make the owner's key vouch."
  claims: "9cd3810a596bdea2ae26592dcc51a98b8c0b46c7081d658a9638a3e522284bb2"
related: []
---

## What happens

Megacube sends a reward to the caller presenting the owner's signature. The owner is fixed at deployment and cannot be replaced. If the owner's account takes real code, recovery fails and claims stop; an EIP-7702 delegation works. Claimants send it; the owner cannot vouch; warming only changes gas.

## Evidence

- [Megacube source](https://etherscan.io/address/0xae27619308aa2f5af83e04f061e46b4ac895f25e#code): getRewards requires verify, which compares ecrecover's result with owner (lines 68-88), and transfers ERC-20, ERC-721 or ERC-1155 tokens to the caller (lines 17-43).
- [Megacube source](https://etherscan.io/address/0xae27619308aa2f5af83e04f061e46b4ac895f25e#code): the constructor sets owner once (lines 13-15) and no function writes it; the runtime code has no transferOwnership or setOwner selector.
- [Megacube source](https://etherscan.io/address/0xae27619308aa2f5af83e04f061e46b4ac895f25e#code): getRewards requires sender == msg.sender (line 22), so the claimant sends the call; ecrecover gets all the gas (line 87), so warming only changes its cost.

## Reviewer notes

### Mechanism

Megacube is a verified contract with 5,227 bytes of code, no proxy and no DELEGATECALL. getRewards (Megacube.sol lines 17-46) requires verify(...) (line 20), an unused rewardId (line 21) and sender == msg.sender (line 22), then transfers an ERC-721, ERC-1155 or ERC-20 reward from the signed signer address to msg.sender (lines 23-43). verify (lines 68-79) hashes rewardId, signer, sender, id, amount and collection (lines 48-66) and returns recoverSigner(...) == owner (line 78); recoverSigner calls ecrecover with all remaining gas (line 87). owner is assigned only in the constructor (line 14). At block 26,438,999 owner() is 0x79f7...Ba018, an account with no code and nonce 162. Under EIP-8151 ecrecover returns empty output for real code (an EIP-7702 delegation still recovers), so recoverSigner returns address(0), verify returns false and line 20 reverts Wrong signature. The voucher's sender is the caller (line 22) and getRewards calls only the collection token, never the owner; the claimant cannot make the owner's account vouch, and warming changes only the cost. Claimants lose the reward: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify compares recoverSigner's result with owner (line 78); recoverSigner calls ecrecover directly (line 87); no ERC-1271 or legacy selector in the code.
- Ruled out: a function that replaces owner: owner is assigned only in the constructor (line 14); the runtime selectors are the seven source functions; no DELEGATECALL, implementation slot 0.
- Ruled out: the path closed for good: owner is a live account (nonce 162, no code); redeemedReward is keyed by rewardId, so the owner can still sign a voucher for a new rewardId.
- Ruled out: a direct path without the owner's signature: getRewards is the only function that transfers tokens and it requires verify (line 20).
- Ruled out: the signer can send the checking transaction itself: getRewards requires sender == msg.sender (line 22) and pays msg.sender; a user's voucher names the user, so the owner cannot submit it.
- Ruled out: a vouch: only the owner's account code can write the vouch slot and it must run in the same transaction; getRewards calls only the collection token, never the owner.
- Ruled out: warming: ecrecover gets all remaining gas (line 87); a warm recovery costs today's price, so warming changes only the cost, not the empty result for real code.
- Ruled out: a fixed gas amount: ecrecover gets all remaining gas (line 87), so nothing fails at activation without a migration.
- Ruled out: a signature checked later: the voucher is checked in the same call that transfers the reward.
- Ruled out: copies: one (copies 1), this deployed contract; it holds 0 ETH, and reward tokens move from the signer address to the claimant.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
