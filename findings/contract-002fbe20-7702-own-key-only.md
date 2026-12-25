---
id: contract-002fbe20-7702-own-key-only
format: 2
title: Account's own-key signatures stop counting if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account moves to real code; as an EIP-7702 delegation its signatures still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x002fbe208a0078001c3800005f00c28367638b9f'
  code: bytecode
  code_url: https://etherscan.io/address/0x002fbe208a0078001c3800005f00c28367638b9f#code
  copies: 4
  family: '0xa2b7fa2a30125d6ef85b84a1470db9b36de9400a28c7affaa1c5e98f8665a0f8'
  upgradeable: 'yes'
value:
  usd: 15
  whose: operator
  basis: held
activity:
  txs_90d: 242
impact: liveness
action: Keep the EIP-7702 delegation, or have the admin Safe set an implementation that answers isValidSignature,
  before moving to real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x002fbe208a0078001c3800005f00c28367638b9f'
  is: delegation
  target: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  says: the account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - justification
  - what
- id: deleg-later
  code: '0x002fbe208a0078001c3800005f00c28367638b9f'
  is: delegation
  target: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  at: 26538999
  says: the account is still delegated to the same code later
  for:
  - justification
- id: own
  bytecode: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  has: 60205f60808160015afa156100c457305f51143d151516610186
  says: the signature is recovered by the precompile and compared with the account's own address
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  has: 630b135d3f60e11b5f5260205ff3
  says: on a match it returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: fallthrough
  bytecode: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  has: 5f6004601c6020936346175d1e84525afa156100c4575f808051368280378136915af4
  says: other calls fetch the account's stored implementation and delegatecall it with the full calldata
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: exec-gate
  bytecode: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  has: 5b80331461007b57
  says: in the account, execute and the storage write run only when the caller is the delegate
  for:
  - evidence-3
  - what
- id: impl-slot
  storage: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  slot: '0x000000000000000000000000002fbe208a0078001c3800005f00c28367638b9f'
  is: '0x00000000000000000000000029f3d2d5379ce6ca00b66f0b8fe00e9073e9b119'
  says: the delegate stores implementation 0x29f3d2d5 for this account
  for:
  - evidence-2
  - upgradeable
  - what
- id: impl-slot-later
  storage: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  slot: '0x000000000000000000000000002fbe208a0078001c3800005f00c28367638b9f'
  is: '0x00000000000000000000000029f3d2d5379ce6ca00b66f0b8fe00e9073e9b119'
  at: 26538999
  says: the account's implementation is unchanged later
  for:
  - what
- id: impl-no1271
  selector: '0x29f3d2d5379ce6ca00b66f0b8fe00e9073e9b119'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account's implementation has no isValidSignature
  for:
  - evidence-2
  - what
- id: impl-no-ec
  bytecode: '0x29f3d2d5379ce6ca00b66f0b8fe00e9073e9b119'
  has: 60015afa
  absent: true
  says: the implementation does not call the ecrecover precompile
  for:
  - notes
- id: junk-sig
  call: '0x002fbe208a0078001c3800005f00c28367638b9f'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'a signature not from the account''s key is refused: the call reverts'
  for:
  - evidence-2
  - what
- id: admin-gate
  bytecode: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  has: 73a81dc026cc733784cddc341eb730cee024b106b6331461007b57
  says: at the delegate, only caller 0xa81dc026 reaches execute and the slot setter
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: set-impl
  bytecode: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  has: 5b6024356004355500
  says: the admin function 2129ccbc writes any storage slot of the delegate
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: admin-write
  call: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  from: '0xa81dc026cc733784cddc341eb730cee024b106b6'
  data: '0x2129ccbc000000000000000000000000002fbe208a0078001c3800005f00c28367638b9f0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the admin Safe can rewrite this account's implementation slot
  for:
  - action
  - evidence-3
  - upgradeable
- id: stranger-write
  call: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x2129ccbc000000000000000000000000002fbe208a0078001c3800005f00c28367638b9f0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: any other caller is refused
  for:
  - evidence-3
- id: admin-exit
  call: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  from: '0xa81dc026cc733784cddc341eb730cee024b106b6'
  data: '0xb7bc1c04000000000000000000000000002fbe208a0078001c3800005f00c28367638b9f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000084b7bc1c040000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000a884ea4f7c4200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the admin Safe, through the delegate, has the account send all its ETH elsewhere
  for:
  - what
  - whose
- id: stranger-exec
  call: '0x002fbe208a0078001c3800005f00c28367638b9f'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xb7bc1c040000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000a884ea4f7c42000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: any other caller cannot run the account's execute
  for:
  - what
- id: safe-owners
  call: '0xa81dc026cc733784cddc341eb730cee024b106b6'
  fn: getOwners()(address[])
  is:
  - '0xacfdacadbe45a3f99dbe836ec7f4cb82cc7d1345'
  says: the admin Safe has one owner
  for:
  - evidence-3
- id: safe-threshold
  call: '0xa81dc026cc733784cddc341eb730cee024b106b6'
  fn: getThreshold()(uint256)
  is: 1
  says: the admin Safe's threshold is 1
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xacfdacadbe45a3f99dbe836ec7f4cb82cc7d1345'
  min: 138
  says: the Safe's owner key has nonce 138
  for:
  - action
  - evidence-3
