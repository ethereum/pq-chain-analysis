---
id: contract-88e4174a-fixed-signer
format: 2
title: Bot contract trusts eight owner keys fixed in its code, not upgradeable
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop once all eight owners take real code; each owner still acts by a direct 0x3d006abd
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  code: bytecode
  code_url: https://etherscan.io/address/0x88e4174a997dce828a0efa2fd35ea06bd087f6eb#code
  copies: 2
  family: 910bd979830a280bec9551f0a6fc6dcd
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Keep one of the eight owners plain, or redeploy with new owners; any owner still moves funds via 0x3d006abd.
evidence_level: bytecode
checks:
- id: key-const
  bytecode: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  has: '0x7f00000000000000000000000055dcad916750c19c4ec69d65ff0317767b36ce90'
  says: the signer address is a 32-byte constant pushed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  has: '0x60015afa'
  says: the code calls the ecrecover precompile at address 1 with all gas
  for:
  - justification
  - what
- id: sel-1271
  selector: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isValidSignature(bytes32,bytes)
  says: the contract exposes ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: noproxy-dc
  bytecode: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  has: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  absent: true
  says: the code carries no EIP-1967 implementation slot
  for:
  - justification
- id: owner
  call: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isOwner(address)(bool)
  args:
  - '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  is: 'true'
  says: the fixed signer is the contract's owner
  for:
  - what
  - whose
- id: key-eoa
  code: '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
  - whose
- id: sig-to-isowner
  bytecode: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  has: 611e8b915061307e56
  says: after ecrecover the isValidSignature path jumps to the isOwner routine
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own2
  call: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isOwner(address)(bool)
  args:
  - '0x0f521a9a31bb593eba448891e53f0490b2b16220'
  is: 'true'
  says: 0x0f521a9a is another owner fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own2-eoa
  code: '0x0f521a9a31bb593eba448891e53f0490b2b16220'
  is: empty
  says: owner 0x0f521a9a has no code at the block
  for:
  - what
- id: own3
  call: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isOwner(address)(bool)
  args:
  - '0x1739b308d2232f9987975298c4459b5e51fa272e'
  is: 'true'
  says: 0x1739b308 is another owner fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own3-eoa
  code: '0x1739b308d2232f9987975298c4459b5e51fa272e'
  is: empty
  says: owner 0x1739b308 has no code at the block
  for:
  - what
- id: own4
  call: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isOwner(address)(bool)
  args:
  - '0x1d80acdcae2257329557ae12c1d1fc21361def30'
  is: 'true'
  says: 0x1d80acdc is another owner fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own4-eoa
  code: '0x1d80acdcae2257329557ae12c1d1fc21361def30'
  is: empty
  says: owner 0x1d80acdc has no code at the block
  for:
  - what
- id: own5
  call: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isOwner(address)(bool)
  args:
  - '0x315b47a8c3780434b153667588db4ca628526e20'
  is: 'true'
  says: 0x315b47a8 is another owner fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own5-eoa
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: owner 0x315b47a8 has no code at the block
  for:
  - what
- id: own6
  call: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isOwner(address)(bool)
  args:
  - '0x49bcbc58848ac642b48f3d824d8b728a1045d08b'
  is: 'true'
  says: 0x49bcbc58 is another owner fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own6-eoa
  code: '0x49bcbc58848ac642b48f3d824d8b728a1045d08b'
  is: empty
  says: owner 0x49bcbc58 has no code at the block
  for:
  - what
- id: own7
  call: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isOwner(address)(bool)
  args:
  - '0x5678a6dd39b288aa9ef8f3f445ba4b7ac36664d2'
  is: 'true'
  says: 0x5678a6dd is another owner fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own7-eoa
  code: '0x5678a6dd39b288aa9ef8f3f445ba4b7ac36664d2'
  is: empty
  says: owner 0x5678a6dd has no code at the block
  for:
  - what
- id: own8
  call: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  fn: isOwner(address)(bool)
  args:
  - '0xa47be2bd9e8a69bba338a9a490550b9da8159699'
  is: 'true'
  says: 0xa47be2bd is another owner fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own8-eoa
  code: '0xa47be2bd9e8a69bba338a9a490550b9da8159699'
  is: empty
  says: owner 0xa47be2bd has no code at the block
  for:
  - what
