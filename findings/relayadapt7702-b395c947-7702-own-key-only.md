---
id: relayadapt7702-b395c947-7702-own-key-only
format: 2
title: Account's funds lock if it takes its RelayAdapt7702 logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb395c9475cd6c730bb51c72f4225c7a949293a59'
  name: RelayAdapt7702
  project: railgun
  code: verified
  code_url: https://etherscan.io/address/0x05ae73c5925d843864ae6f261f3175de2ebcd963#code
  copies: 3536
  family: '0x3e3ac8936998f1d0b98b523b3c6af8bd60472feab182d6e0dca6f9a51d08c2ed'
value:
  usd: 30753
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Tell RelayAdapt7702 users to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xb395c9475cd6c730bb51c72f4225c7a949293a59'
  is: delegation
  target: '0x05ae73c5925d843864ae6f261f3175de2ebcd963'
  says: the account's code is an EIP-7702 delegation to the verified RelayAdapt7702 logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xb395c9475cd6c730bb51c72f4225c7a949293a59'
  is: 4
  says: 'the account has nonce 4: it is an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb395c9475cd6c730bb51c72f4225c7a949293a59'
  is: '17041790065248764962'
  says: the account holds 17.04 ETH
  for:
  - evidence-3
- id: adaptnonce
  call: '0xb395c9475cd6c730bb51c72f4225c7a949293a59'
  fn: nonce()(uint256)
  is: '2'
  says: 'the logic''s signed-call nonce in this account''s storage is 2: two signed calls have run'
  for:
  - evidence-3
