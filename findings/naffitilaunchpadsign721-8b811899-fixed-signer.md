---
id: naffitilaunchpadsign721-8b811899-fixed-signer
format: 2
title: Naffiti minting stops if its fixed voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting needs the immutable signer's voucher; if that account takes real code, ECDSA recovery fails and mint reverts.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x8b811899ce0f5506f3abcb63f1caab23874edd52"
  name: "NaffitiLaunchPadSign721"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b811899ce0f5506f3abcb63f1caab23874edd52#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfcce2f719d5e603ea367947b3f66877fd3cd285d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new collection with a new signer, before the signer
  migrates.
evidence_level: source
checks:
- id: immutable
  source: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 32
  has: address public immutable SIGNER;
  says: SIGNER is immutable
  for:
  - evidence-1
  - justification
  - what
  - action
  - notes
- id: constructor
  source: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 82
  has: SIGNER = _signer;
  says: the constructor sets SIGNER once
  for:
  - evidence-1
  - what
  - notes
- id: recover
  source: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  file: contracts/NaffitiLaunchPadSign721.sol
  lines:
  - 101
  - 120
  has: ECDSA.recover(
  says: mint recovers the ticket signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: compare
  source: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 119
  has: ') != SIGNER'
  says: the recovered address must equal SIGNER, else mint reverts
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: sender
  source: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 99
  has: ') public payable whenNotPaused {'
  says: mint is public and payable, so the buyer sends the call that checks the signer's voucher
  for:
  - what
  - justification
  - notes
- id: signer-in-code
  bytecode: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  has: 'd00492351385fcdc670f49a68da531b8e14543f7'
  says: the runtime code embeds the immutable SIGNER 0xd0049235
  for:
  - evidence-2
  - what
- id: mint-selector
  selector: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  fn: mint(uint256,bytes,bytes,bytes)
  says: the deployed code has mint
  for:
  - evidence-2
- id: no-setter
  selector: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
  - evidence-2
  - notes
- id: no-1271
  selector: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
  - notes
- id: signer-getter
  call: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  fn: SIGNER()(address)
  is: '0xd00492351385fcdc670f49a68da531b8e14543f7'
  says: SIGNER is 0xd0049235
  for:
  - what
  - justification
  - notes
- id: signer-code
  code: '0xd00492351385fcdc670f49a68da531b8e14543f7'
  is: empty
  says: the signer account has no code at the block, so ECDSA recovery works today
  for:
  - action
  - notes
- id: signer-nonce
  nonce: '0xd00492351385fcdc670f49a68da531b8e14543f7'
  is: 0
  says: the signer has sent no transaction at the block
  for:
  - notes
- id: pause
  source: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 150
  has: function setIsPaused(bool status) public onlyOwner
  says: only the owner can pause minting
  for:
  - notes
- id: withdraw
  source: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 158
  has: function withdraw() public onlyOwner
  says: only the owner can withdraw the contract's ETH
  for:
  - what
  - notes
- id: paused
  call: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  fn: paused()(bool)
  is: false
  says: mint is not paused at the block
  for:
  - what
  - evidence-2
  - notes
- id: total-supply
  call: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  fn: totalSupply()(uint256)
  is: 5
  says: 5 tokens are minted at the block
  for:
  - evidence-2
  - notes
- id: max-supply
  call: '0x8b811899ce0f5506f3abcb63f1caab23874edd52'
  fn: MAX_SUPPLY()(uint256)
  is: 8
  says: the supply cap is 8
  for:
  - evidence-2
  - notes
sources:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29b08-f6f4-7009-8415-6f27ebc5f130, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The immutable SIGNER is recovered with ECDSA in mint, which buyers send; the signer's code cannot run first in the buyer's transaction, so no-vouch holds. All checks re-run at the block."
  claims: "a51c354f04713c7e9b75df1bd38912e4133dad278083b9eb36463af6ab58e07c"
- who: "skylenet:T-01a29b08-f6f4-7009-8415-6f27ebc5f130, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit the immutable signer's voucher and lose the mint; the signer does not lose, so third-party holds under PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "d8868617e3b214949d4ada35de3eb396e4ae9c8e67f97f910c5ed2bb7be412f9"
related: []
---

## What happens

Minting needs a ticket signature that recovers to the immutable SIGNER 0xd0049235, and mint is open at the block. If the signer takes real code, recovery fails and mint reverts: buyers submit the signer's voucher and lose the mint; the signer does not lose, and buyers cannot make it vouch.

## Evidence

- [NaffitiLaunchPadSign721.sol](https://etherscan.io/address/0x8b811899ce0f5506f3abcb63f1caab23874edd52#code) sets immutable SIGNER once in its constructor and checks each mint ticket with ECDSA.recover against it.
- [The deployed code](https://etherscan.io/address/0x8b811899ce0f5506f3abcb63f1caab23874edd52#code) embeds that signer, has mint unpaused with 5 of 8 tokens minted, and has no signer setter and no ERC-1271 path.

## Reviewer notes

### Mechanism

The constructor sets immutable SIGNER (line 82). mint (94-138) is public and payable (99), decodes the MintTicket, builds its EIP-712 digest and requires ECDSA.recover(_signature) == SIGNER (101-120), else InvalidSignature. The owner can pause (setIsPaused, 150) and withdraw (158) but cannot replace SIGNER. Buyers submit the signer's voucher and lose the mint if the signer takes real code; the signer does not lose, and buyers cannot make it vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The signer has no code and nonce 0 at the block.
- Ruled out: ERC-1271: the source calls ECDSA.recover directly and no isValidSignature selector exists.
- Ruled out: a signer setter: SIGNER is immutable and assigned only in the constructor.
- Mint is open: paused() is false and totalSupply() 5 is below MAX_SUPPLY() 8.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: named by the reader of lane reader-190 as a collection of the Naffiti factory with its own fixed signer; judgment written from the verified source and the code at the block.