- id: sel-direct
  bytecode: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  has: 633d006abd
  says: selector 0x3d006abd is dispatched
  for:
  - action
  - justification
  - what
- id: owner-gate-direct
  bytecode: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  has: 3331926117303361307e565b1561056257
  says: in 0x3d006abd the caller (CALLER, not a signature) goes to the isOwner routine and reverts unless it is an owner
  for:
  - action
  - justification
  - what
- id: direct-call
  bytecode: '0x88e4174a997dce828a0efa2fd35ea06bd087f6eb'
  has: 8337810182815203925af16117bc613021565b501561034c
  says: that function copies each call's data from calldata and makes a CALL from the contract with all gas, reverting on failure
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-88e4174a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/what-1/evidence-1: isValidSignature accepts any of eight owner addresses fixed in the code,
    not one signer; what-2/justification: one owner moving to real code does not stop ERC-1271; it stops only when
    all eight have; action: should name the eight fixed owners: keep one of them free of code, or redeploy with
    new owners (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot: isValidSignature recovers with ecrecover (all gas) and jumps to isOwner, which accepts
    eight addresses fixed as constants in the code (all without code at the block); no proxy, no setter. Moved signer-upgrade-only
    MEDIUM -> fixed-signer INFORMATIONAL PQ-17 (migration notice: answers fail only once all eight move to code;
    holds nothing). Reader corrections from the refuter: the card named one signer; it now names the eight owners
    the code accepts, each read with isOwner and getCode at the block (the reader listed every PUSH32 address in
    the code and kept those isOwner accepts; the refuter had read three), and the action keeps one owner plain or
    redeploys. After the card checks, the mechanism and ruled_out were rewritten to the eight owners and the title
    no longer says 1inch (no check backs the name).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md checks: eight PUSH32 owners pass isOwner and have no code, isValidSignature ecrecovers then jumps to isOwner, no proxy; PQ-17 fixed-key notice holds"
  claims: "9f41533eddc5066c6d704c62bc3451d01b2c829c8632812f077387b64f162563"
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers to eight PUSH32 owners (all EOAs, isOwner true); 0x3d006abd gates CALLER through the same isOwner routine and CALLs targets; balance 0 at block"
  claims: "5e67f01713f1ff937a68ba6a7d44cedf1d6eb8ff4910e2059a01e9e47e7e7af0"
related: []
---

## What happens

isValidSignature answers yes when ECDSA recovers one of eight owner addresses fixed in its code. An owner whose account takes real code stops counting; once all eight have, no signature passes. Any owner still moves funds by calling 0x3d006abd directly. It holds no ETH.

## Evidence

- The [runtime code](https://etherscan.io/address/0x88e4174a997dce828a0efa2fd35ea06bd087f6eb#code) holds the owner 0x55dc…ce90 and seven more as constants; isValidSignature checks the recovered signer against them.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The dispatcher routes selector 0x1626ba7e (isValidSignature) into a path that calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL), then jumps to the isOwner routine, which compares the recovered address with eight PUSH32 constants: 0x55dc…ce90, 0x0f52…6220, 0x1739…272e, 0x1d80…ef30, 0x315b…6e20, 0x49bc…d08b, 0x5678…64d2 and 0xa47b…9699. isOwner(address) returns true for each, and none has code at the block. 0x3d006abd (body at 0x16ba) passes CALLER to the same isOwner routine and reverts unless it matches, then CALLs each listed target with its calldata and all gas, so any owner moves or approves what the contract holds directly. The contract has no DELEGATECALL and no upgrade selector, so the owners cannot be replaced. The first owner has nonce 164,113 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an upgrade or setter for the owners: the addresses are PUSH32 constants, the code has no DELEGATECALL and no upgrade selector (tool facts).
- Ruled out: a valid answer to an arbitrary signature: isValidSignature with a junk signature returns 0xffffffff.
- Ruled out: fixed-signer (PQ-17): each owner keeps a direct path for the same act (0x3d006abd moves or approves the contract's tokens, gated by the same isOwner routine), so only the signed shortcut is lost (PQ-19).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved PQ-17 to PQ-19 by reader-23: the key holder keeps a direct path for the same act (patterns.md, step 3; the lead's correction on #776).
