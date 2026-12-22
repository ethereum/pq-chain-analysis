---
id: contract-b59ffa67-rotate-signer-before-migrating
format: 2
title: Relay wallet's controller must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the controller moves to real code; the controller can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb59ffa679380b65bc2c1fdf690db7aa214c884bf'
  code: bytecode
  code_url: https://etherscan.io/address/0xb59ffa679380b65bc2c1fdf690db7aa214c884bf#code
  copies: 2345
  family: cb2d74565688c402b02ffeac19d8170d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setController with a new key from the controller before moving the controller's account to real code.
evidence_level: bytecode
checks:
- id: claimed
  bytecode: '0xb59ffa679380b65bc2c1fdf690db7aa214c884bf'
  has: 6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168473ffffffffffffffffffffffffffffffffffffffff16141515
  says: the signer field of a relayed transaction is compared with the controller in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: recovered
  bytecode: '0xb59ffa679380b65bc2c1fdf690db7aa214c884bf'
  has: 8373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the address recovered by ecrecover is compared with that signer field
  for:
  - evidence-1
  - justification
  - what
- id: exec
  selector: '0xb59ffa679380b65bc2c1fdf690db7aa214c884bf'
  fn: executeTransaction((address,bytes,uint256,(uint8,bytes32,bytes32),address))
  says: the wallet has a signed execute function
  for:
  - what
- id: ctrl
  storage: '0xb59ffa679380b65bc2c1fdf690db7aa214c884bf'
  slot: '0x0'
  is: '0x0000000000000000000000001297d24592944f9da867e41dc7e114d99d1d3bf5'
  says: the controller is 0x1297d245…3bf5
  for:
  - what
- id: ctrlcode
  code: '0x1297d24592944f9da867e41dc7e114d99d1d3bf5'
  is: empty
  says: the controller has no code at the block
  for:
  - notes
- id: setter
  selector: '0xb59ffa679380b65bc2c1fdf690db7aa214c884bf'
  fn: setController(address)
  says: the wallet has setController
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  bytecode: '0xb59ffa679380b65bc2c1fdf690db7aa214c884bf'
  has: 3373ffffffffffffffffffffffffffffffffffffffff16141561078a57
  says: setController writes slot 0 only when the caller is the current controller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb59ffa679380b65bc2c1fdf690db7aa214c884bf'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b59ffa67, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified relay wallet (one of 2,345 with this code; this card is this address only): executeTransaction
    runs a relayed call only when the transaction''s signer field equals the controller in slot 0 and equals the
    address ecrecover returns (all gas forwarded); setController writes slot 0 only when called by the current controller,
    an account with no code at the block (presumed live). A controller that moves to real code stops signing: a
    migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate because the code is unverified
    and who holds the controller key stays open. The wallet holds no ETH. The refuter agreed. Read by the reader
    against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeTransaction requires the recovered signer to equal the stored controller (claimed, recovered checks), and setController lets only the current controller rotate it first"
  claims: "55dca347912420ed92520d6431d39d5c496fb6101e785cfc359c5ff3d6594e75"
related: []
---

## What happens

This relay wallet runs relayed calls only when its stored controller signs them with ECDSA. If the controller moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The controller can replace itself with setController. The wallet holds nothing.

## Evidence

- [Bytecode](https://etherscan.io/address/0xb59ffa679380b65bc2c1fdf690db7aa214c884bf#code): the signer of a relayed call must equal the stored controller and the recovered address.
- [Bytecode](https://etherscan.io/address/0xb59ffa679380b65bc2c1fdf690db7aa214c884bf#code): setController stores a new controller only when the caller is the current one.

## Reviewer notes

### Mechanism

Unverified code, selectors executeTransaction, executeTransactions, isVerifiedController, getHash, recoverSignerAddress, setController, getController, controller. Verification (from 0x250): the transaction's signer field must equal slot 0 (the controller); then getHash (0x36e) and an ecrecover call with all gas (0x7c5) recover the signer, which must equal that field (0x2f2). setController (0x6bf-0x74e) writes slot 0 only when CALLER equals slot 0, else it emits an event and returns. No other CALLER check exists, so execution needs the controller's signature. Slot 0 at the block holds 0x1297d245…3bf5, an account with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2,345 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: the only comparisons are the two EQ checks with the controller and the recovered address, no STATICCALL in the code.
- Ruled out: a gas finding: the precompile call forwards GAS (0x809), not a constant.
- Ruled out: a direct execute path for the controller: CALLER appears only in setController.
- Ruled out: key unset: slot 0 holds a non-zero account without code.

### Questions

- Who holds the controller key and which project deployed these 2,345 relay wallets is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
