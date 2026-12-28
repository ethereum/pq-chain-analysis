---
id: contract-bd98667a-rotate-signer-before-migrating
format: 2
title: Bridge deposits lock once two of three notaries' accounts take real code
status: confirmed
severity: CRITICAL
justification: "Users can't make a notary vouch, and only two notaries' signatures pay a deposit out or replace a notary."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-28
block: 26726400
contract:
  address: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Rotate to new notary keys before a second notary's account takes real code; plan a refund that needs no notary."
evidence_level: executed
checks:
- id: notaries
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  fn: notaries()(address[])
  is: ["0x444ffde2f9ea3ee096ebc15051fc67861b9b3d51", "0x988b1d4f6d0b743e2bb34a11583a1675f008446b", "0xa8245fd6e5e9c0fb39056a0781d93ee796223d84"]
  says: "the three notaries"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  fn: threshold()(uint8)
  is: 2
  says: "two of them are enough"
  for: [what, evidence-1, justification, notes]
- id: rotated
  tx: "0x6b959f75774d58fca4f7fbfeb2af3c112b2625d96041bb1a4f93f64a6202c4f7"
  to: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  ok: true
  says: "the notaries were replaced by a call to rotate"
  for: [evidence-3, action, notes]
- id: notaries-before
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  fn: notaries()(address[])
  at: 26724932
  is: ["0x3cccca11da3b11046000271dfdc5767e162ee7fc", "0x415477d25a5a150a5d5a93d95b1653e3062c788f", "0xcaf4dbd796ce51cd93068fc2ed8e103f3b25df0d"]
  says: "one block earlier three other notaries were stored"
  for: [evidence-3, notes]
- id: pay
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  data: "0xd75f1cee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041e9b6100c7ba699227de3ccdba9319d4dbe44c113374ceb1197c98bfd1c8ebc814a25558e81070f14de7ebcf1e1fbd0d242e694a459c38b4f9dd254785eed280d1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004145eae42023222a99d87983428888b010971c7dc7ced73625c8108c4bae1322b53be5bcf9b01dcdf70ebfd5df2a2ce83be43110cd000809d56e6a02fffc764efb1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000005d1cc64d6cf8450ca884fd303374857ca791b33e"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000a5658fb36b62277a378f8de87d6506ec54b4984d"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x5762dcbfaf44d9cdddb106700b1fd481863024480e12d1bebd1f81ae87538ef5": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  is: "0x"
  says: "with test keys as two of the notaries and 20 USDC in the escrow, a withdrawal they signed goes through from any sender"
  for: [what, evidence-2, justification, notes]
- id: pay-refused
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  data: "0xd75f1cee00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041e9b6100c7ba699227de3ccdba9319d4dbe44c113374ceb1197c98bfd1c8ebc814a25558e81070f14de7ebcf1e1fbd0d242e694a459c38b4f9dd254785eed280d1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004145eae42023222a99d87983428888b010971c7dc7ced73625c8108c4bae1322b53be5bcf9b01dcdf70ebfd5df2a2ce83be43110cd000809d56e6a02fffc764efb1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x5762dcbfaf44d9cdddb106700b1fd481863024480e12d1bebd1f81ae87538ef5": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  reverts_with: "0x71036c35"
  says: "the same withdrawal is refused when the signatures recover to accounts that are not notaries"
  for: [what, evidence-2, justification, notes]
- id: rotate-ok
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  data: "0x626c83d500000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041cad8c22d4b31f55d83d33990c3d97aa45b4fde35c7a9a2cbdfa106d0d27bb3a1751222486a371c52996f2e6ce5b4b7a9bfbd4a39c2c1ea95d8db37b7a08c68831b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004154b9b1398cbf931bf6ace4291e949a166c21bdd7b91b5c64ede2eaa179efe12b5105fe95f729467b27a18324c7c4ba6cd60e4d20fedb0e2d5aaca3a0d903ea021b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039":
      stateDiff:
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563": "0x0000000000000000000000005d1cc64d6cf8450ca884fd303374857ca791b33e"
        "0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564": "0x000000000000000000000000a5658fb36b62277a378f8de87d6506ec54b4984d"
  is: "0x"
  says: "with test keys as two of the notaries, a change of notaries they signed goes through"
  for: [what, evidence-3, justification, action, notes]
