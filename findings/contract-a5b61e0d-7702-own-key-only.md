---
id: contract-a5b61e0d-7702-own-key-only
format: 2
title: Account's batch logic accepts only its own key once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; as real code its own signatures stop counting and its ETH is locked.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5b61e0d295bf5fa5aced5c3e34a1e837e1f2a85'
  code: verified
  code_url: https://etherscan.io/address/0x9d84c6044916078cd445562e4f7f4d711bcb5661#code
  copies: 802
  family: '0x84d3dc7e2ecd38a133d655924103f3fcc963dde072cc04dc35a712d23a38cfc5'
value:
  usd: 17
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH out, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xa5b61e0d295bf5fa5aced5c3e34a1e837e1f2a85'
  is: delegation
  target: '0x9d84c6044916078cd445562e4f7f4d711bcb5661'
  says: the account delegates to BatchCallAndSponsor through EIP-7702
  for:
  - action
  - justification
  - what
  - whose
- id: recover
  source: '0x9d84c6044916078cd445562e4f7f4d711bcb5661'
  file: src/BatchCallAndSponsor.sol
  line: 67
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: execute recovers the batch signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: self
  source: '0x9d84c6044916078cd445562e4f7f4d711bcb5661'
  file: src/BatchCallAndSponsor.sol
  line: 68
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x9d84c6044916078cd445562e4f7f4d711bcb5661'
  file: src/BatchCallAndSponsor.sol
  lines:
  - 126
  - 131
  has: if (signer == address(this)) {
  says: isValidSignature approves only signatures of the account's own key
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5b61e0d295bf5fa5aced5c3e34a1e837e1f2a85'
  is: '9473965791514000'
  says: the account holds about 0.0095 ETH
  for:
  - action
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5b61e0d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to BatchCallAndSponsor (0x9d84c604, verified): a batch runs only
    on a signature that recovers to the account itself (all gas, no ERC-1271); nothing breaks while delegated (the
    family''s replay passes under EIP-8151). As real code its 0.0095 ETH would lock. Re-rated from LOW to INFORMATIONAL
    PQ-20, impact funds-locked. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok on the node: the account is an EIP-7702 delegation to BatchCallAndSponsor, whose execute (lines 67-68) and isValidSignature (126-131) accept only the account's own key, and the account holds ETH. PQ-20, migration-notice, INFORMATIONAL, funds-locked and the action follow the pattern's rule."
  claims: "f10286d0389060fb82b3245453414bfa0b5988afc41667a3fe9039451a32a13c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 802, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "18d5665438e96351ca4e4eab8d514adb40e05483b5da0f762fb63a117a627ad2"
related: []
---

## What happens

This account delegates to batch-call logic that runs a batch when the signature recovers to the account itself and approves messages the same way. As a delegation this keeps working. If the account takes this logic as real code, its signatures stop counting and the ETH it holds is locked.

## Evidence

- [execute](https://etherscan.io/address/0x9d84c6044916078cd445562e4f7f4d711bcb5661#code) requires the recovered signer to equal the account's own address.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to BatchCallAndSponsor. execute(calls, signature) recovers an EIP-191 hash of nonce and calls (line 67) and requires recovered == address(this) (line 68). isValidSignature (lines 126-130) returns the ERC-1271 magic value only when the recovered address is the account itself. execute(calls) without signature requires msg.sender == address(this) (line 80), a call the account can make only by sending its own transaction. No stored key or other signer exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 802 accounts delegate to this code.
- Ruled out: an ERC-1271 path or stored key beside the self check: the contract has neither (lines 56-134).
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: the family replay 0x8d3a74a4...: it succeeds under EIP-8151 as a delegation, as expected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 838 -> 802, every account on the delegate at block 26,438,999 (#3670).
