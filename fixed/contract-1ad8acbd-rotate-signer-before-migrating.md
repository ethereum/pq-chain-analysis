---
id: contract-1ad8acbd-rotate-signer-before-migrating
format: 2
title: Bridge verifier's four signers must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the four signers can replace a key with setSigners
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  code: bytecode
  code_url: https://etherscan.io/address/0x1ad8acbdb3670c72645b54a7df55dcf70bce057a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1186
impact: funds-locked
action: Replace any signer key with setSigners, signed by all four current signers, before that signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: signers
  call: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  fn: getSigners()(address[])
  is:
  - '0x11d5bbc25ac7441aa3e229cc24ad9fda588c4608'
  - '0x24a996eea7525d3b62e25c1ce7894fa4b400e9f4'
  - '0x8a0d488f7bfbb494bd647674a180aa5a39e718df'
  - '0xcd1b6756e8eb77238d9ffe93466c33fed09f700d'
  says: the four stored signers
  for:
  - action
  - what
- id: count
  storage: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  slot: 0
  is: 4
  says: the signer array in slot 0 holds four entries
  for:
  - what
- id: recover
  bytecode: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  has: 60015afa
  says: a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  has: 73ffffffffffffffffffffffffffffffffffffffff80837f290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563015416911603610a5e
  says: the recovered address is compared with the stored signer at keccak(0)+i, and a difference leaves the loop
  for:
  - evidence-1
  - justification
  - what
