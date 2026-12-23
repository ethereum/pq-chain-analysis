---
id: runechestsbt-e8068ba9-fixed-signer
format: 2
title: Rune Chest SBT stops new mints if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints and claims stop if the fixed signer's account takes real code; nothing here can replace the
  signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  name: RuneChestSBT
  code: verified
  code_url: https://etherscan.io/address/0xe8068ba9dce643af5b2963c4f62ab4a546e8706d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x874e3dd49ba9ac895f38812f510a148436bb4421'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Do not move the signer key''s account to real code while mints or claims are open: nothing here can replace
  the key.'
evidence_level: source
checks:
- id: ctor
  source: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  file: contracts/RuneChestSBT.sol
  line: 28
  has: signer = _signer;
  says: the constructor assigns the signer
  for:
  - justification
  - what
- id: check-mint
  source: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  file: contracts/RuneChestSBT.sol
  line: 48
  has: require(_msgHash.recover(_signature) == signer, "Invalid signer!");
  says: mint accepts a voucher only if its recovered address equals the signer
  for:
  - evidence-1
  - what
- id: check-claim
  source: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  file: contracts/RuneChestSBT.sol
  line: 70
  has: require(_msgHash.recover(_signature) == signer, "Invalid signer!");
  says: claim accepts a voucher only if its recovered address equals the signer
  for:
  - evidence-1
  - what
- id: mint-entry
  source: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  file: contracts/RuneChestSBT.sol
  lines:
  - 36
  - 40
  has: function mint( uint256 _salt, bytes32 _msgHash, bytes memory _signature ) external {
  says: mint is a public entry point that the holder of a voucher calls directly
  for:
  - what
- id: mint-sender
  source: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  file: contracts/RuneChestSBT.sol
  line: 44
  has: keccak256(abi.encodePacked(msg.sender, _salt));
  says: the voucher's hash binds the address that sends the transaction
  for:
  - what
- id: setter
  source: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  file: contracts/RuneChestSBT.sol
  lines:
  - 85
  - 86
  has: function setBaseUri(string memory _newBaseUri) public onlyOwner { baseURI = _newBaseUri;
  says: the owner's only setter changes the base URI, not the signer
  for:
  - what
- id: no-setter
  selector: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the code
  for:
  - action
  - justification
  - what
- id: no-rotate
  selector: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  fn: updateSigner(address)
  absent: true
  says: no updateSigner function in the code
  for:
  - action
  - what
- id: no-upgrade
  selector: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function in the code, so the code cannot be replaced
  for:
  - action
  - what
- id: signer-value
  call: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  fn: signer()(address)
  is: '0x60676eb6a621c154fc8d9660219a8bd5062c1925'
  says: the signer at the block is this account
  for:
  - evidence-2
- id: signer-code
  code: '0x60676eb6a621c154fc8d9660219a8bd5062c1925'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-value
  call: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  fn: owner()(address)
  is: '0x874e3dd49ba9ac895f38812f510a148436bb4421'
  says: the owner at the block is this account
  for:
  - notes
- id: total
  call: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  fn: totalSupply()(uint256)
  is: 13
  says: 13 tokens are minted at the block
  for:
  - evidence-1
- id: max
  call: '0xe8068ba9dce643af5b2963c4f62ab4a546e8706d'
  fn: maxSupply()(uint256)
  is: 100
  says: the cap is 100 tokens
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code recovers only if it vouches in the same transaction; EIP-7702 still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e8068ba9, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RuneChestSBT (verified, not a proxy): mint and claim accept only ECDSA vouchers recovering to signer,
    set only in the constructor (no setter, no updateSigner, no upgrade, no ERC-1271); the owner''s only setter
    changes baseURI. Users submit the vouchers and cannot make the signer vouch, so unfixed: third-party, whose
    users, impact liveness. Signer account no code at block; 13 of 100 minted, path open. Refuter agreed with no
    blocking objection.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: mint and claim accept only an ECDSA voucher recovering to the constructor-set signer; users submit the vouchers and cannot make the key vouch."
  claims: "10f87958c928b16b5825284830424f0c7c9dd43cc11b5fc6c001af255c2995c1"
related: []
---

## What happens

Mints and claims accept only vouchers from the deployment-time signer. No function resets the signer; the owner's setter changes baseURI. If the signer takes real code, its vouchers stop; an EIP-7702 delegation still works. Users who send vouchers lose the mint; warming the signer does not help.

## Evidence

- [Contract](https://etherscan.io/address/0xe8068ba9dce643af5b2963c4f62ab4a546e8706d#code): 13 of 100 tokens are minted at the block; mint and claim compare the recovered signer with the stored one.
- [Signer account](https://etherscan.io/address/0x60676eb6a621c154fc8d9660219a8bd5062c1925) has no code at the block, so its vouchers pass today.
- [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) sets the rule for accounts with real code.

## Reviewer notes

### Mechanism

mint(uint256,bytes32,bytes) (lines 36-56) requires supply below maxSupply (41) and one mint per caller (42), and that the message hash is the signed hash of keccak(msg.sender, salt) (44-47). It then requires the ECDSA recovery of the signature to equal signer (48) and mints. claim (58-79) does the same with msg.sender, id and salt (66-70), burns the token and refuses a reused signature (71). signer is public storage that only the constructor assigns (14, 28). setBaseUri (85-87) is the owner's only setter and writes baseURI. The contract is not a proxy, and its runtime answers to the same 23 functions the source defines; none of them sets signer. Under the amended EIP-8151 recovery returns an address with real code only when that account's own code vouches in the same transaction; an EIP-7702 delegation keeps recovering. The signer has no code at the block, so its vouchers pass today. If it takes real code, mints and claims that need its vouchers fail. A user's mint call does not run the signer's code, so no vouch comes with it, and the users who hold the vouchers are the ones who lose. At the block 13 of 100 tokens are minted, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter or an upgrade: none. The runtime answers to the 23 functions the source defines (read at the block, not a registry check); setSigner, updateSigner and upgradeTo are absent (selector checks).
- Ruled out: a zero signer: signer() is nonzero at the block, so an empty recovery never matches it.
- Ruled out: the owner: its only setter changes baseURI (lines 85-87); it cannot replace the signer.
- Ruled out: a signer with real code today: none, the signer has no code at the block.
- Ruled out: a closed path: 13 of 100 tokens are minted at the block, so mint and claim are open.
- Ruled out: a warm signer: a warm address changes only the gas of recovery, not the result for an account with real code (EIP text).
- Ruled out: copies: the row lists none in use; this card is about this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