- id: sweep
  bytecode: '0x29f3d2d5379ce6ca00b66f0b8fe00e9073e9b119'
  has: 63959912765f527303008f13e5003400008858e428e9705800680031
  says: the implementation sells the account's surplus USDC for account 0x03008f13
  for:
  - whose
- id: sweep-floor
  bytecode: '0x29f3d2d5379ce6ca00b66f0b8fe00e9073e9b119'
  has: 6298967f195f51015f8113
  says: the surplus is the USDC balance above 10 USDC
  for:
  - whose
- id: sibling
  code: '0x03008f13e5003400008858e428e9705800680031'
  is: delegation
  target: '0xec529fcb30334bbfe24e8cc723c64475937b2c37'
  says: the sweep's recipient is another account on the same delegate
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x002fbe208a0078001c3800005f00c28367638b9f'
  is: 2964621123634208
  says: the account holds 0.00296 ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x002fbe208a0078001c3800005f00c28367638b9f'
  is: 10000000
  says: the account holds 10 USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-002fbe20-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: ''which handles every call except an own-key isValidSignature and calls from the
    delegate itself'' is literally false for calls without data (plain ETH transfers stop at 0x05 without reaching
    the implementation). Write: ''which handles every call with data except an own-key isValidSignature and calls
    from the delegate itself''. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on unverified delegate 0xec52...2c37 (5 addresses): isValidSignature only when
    ecrecover returns the account itself; every other call with data goes to a per-account implementation the admin
    Safe 0xa81d...06b6 sets; the Safe can also move all the account holds through the delegate''s execute, so nothing
    locks (liveness). Operator''s money (USDC swept to a sibling account). LOW -> INFORMATIONAL PQ-20, candidate
    (unverified). Refuter objections (whose, admin route, evidence wording, facts) were applied by the author and
    a last wording fix by the reader; resubmitted ACCEPTED.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's code approves a signature only when ECDSA returns the account's own address; otherwise it delegates the call. All 25 checks re-ran ok on the node at block 26,438,999."
  claims: "fa730f3ce799e65a84de5a2dd48aa7fc1c643fe6da30bda392ec5ac424ffec88"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 4, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "4e6ad7e5d1b0d34e75b9fecfb001fbb0251c9b9ecf5368d59ed185ba66e7fb08"
related: []
---

## What happens

Its EIP-7702 logic accepts its own key's ECDSA signature, else asks a contract its admin sets. As real code, its own signatures stop counting; today's contract refuses them. Its admin Safe can still move all it holds, through the delegate's execute, which calls the account; so nothing locks.

## Evidence

- [The delegate's code](https://etherscan.io/address/0xec529fcb30334bbfe24e8cc723c64475937b2c37#code) approves a signature only when ECDSA returns the account's own address; otherwise it delegates the call.
- [The implementation](https://etherscan.io/address/0x29f3d2d5379ce6ca00b66f0b8fe00e9073e9b119#code) set for this account has no isValidSignature, so the account refuses any other signature.
- [The delegate](https://etherscan.io/address/0xec529fcb30334bbfe24e8cc723c64475937b2c37#code) lets its admin, a 1-of-1 Safe, replace this account's implementation, which handles every call with data except an own-key isValidSignature and calls from the delegate itself.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0xec529fcb30334bbfe24e8cc723c64475937b2c37 (405 bytes, unverified). In the account, a call from the delegate itself reaches b7bc1c04 (a call with value and data) and 2129ccbc (a storage write). From any other caller, isValidSignature with a 65-byte low-s signature calls the precompile with all gas and returns the magic value when the result equals ADDRESS. Any other call, including a failed signature, reads the delegate's storage at the account's address (0x29f3d2d5379ce6ca00b66f0b8fe00e9073e9b119) through 0x46175d1e and delegatecalls it with the full calldata. That implementation has no isValidSignature and no ecrecover, so a failed own-key signature reverts; it sells the account's USDC above 10 USDC by a call 0x95991276 naming account 0x03008f13e5003400008858e428e9705800680031, on the same delegate. At the delegate's own address only 0xa81dc026cc733784cddc341eb730cee024b106b6 (a Safe, threshold 1, owner 0xacfdacadbe45a3f99dbe836ec7f4cb82cc7d1345, nonce 138) reaches b7bc1c04 and 2129ccbc: 2129ccbc rewrites this account's implementation slot, and b7bc1c04 calls the account's own b7bc1c04, which sends its ETH or tokens anywhere (a simulated call sends all 0.00296 ETH). If the account took this logic as real code, EIP-8151 would return no address for its own key, so its signatures would reach the implementation and fail; the Safe's routes need no signature of the account and stay open.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 accounts delegate to this code.
- Ruled out: the filed card 002fbe20-7702-own-key-only rated this LOW; a change that needs the account to move to real code is a migration notice, INFORMATIONAL.
- Ruled out: funds-locked: the admin Safe moves everything the account holds through the delegate's execute, with no signature of the account's key.
- Ruled out: an ERC-1271 answer from today's implementation: its code has no isValidSignature selector and the call reverts.
- Ruled out: a recovery in the implementation the account delegatecalls: it has no call to the ecrecover precompile.
- Ruled out: a copy row: the other accounts delegated to 0xec529fcb30334bbfe24e8cc723c64475937b2c37 run the same logic, and EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 5 -> 4, every account on the delegate at block 26,438,999 (#3670).
