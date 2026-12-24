---
id: batchcallandsponsor-05c40a5b-7702-own-key-only
format: 2
title: Account's funds lock if it takes its BatchCallAndSponsor logic as real code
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
  address: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  name: BatchCallAndSponsor
  code: verified
  code_url: https://etherscan.io/address/0xab77f99a308e52adec555e75d1b5e10a1517a4d2#code
  copies: 80
  family: '0x6e141af523dd2fc177cd56c7d4bc65cb4397ea0f87ed121d76a3366f4ac92e07'
value:
  usd: 10376
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Tell BatchCallAndSponsor holders to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  is: delegation
  target: '0xab77f99a308e52adec555e75d1b5e10a1517a4d2'
  says: the account's code is an EIP-7702 delegation to the verified BatchCallAndSponsor logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  is: 4
  says: 'the account has nonce 4: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  is: '390908393691604035'
  says: the account holds 0.39 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  is: '9597400000'
  says: the account holds 9,597.4 USDT
  for:
  - evidence-3
- id: name
  source: '0xab77f99a308e52adec555e75d1b5e10a1517a4d2'
  file: src/BatchCallAndSponsor.sol
  line: 24
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - action
  - name
  - what
- id: relayer
  source: '0xab77f99a308e52adec555e75d1b5e10a1517a4d2'
  file: src/BatchCallAndSponsor.sol
  line: 57
  has: if (msg.sender == ALLOWED_RELAYER_1 || msg.sender == ALLOWED_RELAYER_2) {
  says: signed batches are accepted only from two relayers fixed as constants
  for:
  - what
- id: rec
  source: '0xab77f99a308e52adec555e75d1b5e10a1517a4d2'
  file: src/BatchCallAndSponsor.sol
  line: 72
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xab77f99a308e52adec555e75d1b5e10a1517a4d2'
  file: src/BatchCallAndSponsor.sol
  line: 73
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0xab77f99a308e52adec555e75d1b5e10a1517a4d2'
  file: src/BatchCallAndSponsor.sol
  line: 85
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch runs only for the account itself
  for:
  - action
  - evidence-2
  - what
  - whose
- id: relno
  call: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Unauthorized relayer
  says: a signed batch from a caller that is not a listed relayer reverts
  for:
  - what
- id: badsig
  call: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb05f10c18cce77f1fd76857d9a2f09f4f2144dae'
  reverts_with: Invalid signature
  says: a signed batch from a relayer whose signature recovers to another address reverts
  for:
  - evidence-1
  - what
- id: selfno
  call: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Invalid authority
  says: the unsigned batch reverts for any caller but the account
  for:
  - evidence-2
  - what
- id: selfok
  call: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  is: 0x
  says: the unsigned batch succeeds when the account calls itself
  for:
  - evidence-2
- id: btx
  tx: '0x1d5ceb9f99b8b03db1df6432cbab2ed01baf0077fa423b76e129f379c04b5575'
  to: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  ok: true
  says: a relayer's transaction to the account succeeded
  for:
  - evidence-3
- id: blog
  logs: '0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2'
  topic: '0x280bb3599696acbf79fb8ffcde81a57337b52500f789600fbb1cff9b4cbaba39'
  from: 26142164
  to: 26142164
  count: 1
  says: in that block the account logged one BatchExecuted
  for:
  - evidence-3
- id: replay
  replay: '0x985fb8245351f4c1c1acd2b204b1a32a347f262e71ad62aa6a49696ebf5df85f'
  run: eip8151
  ok: true
  says: a signed batch on another account of this code succeeds under EIP-8151 with the delegation in place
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-05c40a5b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 delegation to BatchCallAndSponsor 0xab77...a4d2 (verified). Signed batch: sender must be
    one of two constant relayers and ECDSA.recover must equal the account; unsigned batch only by the account itself;
    no ERC-1271, empty fallback/receive. As real code the account could neither sign nor send: INFORMATIONAL PQ-20,
    impact funds-locked (0.39 ETH, 9,597.4 USDT here; 81 accounts, richest 0xff26...410c). Carries the family card
    (no per-copy rows). Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor.sol:57,72-73,85 accepts only the account's own recovered key or self-call, with no ERC-1271 or stored key; the relno, badsig, selfno, btx and blog checks pass."
  claims: "8c51792567b15c7a17b893069f0d2ed1d1a24e8059a76a92387c9fc3a74e26d2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 60 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "d3f7429cab4b8fc85f8017346aec4859d6af66e3e933566d903cc0d32b1a3b84"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 80, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "6321247b23683b1faca4a5f393570d6f66261aaba8c0927ca7a12555631fbdf9"
related: []
---

## What happens

This account runs BatchCallAndSponsor logic through an EIP-7702 delegation, which keeps working. A batch runs only when one of two fixed relayers submits it with a signature recovering to the account itself, or the account calls itself. As real code it could neither sign nor send: its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xab77f99a308e52adec555e75d1b5e10a1517a4d2#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xab77f99a308e52adec555e75d1b5e10a1517a4d2#code) runs only when the caller is the account itself.
- The [account](https://etherscan.io/address/0x05c40a5ba92a4d4efa11f81b7beaae56f91ba3c2) holds 0.39 ETH and 9,597.4 USDT, and [ran a relayed batch](https://etherscan.io/tx/0x1d5ceb9f99b8b03db1df6432cbab2ed01baf0077fa423b76e129f379c04b5575).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 4) whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xab77...a4d2 (verified, not upgradeable, no owner). execute(calls, signature) (lines 54-76) accepts only msg.sender equal to one of two constant relayers (lines 38-39, 57), hashes the account's storage nonce with the calls, and requires ECDSA.recover of the eth-signed hash to equal address(this) (lines 72-73). execute(calls) (lines 84-87) requires msg.sender == address(this): the account's own transaction. Fallback and receive only accept value. No stored key and no ERC-1271 stand beside the own key. Relayer 0xb05f...4dae sent transaction 0x1d5c...5575, a signed batch on this account, which logged BatchExecuted. As a delegation the account keeps signing under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, so signed batches fail, and EIP-3607 stops it sending, so the unsigned batch cannot be reached: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 81 addresses run this code.
- Ruled out: erc1271 or stored key: the logic keeps only a nonce in storage and has no isValidSignature; signed batches compare the recovered address with address(this) only (line 73).
- Ruled out: direct path for another party: execute(calls) reverts 'Invalid authority' for any caller but the account; the signed batch reverts 'Unauthorized relayer' for callers other than the two constants.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas; the family's replay 0x985f...f85f (another account of this code) succeeds under EIP-8151.
- Ruled out: unused-implementation: a live EOA (nonce 4) holding 0.39 ETH and 9,597.4 USDT, not the logic; the dossier counts 81 accounts with this code, of which 0xff261b5bedd5b6de65f93e835eb89cfc3362410c is the richest; EIP-7702 accounts get no per-copy rows.
- Ruled out: old card: filed LOW with impact liveness; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.
- Copies (#3670): 80 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 81 -> 60, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 60 -> 80, every account on the delegate at the block (#4188).