- id: rotate-refused
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  data: "0x626c83d500000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041cad8c22d4b31f55d83d33990c3d97aa45b4fde35c7a9a2cbdfa106d0d27bb3a1751222486a371c52996f2e6ce5b4b7a9bfbd4a39c2c1ea95d8db37b7a08c68831b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004154b9b1398cbf931bf6ace4291e949a166c21bdd7b91b5c64ede2eaa179efe12b5105fe95f729467b27a18324c7c4ba6cd60e4d20fedb0e2d5aaca3a0d903ea021b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x71036c35"
  says: "the same change is refused when the signatures recover to accounts that are not notaries"
  for: [what, evidence-3, justification, notes]
- id: refund
  selector: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  fn: "refund(uint64,bytes32,bytes32,uint64,bytes,bytes[])"
  says: "a refund takes the notaries' signatures"
  for: [what, notes]
- id: no-owner
  selector: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  fn: "owner()"
  absent: true
  says: "the contract has no owner"
  for: [evidence-3, notes]
- id: usdc
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  fn: token()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the escrow holds USDC"
  for: [what, notes]
- id: cap
  call: "0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039"
  fn: escrowCap()(uint256)
  is: 50000000
  says: "it takes deposits up to 50 USDC in all"
  for: [notes]
- id: notary-1
  code: "0x444ffde2f9ea3ee096ebc15051fc67861b9b3d51"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-2
  code: "0x988b1d4f6d0b743e2bb34a11583a1675f008446b"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: notary-3
  code: "0xa8245fd6e5e9c0fb39056a0781d93ee796223d84"
  is: empty
  says: "this notary is a plain account today"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2bd7a-e8a0-70eb-9fba-4af11aa7fb49, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notaries/threshold, pay and rotate replays, refund selector, empty notary accounts and rotate tx checked; two-of-three lock, unfixed third-party fits."
  claims: "98c8a1942e59d2aa34fc817b6ba6589b4bad894d00253c8ad63cc8db2382b074"
related:
- contract-bd98667a-notary-quorum
- contract-a1b3bd40-rotate-signer-before-migrating
- bridgeescrow-d29d3843-rotate-signer-before-migrating
---

## What happens

This escrow holds users' USDC while it crosses a bridge. Every payout, every refund and every change of notaries needs signatures from two of three notaries, checked with ECDSA only. Once two notaries' accounts take real code, deposits lock: users can't make a notary vouch.

## Evidence

- [Two of the three notaries](https://etherscan.io/address/0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039) must sign each release, refund and withdrawal.
- [Its code](https://etherscan.io/address/0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039#code) pays on two notaries' signatures, whoever sends them, and refuses signatures that recover to anyone else.
- [This change of notaries](https://etherscan.io/tx/0x6b959f75774d58fca4f7fbfeb2af3c112b2625d96041bb1a4f93f64a6202c4f7) needed the same kind of signatures; there is no owner and no upgrade.

## Reviewer notes

### Mechanism

Unverified code, 10,587 bytes. It equals the code of 0xa1b3bd4026fa6a5f51a97a9fc40de883bbd869c2 (contract-a1b3bd40-rotate-signer-before-migrating) except for one 32-byte constant, the signing domain of each contract, which stands in two places. Both are later versions of the verified BridgeEscrow at 0xd29d3843304f1dd43ca686ef4f6100e03bb6b186. release, refund, void, withdraw, rotate, setCap and unpause each recover the notaries' signatures and check them against the stored list; deposit, fund and pause are the only other functions that write state. Anyone may submit the signatures. Under the amended EIP-8151 a notary whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party. One migrated notary leaves two, who can still rotate.

### Checks

- eth_getCode at block 26,726,400: 10,587 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,726,400: no answer
- Sourcify and Etherscan for 0xbd98667ac2fd3fa19024cb00bfdbb7a72fc2c039: not verified
- value at block 26,726,400: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: which functions reach ecrecover and which write state without it.
- withdraw and rotate were each run twice at the block: signed by two test keys stored as notaries, accepted; with the real notaries stored, refused (SignerNotNotary).
- It holds nothing yet; an address that holds nothing is filed like any other.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726400.
- 2026-12-28: filed for #5973; the code is that of 0xf9e8568a3dea0fdeec1c15bdf2fd3fb79df02e78 with another signing domain.
