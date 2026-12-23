---
id: naffitilaunchpadsign721-deff4219-fixed-signer
format: 2
title: Naffiti minting stops if its fixed voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting needs the immutable signer's voucher; if that account takes real code, ECDSA recovery fails
  and mint reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  name: NaffitiLaunchPadSign721
  code: verified
  code_url: https://etherscan.io/address/0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9854f4dc309767b7cf37cdb9976638685c9a2814'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new launchpad with a new signer, before the signer
  migrates.
evidence_level: source
checks:
- id: signer-getter
  call: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  fn: SIGNER()(address)
  is: '0x00166b9e396e7e4b38d3e9fdce7cc7997dd5dc42'
  says: SIGNER is 0x00166b9e
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x00166b9e396e7e4b38d3e9fdce7cc7997dd5dc42'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: immutable
  source: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 32
  has: address public immutable SIGNER;
  says: SIGNER is immutable
  for:
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  file: contracts/NaffitiLaunchPadSign721.sol
  line: 82
  has: SIGNER = _signer;
  says: the constructor sets SIGNER once
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  file: contracts/NaffitiLaunchPadSign721.sol
  lines:
  - 101
  - 120
  has: ECDSA.recover(
  says: mint recovers the voucher with ECDSA and compares it with SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  file: contracts/NaffitiLaunchPadSign721.sol
  lines:
  - 94
  - 99
  has: function mint(
  says: mint is the voucher-gated entry point
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  fn: paused()(bool)
  is: false
  says: mint is not paused at the block
  for:
  - evidence-2
  - what
- id: total-supply
  call: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  fn: totalSupply()(uint256)
  is: 5
  says: 5 tokens are minted at the block
  for:
  - evidence-2
- id: max-supply
  call: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  fn: MAX_SUPPLY()(uint256)
  is: 500
  says: the supply cap is 500
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-2
- id: no-setter
  selector: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - upgradeable
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-deff4219, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified NaffitiLaunchPadSign721 0xdeff4219, not a proxy and not upgradeable. SIGNER is immutable
    0x00166b9e, set once in the constructor (line 82) with no setter; mint (94-138) builds the EIP-712 ticket digest
    and requires ECDSA.recover(_signature) == SIGNER, reverting InvalidSignature otherwise (101-120); no ERC-1271
    selector. At the block paused() is false, totalSupply() is 5, MAX_SUPPLY() is 500, so mint is open; owner 0x9854f4dc
    can only pause or change metadata, not replace SIGNER. The contract holds 0 ETH; SIGNER is an EOA with nonce
    0 and no code. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: buyers submit vouchers, the signer
    is fixed in code, and buyers cannot make it vouch. Impact liveness: mint reverts for every buyer. Refuter r-deff4219
    agreed with no objection; no correction. Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm immutable SIGNER 0x00166b9e, ECDSA-only mint check, open unpaused sale with 5/500 minted, no setter or ERC-1271; PQ-17 unfixed third-party fits."
  claims: "f54c82457d0b66c161ecff6c7f20f4757c8328dad8ac967046af7383a7dbe05f"
related: []
---

## What happens

NaffitiLaunchPadSign721 mints NFTs only when the voucher signature recovers to immutable SIGNER 0x00166b9e, set once in the constructor. If that signer takes real code, recovery returns nothing and mint reverts; buyers submit vouchers and cannot make the signer vouch. Mint is open at the block.

## Evidence

- [NaffitiLaunchPadSign721.sol](https://etherscan.io/address/0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07#code) sets immutable SIGNER once in its constructor and checks each mint ticket with ECDSA.recover against it.
- [The contract](https://etherscan.io/address/0xdeff42194f6e0c7a53f168d6dbc0652e9f5a1d07#code) has mint unpaused with 5 of 500 tokens minted; it holds no ETH, and no setter or ERC-1271 path exists.

## Reviewer notes

### Mechanism

The constructor sets immutable SIGNER (NaffitiLaunchPadSign721.sol 82) and has no setter. mint (94-138) decodes the MintTicket payload, builds its EIP-712 digest and requires ECDSA.recover(_signature) == SIGNER, reverting InvalidSignature otherwise (101-120); it is whenNotPaused (99). There is no ERC-1271 selector and no proxy. At the block paused() is false, totalSupply() is 5, MAX_SUPPLY() is 500, owner() is 0x9854f4dc (EOA, nonce 0) and can only pause or change metadata; the contract holds 0 ETH. SIGNER 0x00166b9e is an EOA with nonce 0 and no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source calls ECDSA.recover directly and no isValidSignature selector exists.
- Ruled out: A signer setter: SIGNER is immutable and assigned only in the constructor (line 82); setSigner(address) is absent.
- Ruled out: A closed path: paused() is false, totalSupply 5 is below MAX_SUPPLY 500, and the owner can only pause, not replace the signer.
- Ruled out: Locked funds: the contract holds no ETH or priced tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
