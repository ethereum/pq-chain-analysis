---
id: contract-45efbd46-rotate-signer-before-migrating
format: 2
title: Automatic LP repositioning stops if the factory's signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the factory's one signer key takes real code; the factory owner can replace that key.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x45efbd46af27488f7ef376c93e3da7a35024c964"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x45efbd46af27488f7ef376c93e3da7a35024c964#code
  proxy_of: "0xe68a2a755871baf146dee8d3bfc8dc05666df616"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0813f66cc25982fa093daa39de6bdf51cd436bd1"
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Add a fresh signer with the factory's updateSigners before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0xe68a2a755871baf146dee8d3bfc8dc05666df616"
  has: "82805260015afa"
  says: the implementation the clone runs STATICCALLs precompile 1, ecrecover
  for: [what, evidence-1]
- id: is-signer-call
  bytecode: "0xe68a2a755871baf146dee8d3bfc8dc05666df616"
  has: "637df73e27"
  says: the implementation calls isSigner(address) on another contract
  for: [what, evidence-1]
- id: auto-reposition
  selector: "0xe68a2a755871baf146dee8d3bfc8dc05666df616"
  fn: autoReposition(uint256,(address,uint256,address,uint256)[4],(address,uint256,bytes)[4],(int24,int24,uint256,uint256),uint256,uint256,(uint8,bytes32,bytes32)[])
  says: the implementation has autoReposition, which takes a list of (v, r, s) signatures
  for: [what, evidence-1]
- id: factory
  call: "0x45efbd46af27488f7ef376c93e3da7a35024c964"
  fn: delegatedAccountFactory()(address)
  is: "0x5dc7d46e84e42822ed9b9c285213c7ee42014f43"
  says: the clone's factory is 0x5dc7...4f43
  for: [what, evidence-2]
- id: signers
  call: "0x5dc7d46e84e42822ed9b9c285213c7ee42014f43"
  fn: getSigners()(address[])
  is: ["0x588a5a0e456212377e21c61db8b6150c5bc50bf3"]
  says: the factory lists one signer
  for: [what, evidence-2]
- id: is-signer
  call: "0x5dc7d46e84e42822ed9b9c285213c7ee42014f43"
  fn: isSigner(address)(bool)
  args: ["0x588a5a0e456212377e21c61db8b6150c5bc50bf3"]
  is: "true"
  says: isSigner answers yes for that key
  for: [what, evidence-2]
- id: threshold
  call: "0x5dc7d46e84e42822ed9b9c285213c7ee42014f43"
  fn: threshold()(uint256)
  is: "1"
  says: one signature is enough
  for: [evidence-2]
- id: signer-code
  code: "0x588a5a0e456212377e21c61db8b6150c5bc50bf3"
  is: empty
  says: the signer is a plain key
  for: [justification, evidence-2]
- id: factory-owner
  call: "0x5dc7d46e84e42822ed9b9c285213c7ee42014f43"
  fn: owner()(address)
  is: "0xacb4e10Fe8C5F470F5B697F5EAd3A8AdD97b8041"
  says: the factory's owner is 0xacb4...8041
  for: [evidence-2]
- id: update-signers-other
  call: "0x5dc7d46e84e42822ed9b9c285213c7ee42014f43"
  data: "0x036ded0f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: updateSigners is refused to anyone but the owner (OwnableUnauthorizedAccount)
  for: [evidence-2]
- id: update-signers-owner
  call: "0x5dc7d46e84e42822ed9b9c285213c7ee42014f43"
  data: "0x036ded0f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xacb4e10fe8c5f470f5b697f5ead3a8add97b8041"
  is: "0x"
  says: and accepted from the owner
  for: [justification, action, evidence-2]
- id: executor
  call: "0x45efbd46af27488f7ef376c93e3da7a35024c964"
  fn: removeLiquidityExecutor()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no repositioning executor is set on this clone at the block
  for: [notes]
- id: nonce
  call: "0x45efbd46af27488f7ef376c93e3da7a35024c964"
  fn: repositionNonce()(uint256)
  is: "0"
  says: autoReposition has never run on this clone
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a260a0 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: autoReposition caller gate and the unset executor read as claimed; the approved-executor writer is unidentified (getter false for both addresses probed, factory setter reverts); stays a candidate."
  claims: "c5b059ae177b7460add44b5b5f52cbc3846ec8eb3e50da8db3f3ed53a127356d"
related: []
---

## What happens

This unverified per-user Uniswap v3 position manager has autoReposition, which moves the position only with
signatures from keys its factory lists, recovered with ECDSA. If the factory's one signer key takes real code,
automatic repositioning stops until the factory owner sets another key.

## Evidence

- [The manager's code](https://etherscan.io/address/0xe68a2a755871baf146dee8d3bfc8dc05666df616#code) recovers each
  autoReposition signature with the ecrecover precompile and asks the factory isSigner for it.
- [The factory](https://etherscan.io/address/0x5dc7d46e84e42822ed9b9c285213c7ee42014f43#readContract) lists one
  signer, a plain key, needs one signature, and lets only its owner change the signers.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of `0xe68a2a75`. autoReposition builds an EIP-712 digest (its type hash is
REPOSITION_HASH) and loops over the (v, r, s) list: each signature goes through OpenZeppelin's tryRecover,
the recovered addresses must ascend, and each is passed to the factory's isSigner (`0x7df73e27`); the factory's threshold() is one. Under EIP-8151 a signer whose account has real code is not recovered, so autoReposition
stops; the factory owner can add a fresh key with updateSigners. The previous reader of this row found that
manualReposition, which takes no signature, passes its caller check for the clone's owner and its operator.

### Checks

- Header facts at block 26,590,000; row 1312 of the post-snapshot rows (#465, task #604), family `0x00dae0b6`
  (five clones of this implementation).
- Selector names resolved from the public signature database; the signer loop read from the disassembly.
- The signer key has nonce 0; the factory owner is a plain key with nonce 1.
- removeLiquidityExecutor is unset and repositionNonce is 0: no automatic repositioning has run here.

### Questions

- autoReposition appears to accept only the clone's removeLiquidityExecutor as caller, which is unset; the clone's
  owner sets it with setRemoveLiquidityExecutor, which on the sibling clone `0x1d9c2808` refused the address tried
  (error `0xa97ff08a`) because the factory's approved-executor list (`0xacf918ee`) did not hold it. At block 26590000
  that getter reads false on the factory for the factory's owner and for an outside address probed, and no writer of
  the list was identified (the master's `setRemoveLiquidityExecutor` reverts on the factory, for the owner and for an
  outside address). Who adds executors to that list, and is the path dormant rather than closed?

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: checked by a second reader (parithosh:01a25fd0-9680, Zhipu GLM): probed the factory at the block (its
  owner is live, the approved-executor getter reads false for both addresses probed); question narrowed, stays a
  `candidate`.
