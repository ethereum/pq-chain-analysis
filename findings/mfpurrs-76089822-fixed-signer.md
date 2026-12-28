---
id: mfpurrs-76089822-fixed-signer
format: 2
title: MFPurrs claims stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76089822d5cac5f9971392360f343dae6a8724d5'
  name: MFPurrs
  code: verified
  code_url: https://etherscan.io/address/0x76089822d5cac5f9971392360f343dae6a8724d5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1635
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the owner key 0xacbde248... a plain account (an EIP-7702 delegation keeps working) while claims stay
  open.
evidence_level: source
checks:
- id: recover
  source: '0x76089822d5cac5f9971392360f343dae6a8724d5'
  file: MFPurrs.sol
  line: 749
  has: ) != OWNER
  says: the recovered signer must be OWNER
  for:
  - evidence-1
  - justification
  - what
- id: ownerset
  source: '0x76089822d5cac5f9971392360f343dae6a8724d5'
  file: MFPurrs.sol
  line: 729
  has: OWNER = msg.sender;
  says: OWNER is set in the constructor
  for:
  - justification
  - what
- id: owner
  storage: '0x76089822d5cac5f9971392360f343dae6a8724d5'
  slot: '0x2'
  is: '0x000000000000000000000000acbde2489cc65a753e3b38dea50bf513f754a3a3'
  says: the owner key
  for:
  - action
  - what
- id: ownereoa
  code: '0xacbde2489cc65a753e3b38dea50bf513f754a3a3'
  is: empty
  says: the owner is a plain account
  for:
  - action
- id: supply
  call: '0x76089822d5cac5f9971392360f343dae6a8724d5'
  fn: TOTAL_SUPPLY()(uint256)
  is: '9878'
  says: 9,878 claimed of 10,000
  for:
  - what
- id: sel
  selector: '0x76089822d5cac5f9971392360f343dae6a8724d5'
  fn: withdraw()
  absent: true
  says: no withdraw function
  for:
  - justification
- id: "who-sends"
  source: "0x76089822d5cac5f9971392360f343dae6a8724d5"
  file: "MFPurrs.sol"
  line: 743
  has: "abi.encode(msg.sender, uint256(claim))"
  says: "claimPurr acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x76089822d5cac5f9971392360f343dae6a8724d5"
  file: "MFPurrs.sol"
  line: 736
  has: "function claimPurr(bytes calldata signature, uint256 claim) external payable {"
  says: "the ETH held is what claimers paid for their tokens; nothing pays it out"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-76089822, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MF Purrs: claims need the signature of OWNER, set once in the constructor with no setter; 9,878
    of 10,000 claimed, so claims are open; no function sends ETH out at all, so the 0.906 ETH is stuck with or without
    EIP-8151: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; claimPurr takes its price and mints in one call, the ETH held is claimers' payments with no exit, not waiting on the signature; claimants cannot make the owner vouch."
  claims: "331ffa6ecf005f93cd97caf99c08d4b43d345c17544fbf4400b5cee44b8e2197"
related: []
---

## What happens

MFPurrs records a paid claim only with an ECDSA signature by its owner, set at deployment with no setter; 9,878 of 10,000 are claimed. If the owner's account takes real code, claims stop. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [claimPurr](https://etherscan.io/address/0x76089822d5cac5f9971392360f343dae6a8724d5#code) recovers the signature with ECDSA and reverts unless it is the owner.

## Reviewer notes

### Mechanism

claimPurr (line 736) takes the price, recovers an ECDSA signature over (msg.sender, claim) and reverts unless it equals OWNER (746-749); OWNER is set to the deployer in the constructor (729) and no function writes it. Functions in the bytecode: claimed, PRICE, MAX_SUPPLY, TOTAL_SUPPLY, setPrice, claimPurr; none sends ETH out. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: claimPurr uses ECDSA.recover only.
- Ruled out: funds released by the signature: the contract has no function that sends ETH, so the 0.906 ETH held is stuck whatever EIP-8151 does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