- id: name
  source: '0x05ae73c5925d843864ae6f261f3175de2ebcd963'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 27
  has: contract RelayAdapt7702 {
  says: the verified logic is RelayAdapt7702
  for:
  - action
  - name
  - what
- id: own-multi
  source: '0x05ae73c5925d843864ae6f261f3175de2ebcd963'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 296
  has: 'require(ECDSA.recover(hash, _signature) == address(this), "RelayAdapt: Invalid signature");'
  says: multicall runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: own-exec
  source: '0x05ae73c5925d843864ae6f261f3175de2ebcd963'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 355
  has: 'require(ECDSA.recover(hash, _signature) == address(this), "RelayAdapt: Invalid signature");'
  says: execute runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x05ae73c5925d843864ae6f261f3175de2ebcd963'
  file: contracts/adapt/RelayAdapt7702.sol
  lines:
  - 67
  - 70
  has: 'require(msg.sender == address(this), "RelayAdapt: External call to onlySelf function");'
  says: onlySelf functions accept only calls from the account itself
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x05ae73c5925d843864ae6f261f3175de2ebcd963'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 177
  has: function transfer(TokenTransfer[] calldata _transfers) external onlySelf {
  says: transfer, which sends ETH and tokens out, is onlySelf
  for:
  - evidence-2
- id: no1271
  selector: '0x05ae73c5925d843864ae6f261f3175de2ebcd963'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: multitx
  tx: '0x9b4ba6f45c8e168b0eee6823c1223e28528de7e94e16fe734cb9e27bd6827247'
  to: '0xb395c9475cd6c730bb51c72f4225c7a949293a59'
  ok: true
  says: a transaction the account sent to itself, calling multicall through the delegation, succeeded
  for:
  - evidence-3
- id: richest
  code: '0x2060501b111de8bf84332e748e68dc6db1658eb9'
  is: delegation
  target: '0x05ae73c5925d843864ae6f261f3175de2ebcd963'
  says: the study's richest copy also delegates to this logic
  for:
  - notes
- id: replay1
  replay: '0x3f81a9ba875f000c072b76c92d85d2470040821640ef83957ef87312977523a7'
  run: eip8151
  ok: true
  says: a family multicall succeeds under EIP-8151 with the delegation
  for:
  - notes
- id: replay2
  replay: '0xaa2c40be4961c62538b3b4f7eec3bf811e5e528c06ef66fa5a3575ac90b4faee'
  run: eip8151
  ok: true
  says: a second family multicall succeeds under EIP-8151 with the delegation
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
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
- who: r-b395c947, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 delegation to verified RelayAdapt7702 0x05ae...d963 (3,537 accounts; this one 17.04 ETH,
    nonce 4). multicall/execute proceed only when ECDSA.recover == address(this); shield/transfer/wrap are self-call
    only; no ERC-1271; empty receive. As real code the account could neither sign nor send: INFORMATIONAL PQ-20,
    funds-locked. Carries the family card. The filed relayadapt7702-ac5185db (another logic, LOW) predates the migration-notice
    rule. Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3,536, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "cf372b50722f9098899b957be72b0f2d66a761180ba07d481a2733829a5c87f2"
related: []
---

## What happens

This account runs RelayAdapt7702 logic through an EIP-7702 delegation, which keeps working. Its signed multicall and execute count only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x05ae73c5925d843864ae6f261f3175de2ebcd963#code) runs multicall and execute only when ECDSA recovers the account's own address; it has no ERC-1271 reply.
- Its [shield, transfer and wrap functions](https://etherscan.io/address/0x05ae73c5925d843864ae6f261f3175de2ebcd963#code) accept only calls from the account itself.
- The [account](https://etherscan.io/address/0xb395c9475cd6c730bb51c72f4225c7a949293a59) delegates to this logic, holds 17.04 ETH and [ran a signed multicall](https://etherscan.io/tx/0x9b4ba6f45c8e168b0eee6823c1223e28528de7e94e16fe734cb9e27bd6827247).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 4) whose code is the EIP-7702 indicator to RelayAdapt7702 0x05ae73c5925d843864ae6f261f3175de2ebcd963 (verified, author Railgun Contributors, immutables railgun and wBase, no owner). multicall (lines 284-300) and execute (lines 337-368) take a nonce kept in the account's storage (2 at the block) and an EIP-712 signature, and require ECDSA.recover of the hash to equal address(this) (lines 296, 355); nothing else is compared. shield, transfer, wrapBase and unwrapBase carry onlySelf (lines 67-70): msg.sender must be the account, which happens only in the account's own transaction or inside a signed multicall. receive (line 372) only accepts ETH. There is no isValidSignature, so the logic gives no ERC-1271 reply. As a delegation the account keeps signing under EIP-8151: transaction 0x9b4ba6f4...7247 (block 26,405,686) was sent by the account to itself with a delegation to this logic and ran multicall. If the account took this logic as real code, ECDSA.recover would return nothing for it and EIP-3607 would stop it sending, so its 17.04 ETH and any tokens could not leave.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,536 accounts delegate to this code.
- Ruled out: a stored key or an ERC-1271 path: multicall and execute compare the recovered address only with address(this) (lines 296, 355), and the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a direct path for another party: shield, transfer, wrapBase and unwrapBase accept only the account itself (onlySelf, lines 67-70); multicall and execute need the account's own signature.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.recover, which calls the precompile with all gas; the family's two replays (0x3f81a9ba875f000c072b76c92d85d2470040821640ef83957ef87312977523a7, 0xaa2c40be4961c62538b3b4f7eec3bf811e5e528c06ef66fa5a3575ac90b4faee) are other accounts' multicalls and succeed under EIP-8151.
- Ruled out: unused-implementation: this row is a live account (nonce 4, 17.04 ETH), not the logic; per the reader's rulings the family's 3,537 delegating accounts share this card, and the study's richest copy is 0x2060501b111de8bf84332e748e68dc6db1658eb9, which also delegates to this logic.
- Ruled out: earlier cards: the bulk card for this row rated it LOW with impact liveness; the rulings make own-key delegate logic a migration notice, funds-locked. The filed card relayadapt7702-ac5185db covers another RelayAdapt7702 delegate family under the same issue and agrees on the own-key check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3,537 -> 3,536, every account on the delegate at block 26,438,999 (#3670).
