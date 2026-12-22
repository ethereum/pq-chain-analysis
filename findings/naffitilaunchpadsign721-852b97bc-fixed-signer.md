---
id: naffitilaunchpadsign721-852b97bc-fixed-signer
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
  address: "0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3"
  name: "NaffitiLaunchPadSign721"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9c1dc5844997d7c5f0c319588708f40e424ad80e"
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
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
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
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 82
  has: SIGNER = _signer;
  says: the constructor sets SIGNER once
  for:
  - evidence-1
  - what
  - notes
- id: recover
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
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
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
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
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 99
  has: ') public payable whenNotPaused {'
  says: mint is public and payable, so the buyer sends the call that checks the signer's voucher
  for:
  - what
  - justification
  - notes
- id: signer-in-code
  bytecode: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  has: '662e91254ba80a0c6ad993cb42d0b8b5f4d44ec7'
  says: the runtime code embeds the immutable SIGNER 0x662e9125
  for:
  - evidence-2
  - what
- id: mint-selector
  selector: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: mint(uint256,bytes,bytes,bytes)
  says: the deployed code has mint
  for:
  - evidence-2
- id: no-setter
  selector: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
  - evidence-2
  - notes
- id: no-1271
  selector: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
  - notes
- id: signer-getter
  call: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: SIGNER()(address)
  is: '0x662e91254ba80a0c6ad993cb42d0b8b5f4d44ec7'
  says: SIGNER is 0x662e9125
  for:
  - what
  - justification
  - notes
- id: signer-code
  code: '0x662e91254ba80a0c6ad993cb42d0b8b5f4d44ec7'
  is: empty
  says: the signer account has no code at the block, so ECDSA recovery works today
  for:
  - action
  - notes
- id: signer-nonce
  nonce: '0x662e91254ba80a0c6ad993cb42d0b8b5f4d44ec7'
  is: 0
  says: the signer has sent no transaction at the block
  for:
  - notes
- id: pause
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 150
  has: function setIsPaused(bool status) public onlyOwner
  says: only the owner can pause minting
  for:
  - notes
- id: withdraw
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 158
  has: function withdraw() public onlyOwner
  says: only the owner can withdraw the contract's ETH
  for:
  - what
  - notes
- id: paused
  call: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: paused()(bool)
  is: false
  says: mint is not paused at the block
  for:
  - what
  - evidence-2
  - notes
- id: total-supply
  call: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: totalSupply()(uint256)
  is: 5
  says: 5 tokens are minted at the block
  for:
  - evidence-2
  - notes
- id: max-supply
  call: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: MAX_SUPPLY()(uint256)
  is: 50
  says: the supply cap is 50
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
  claims: "5d571ccf7595e30253a2c4161e8568e4eca87c73a13a686c52c10f837fe7a022"
- who: "skylenet:T-01a29b08-f6f4-7009-8415-6f27ebc5f130, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit the immutable signer's voucher and lose the mint; the signer does not lose, so third-party holds under PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "a83f4556d7ee43fbe57d89e2cf9b3f79682d4042280b88fdbb50d23995315a84"
related: []
---

## What happens

Minting needs a ticket signature that recovers to the immutable SIGNER 0x662e9125, and mint is open at the block. If the signer takes real code, recovery fails and mint reverts: buyers submit the signer's voucher and lose the mint; the signer does not lose, and buyers cannot make it vouch.

## Evidence

- [NaffitiLaunchPadSign721.sol](https://etherscan.io/address/0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3#code) sets immutable SIGNER once in its constructor and checks each mint ticket with ECDSA.recover against it.
- [The deployed code](https://etherscan.io/address/0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3#code) embeds that signer, has mint unpaused with 5 of 50 tokens minted, and has no signer setter and no ERC-1271 path.

## Reviewer notes

### Mechanism

The constructor sets immutable SIGNER (line 82). mint (94-138) is public and payable (99), decodes the MintTicket, builds its EIP-712 digest and requires ECDSA.recover(_signature) == SIGNER (101-120), else InvalidSignature. The owner can pause (setIsPaused, 150) and withdraw (158) but cannot replace SIGNER. Buyers submit the signer's voucher and lose the mint if the signer takes real code; the signer does not lose, and buyers cannot make it vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The signer has no code and nonce 0 at the block.
- Ruled out: ERC-1271: the source calls ECDSA.recover directly and no isValidSignature selector exists.
- Ruled out: a signer setter: SIGNER is immutable and assigned only in the constructor.
- Mint is open: paused() is false and totalSupply() 5 is below MAX_SUPPLY() 50.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: named by the reader of lane reader-190 as a collection of the Naffiti factory with its own fixed signer; judgment written from the verified source and the code at the block.
