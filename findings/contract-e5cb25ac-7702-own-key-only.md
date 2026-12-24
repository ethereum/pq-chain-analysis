---
id: contract-e5cb25ac-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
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
  address: '0xe5cb25acd76dc63d42a878a2398887b87d2a4b6f'
  code: verified
  code_url: https://etherscan.io/address/0x2406c915ef6b87df93b5381cc99335d4275b463b#code
  copies: 6
  family: '0xcafe174752127263f985144299c9b5cc4b00c3b04f8927551e0479c4908cd0be'
value:
  usd: 20
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xe5cb25acd76dc63d42a878a2398887b87d2a4b6f'
  is: delegation
  target: '0x2406c915ef6b87df93b5381cc99335d4275b463b'
  says: the account's code is an EIP-7702 delegation to 0x2406c915
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xe5cb25acd76dc63d42a878a2398887b87d2a4b6f'
  is: 7
  says: the account's nonce is 7
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5cb25acd76dc63d42a878a2398887b87d2a4b6f'
  is: '10843375531028302'
  says: the account holds 0.0108 ETH
  for:
  - evidence-3
- id: name
  source: '0x2406c915ef6b87df93b5381cc99335d4275b463b'
  file: BatchCallAndSponsor.sol
  line: 2845
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - what
- id: rec
  source: '0x2406c915ef6b87df93b5381cc99335d4275b463b'
  file: BatchCallAndSponsor.sol
  line: 2882
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0x2406c915ef6b87df93b5381cc99335d4275b463b'
  file: BatchCallAndSponsor.sol
  line: 2883
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x2406c915ef6b87df93b5381cc99335d4275b463b'
  file: BatchCallAndSponsor.sol
  line: 2895
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch is closed to callers other than the account
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-e5cb25ac, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to the verified BatchCallAndSponsor: a batch runs only on a signature
    recovering to the account itself or when the account calls itself; no stored key, owner or module. PQ-20, INFORMATIONAL
    (a holder moves its own account to code); fix: keep the delegation or move to logic with another key first.
    Refuter agreed with no objection; no correction made.'
- who: "reader-44"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (BatchCallAndSponsor.sol:2882-2883, 2895) accepts only a signature recovering to address(this) or a self-call; no ERC-1271, owner or other path; PQ-20 fits."
  claims: "4638596171f532ca913ad05611152f1c24181a4b6b30e5bb715ba1fc1c7a47e0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 6) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "0e6771f892ce202a8a9c7b8ea58585d4097a2b7a5a90b911d6d4c945a0393063"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x2406c915ef6b87df93b5381cc99335d4275b463b#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x2406c915ef6b87df93b5381cc99335d4275b463b#code) runs only when the account calls itself; no stored key stands beside the own key.
- The [account](https://etherscan.io/address/0xe5cb25acd76dc63d42a878a2398887b87d2a4b6f) delegates to this logic, has nonce 7 and holds 0.0108 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x2406c915ef6b87df93b5381cc99335d4275b463b (verified). execute(calls, signature) hashes the calls with the logic's nonce and requires ECDSA.recover of the result to equal address(this). execute(calls) requires msg.sender == address(this). No stored key, owner or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. As real code, ecrecover would return nothing for it and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another key, owner or module: the logic stores only a nonce and has no other function than the two execute functions and a receive/fallback.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 6, every account on the delegate at block 26,438,999 (#3670).