- id: length
  call: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  fn: verify(bytes32,bytes32,bytes[])(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - []
  reverts_with: 'Verifier: no signers or signatures length mismatch'
  says: verify needs one signature per stored signer
  for:
  - evidence-1
  - what
- id: rotate
  call: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  fn: setSigners(address[],uint256,bytes[])()
  args:
  - - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000002'
  - 99999999999
  - []
  reverts_with: 'Verifier: no signers or signatures length mismatch'
  says: setSigners checks signatures from all current signers before replacing them
  for:
  - action
  - justification
  - what
- id: typehash
  call: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  fn: SET_SIGNERS_TYPEHASH()(bytes32)
  is: '0xac6c9b890961abf1aef102f796cddeb6d1dc83a8e0db329d17a4f54fbbdc4ef1'
  says: the signed message type for a new signer set
  for:
  - action
- id: no-owner
  selector: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  fn: owner()
  absent: true
  says: no owner function
  for:
  - notes
- id: no-1271
  selector: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call
  for:
  - notes
- id: signer-1
  code: '0x11d5bbc25ac7441aa3e229cc24ad9fda588c4608'
  is: empty
  says: signer 1 has no code
  for:
  - justification
- id: signer-2
  code: '0x24a996eea7525d3b62e25c1ce7894fa4b400e9f4'
  is: empty
  says: signer 2 has no code
  for:
  - justification
- id: signer-3
  code: '0x8a0d488f7bfbb494bd647674a180aa5a39e718df'
  is: empty
  says: signer 3 has no code
  for:
  - justification
- id: signer-4
  code: '0xcd1b6756e8eb77238d9ffe93466c33fed09f700d'
  is: empty
  says: signer 4 has no code
  for:
  - justification
- id: bridge-verifier
  call: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  fn: verifier()(address)
  is: '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  says: the bridge uses this address as its verifier
  for:
  - evidence-2
  - what
- id: bridge-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  is: 255098842410
  says: the bridge holds 255,098.84 USDT
  for:
  - what
- id: old-verifier
  bytecode: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  has: 4272696467653a20696e76616c6964207369676e617475726520666f72206f6c
  says: 'the bridge''s setVerifier reverts ''Bridge: invalid signature for old verifier'', so a new verifier needs
    this one''s signers'
  for:
  - what
- id: out-tx
  tx: '0x7c78e377da14206382f15a178fae47c529b9849357c65fdff967bf0d13724f7a'
  to: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  ok: true
  says: a real transfer through the bridge with four signatures succeeded
  for:
  - evidence-2
  - what
- id: out-via-verifier
  call: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  fn: out(bytes16,address,uint256,uint256,address,bytes,bytes[])()
  args:
  - '0x11111111111111111111111111111111'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1
  - 99999999999
  - '0x0000000000000000000000000000000000000001'
  - 0x
  - []
  from: '0xd0b149352e4bd7c956362f39e4a8373ea43812e1'
  reverts_with: 'Verifier: no signers or signatures length mismatch'
  says: out() called by an operator is decided by this verifier
  for:
  - what
- id: setverifier-owner
  call: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  fn: setVerifier(address,uint256,bytes[],bytes[])()
  args:
  - '0x1ad8acbdb3670c72645b54a7df55dcf70bce057a'
  - 99999999999
  - []
  - []
  from: '0xe0d54b1648c876d799353154d48086e1ee28a3eb'
  reverts_with: 'Verifier: no signers or signatures length mismatch'
  says: even the bridge owner's setVerifier needs this verifier's signers
  for:
  - what
- id: no-withdraw
  selector: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  fn: withdraw(address,uint256)
  absent: true
  says: no owner withdrawal on the bridge
  for:
  - what
- id: no-rescue
  selector: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  fn: rescue(address,uint256)
  absent: true
  says: no rescue on the bridge
  for:
  - notes
- id: no-sweep
  selector: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  fn: sweep(address)
  absent: true
  says: no sweep on the bridge
  for:
  - notes
- id: no-upgrade
  selector: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  fn: upgradeTo(address)
  absent: true
  says: the bridge cannot be upgraded
  for:
  - what
- id: bridge-not-proxy
  storage: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the bridge is not an EIP-1967 proxy
  for:
  - notes
- id: replay-8151
  replay: '0x7c78e377da14206382f15a178fae47c529b9849357c65fdff967bf0d13724f7a'
  run: eip8151
  ok: true
  says: EIP-8151 alone breaks nothing
  for:
  - notes
- id: replay-code
  replay: '0x7c78e377da14206382f15a178fae47c529b9849357c65fdff967bf0d13724f7a'
  run: eip8151_signer_code
  ok: false
  says: with code at a signer the transfer reverts
  for:
  - what
- id: replay-delegated
  replay: '0x7c78e377da14206382f15a178fae47c529b9849357c65fdff967bf0d13724f7a'
  run: eip8151_signer_delegated
  ok: true
  says: with a 7702 delegation it still works
  for:
  - what
- id: pay-pulls
  call: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  fn: pay(bytes16,address,uint256)()
  args:
  - '0x22222222222222222222222222222222'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1
  from: '0xe0d54b1648c876d799353154d48086e1ee28a3eb'
  reverts_with: 'SafeToken: insufficient balance for move'
  says: 'the bridge''s pay fails for 1 unit from its owner though the bridge holds USDT: it pulls from the caller,
    so it is no exit'
  for:
  - what
- id: op-only
  source: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  file: 'contracts/Bridge.sol'
  lines: [89, 97]
  has: ') external onlyOp() notUsed(uuid) {'
  says: the bridge's out(), which this verifier decides, is external and gated by onlyOp
  for:
  - notes
- id: op-modifier
  source: '0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26'
  file: 'contracts/Bridge.sol'
  lines: [52, 53]
  has: 'require(ops[msg.sender] || ops[tx.origin]);'
  says: onlyOp passes only when the sender or the transaction's origin is an operator
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ad8acbd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: if a signer migrates unprepared the bridge''s 255,098 USDT has no exit (out and setVerifier
    both need this verifier, setSigners needs that signer, no owner withdrawal or upgrade): impact should be funds-locked,
    not liveness, and What happens should say the bridge''s USDT is then locked (the card was edited after this
    answer)'
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 4-of-4 ECDSA verifier with no owner, used by a USDT bridge (0xa0bb1ebf, 255,098 USDT).
    PQ-17 INFORMATIONAL migration notice: rotate with setSigners, signed by all four, before any signer migrates.
    Correction by the reader after the refuter''s objection: impact is funds-locked, since the bridge''s out() and
    setVerifier (even from its owner) need this verifier and its pay() pulls from the caller (checked); What happens
    now says the bridge''s USDT is stuck.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show a 4-of-4 ECDSA verifier with no owner or 1271; setSigners needs all four; the bridge's out and setVerifier (even from its owner) call this verifier and pay pulls from the caller, so the bridge's USDT is stuck if a signer migrates unprepared: funds-locked. Replays back the break with signer code and the 7702 case. Candidate on bytecode; PQ-17 INFORMATIONAL as a migration notice. Trace refused by the gateway; replays cover it."
  claims: "45224e2590cc42c7d21a4a6949f5571984e01715fc443a3c38b9c2e1dee32751"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the bridge's operator submits; out() takes only an operator as sender or origin (the paying bridge 0xa0bb1ebf, Bridge.sol 52-53 and 89-97: out is external onlyOp() notUsed(uuid), and onlyOp requires ops[msg.sender] || ops[tx.origin]; checks op-modifier, op-only), so the operator's own transaction calls its four signer accounts first, which vouch, as they sign today; setSigners is signed the same way."
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes: the verifier's four signers change only through their own signatures (setSigners), and the paying bridge 0xa0bb1ebf runs out() only for an operator: out is external onlyOp() notUsed(uuid) (Bridge.sol 89-97, op-only) and onlyOp requires ops[msg.sender] || ops[tx.origin] (52-53, op-modifier). The operator submits and can call its signer accounts first in its own transaction, so the amended text covers it, as the fixed: note says."
  claims: "650af3bf7e7d145ba58ca75f4fe2570885ce750b2ac406b5e4a74517b9d096ca"
related: []
---

## What happens

This verifier approves a message only if all four stored signers sign it with ECDSA. A bridge holding USDT uses it to release transfers. If one signer's account takes real code, approvals stop and changing signers or verifier needs that signer, so the bridge's USDT is stuck. EIP-7702 keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1ad8acbdb3670c72645b54a7df55dcf70bce057a#code) recovers each signature with ECDSA and compares it with the stored signer at the same position.
- A [real transfer](https://etherscan.io/tx/0x7c78e377da14206382f15a178fae47c529b9849357c65fdff967bf0d13724f7a) through the [bridge](https://etherscan.io/address/0xa0bb1ebf52a9307f30509d3b385754c33b7f2e26) carries four signatures checked here.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. verify(bytes32,bytes32,bytes[]) reverts unless the number of signatures equals the stored signer count (slot 0, 4 at the block), then for each i recovers signature i with the ecrecover precompile (all remaining gas forwarded) and compares the result with signers[i] (keccak(0)+i); a mismatch fails. setSigners(address[],uint256,bytes[]) hashes SET_SIGNERS_TYPEHASH, the new list and a deadline under the domain separator and runs the same check against the current signers, reverting 'Verifier: invalid signatures' otherwise; no owner or other setter exists. The bridge at 0xa0bb1ebf... stores this address as verifier() (slot 4) and calls verify in out(...); its setVerifier needs signatures for the old verifier as well, and has no owner bypass in its revert path. Corrected by the reader after the refuter's objection: with one signer migrated unprepared the bridge's 255,098 USDT is locked (impact funds-locked), since out() and setVerifier both need this verifier and pay() is a deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: isValidSignature(bytes32,bytes) is absent and the code has no other recovery.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (PUSH1 1, GAS, STATICCALL); the study's replays of two real transfers succeed under EIP-8151 with nobody migrating.
- Ruled out: an owner or upgrade path: owner() and transferOwnership are absent and the address is not a proxy; only setSigners replaces the keys.
- Ruled out: a key already with code: all four signers have no code and nonce 0 at the block.
- Ruled out: another exit from the bridge: its selectors are out, setVerifier, pay, setOp, multicall and Ownable's; out and setVerifier (even from the owner) call this verifier, and pay pulls tokens from the caller; no withdraw, rescue, sweep or upgrade function, and the bridge is not an EIP-1967 proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
