---
id: naffitilaunchpadsign721-852b97bc-fixed-signer
format: 2
title: Naffiti minting stops if its fixed voucher signer takes real code
status: candidate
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
- id: constructor
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 82
  has: SIGNER = _signer;
  says: the constructor sets SIGNER once
  for:
  - evidence-1
  - what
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
- id: sender
  source: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 99
  has: ') public payable whenNotPaused {'
  says: mint has no caller check, so the buyer sends the transaction that checks the signer's voucher
  for:
  - what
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
- id: no-1271
  selector: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: signer-getter
  call: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: SIGNER()(address)
  is: '0x662e91254ba80a0c6ad993cb42d0b8b5f4d44ec7'
  says: SIGNER is 0x662e9125
  for:
  - what
  - justification
- id: signer-code
  code: '0x662e91254ba80a0c6ad993cb42d0b8b5f4d44ec7'
  is: empty
  says: the signer account has no code at the block, so it signs today
  for:
  - action
- id: paused
  call: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: paused()(bool)
  is: false
  says: mint is not paused at the block
  for:
  - what
  - evidence-2
- id: total-supply
  call: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: totalSupply()(uint256)
  is: 5
  says: 5 tokens are minted at the block
  for:
  - evidence-2
- id: max-supply
  call: '0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3'
  fn: MAX_SUPPLY()(uint256)
  is: 50
  says: the supply cap is 50
  for:
  - evidence-2
sources:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This NFT collection mints only when a buyer's ticket signature recovers to its immutable SIGNER 0x662e9125, set once at deployment; mint is open at the block. If that signer account takes real code, recovery fails and mint reverts; buyers send mint and cannot make the signer vouch.

## Evidence

- [NaffitiLaunchPadSign721.sol](https://etherscan.io/address/0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3#code) sets immutable SIGNER once in its constructor and checks each mint ticket with ECDSA.recover against it.
- [The deployed code](https://etherscan.io/address/0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3#code) embeds that signer, has mint unpaused with 5 of 50 tokens minted, and has no signer setter and no ERC-1271 path.

## Reviewer notes

### Mechanism

One of the collections Naffiti's factory deployed, each with its own fixed signer. The constructor sets immutable SIGNER (line 82). mint (94-138) is public and payable with no caller check (99), decodes the MintTicket, builds its EIP-712 digest and requires ECDSA.recover(_signature) == SIGNER (101-120), else InvalidSignature. The owner can pause (setIsPaused, 150) and withdraw (158) but cannot replace SIGNER. Under the amended EIP-8151 the buyer sends mint, so the signer's account would have to vouch; nobody who loses can make it.

### Checks

- eth_getCode at block 26,438,999: 10,624 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x9c1dc5844997d7c5f0c319588708f40e424ad80e
- Sourcify for 0x852b97bc20e0fdad59402e94a8dacabafc3a3cc3: verified, name NaffitiLaunchPadSign721
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- Code read from the runtime code the scaffold read at the block: SIGNER 0x662e91254ba80a0c6ad993cb42d0b8b5f4d44ec7 is a PUSH32 constant; the mint, SIGNER and setIsPaused selectors are present, setSigner, isValidSignature and upgradeTo absent.
- Ruled out: ERC-1271: the source calls ECDSA.recover directly and no isValidSignature selector exists.
- Ruled out: a signer setter: SIGNER is immutable and assigned only in the constructor.

- Mint is open: paused() is false and totalSupply() 5 is below MAX_SUPPLY() 50; SIGNER 0x662e91254ba80a0c6ad993cb42d0b8b5f4d44ec7 has no code and nonce 0.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: named by the reader of lane reader-190 as a collection of the Naffiti factory with its own fixed signer; judgment written from the verified source and the code at the block.
