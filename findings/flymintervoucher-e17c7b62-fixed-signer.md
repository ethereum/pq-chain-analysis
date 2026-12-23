---
id: flymintervoucher-e17c7b62-fixed-signer
format: 2
title: FLY claims stop if the voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims need the immutable signer's voucher; if that account takes real code, ECDSA recovery fails
  and claim reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  name: FLYMinterVoucher
  code: verified
  code_url: https://etherscan.io/address/0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new minter with a new signer, before the signer migrates.
evidence_level: source
checks:
- id: signer-getter
  call: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  fn: signer()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: signer is 0xc90a5663
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
- id: immutable
  source: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 30
  has: address public immutable signer;
  says: signer is immutable
  for:
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 46
  has: signer = _signer;
  says: the constructor sets signer once
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 66
  has: require(dg.recover(sig) == signer, "Invalid signature");
  says: claim recovers the voucher with ECDSA and compares it with signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  file: project:/contracts/FLYMinterVoucher.sol
  lines:
  - 51
  - 59
  has: function claim(
  says: claim is the voucher-gated entry point
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  fn: paused()(bool)
  is: false
  says: claim is not paused at the block
  for:
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-2
- id: no-setter
  selector: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da'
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
- who: r-e17c7b62, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified FLYMinterVoucher 0xe17c7b62, not a proxy and not upgradeable. signer is immutable 0xc90a5663,
    set once in the constructor (line 46) with no setter; claim (51-70) requires pilot.xboxIdOf(msg.sender) != 0,
    computes the digest, rejects a used digest, and requires dg.recover(sig) == signer (66); no ERC-1271 selector.
    paused() is false at the block; owner() is the same 0xc90a5663 (EOA, nonce 78, no code) and can pause, set emission
    or seed cumulative hours but cannot replace signer. The contract holds 0 ETH. PQ-17 INFORMATIONAL migration
    notice, unfixed: third-party: players submit vouchers, the signer is fixed in code, and players cannot make
    it vouch. Impact liveness: every claim reverts. Refuter r-e17c7b62 agreed with no objection; no correction.
    Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm immutable signer 0xc90a5663, ECDSA-only claim check, unpaused path, no setter or ERC-1271; PQ-17 unfixed third-party fits."
  claims: "a0ece01490be5cd0c92675b98d3cd4fe532202d02aa8044bd8710a22bac00ef9"
related: []
---

## What happens

FLYMinterVoucher.claim mints FLY only when the voucher signature recovers to immutable signer 0xc90a5663, set once in the constructor. If that signer takes real code, recovery returns nothing and every claim reverts; players submit vouchers and cannot make the signer vouch. Claim is unpaused.

## Evidence

- [FLYMinterVoucher.sol](https://etherscan.io/address/0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da#code) sets immutable signer once in its constructor and checks each claim voucher with ECDSA.recover against it.
- [The contract](https://etherscan.io/address/0xe17c7b62d7fcf8af1b3dfd8721c9759fcdfbb5da#code) holds no funds and is not paused; the signer is an EOA and no setter or ERC-1271 path exists.

## Reviewer notes

### Mechanism

The constructor sets immutable signer (FLYMinterVoucher.sol 46) and has no setter. claim (51-70) requires pilot.xboxIdOf(msg.sender) != 0, computes the digest, rejects a used digest, and requires dg.recover(sig) == signer (66); _processClaim then calls fly.mint. There is no ERC-1271 selector and no proxy. At the block paused() is false, owner() is 0xc90a5663 (same as signer, EOA nonce 78, no code) and can pause, set emission or seed cumulative hours but cannot replace signer; the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source calls ECDSA.recover directly and no isValidSignature selector exists.
- Ruled out: A signer setter: signer is immutable and assigned only in the constructor (line 46); setSigner(address) is absent.
- Ruled out: A closed path: paused() is false and the claim function is callable; the owner can pause but cannot replace signer.
- Ruled out: Locked funds: the contract holds no ETH or priced tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
