---
id: contract-05a15549-7702-own-key-only
format: 2
title: Delegated batch account works only for its own key; real code would lock it
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its EIP-7702 delegation; real code would stop its own-key signature
  from counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05a155496c13b85ea44982b66cd75cf615ede20e'
  code: decompiled
  code_url: code/0x3e0db101312b55602f1810d9082d4edc45a70a41eee9c364c880ab423337d0ed.sol
  copies: 21
  family: '0xc6ce045c1043096f62b3cbdb1744da25efc034c5665bcc6b17d8caff818d0cfb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x05a155496c13b85ea44982b66cd75cf615ede20e'
  is: delegation
  target: '0x14373b86b93bae968876f12057d59675cf1df51b'
  says: the account's code is an EIP-7702 delegation to the batch logic
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownsig
  bytecode: '0x14373b86b93bae968876f12057d59675cf1df51b'
  has: 9050306001600160a01b03166103f682868661077f565b6001600160a01b03161461041d57
  says: the recovered signer is compared with the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x14373b86b93bae968876f12057d59675cf1df51b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered through the ecrecover precompile with all gas forwarded
  for:
  - what
- id: gate
  bytecode: '0x14373b86b93bae968876f12057d59675cf1df51b'
  has: 3330146100e8576040516282b42960e81b
  says: the direct batch entry reverts unless the caller is the account itself
  for:
  - justification
  - what
- id: sel-signed
  selector: '0x14373b86b93bae968876f12057d59675cf1df51b'
  fn: executeGroupsSponsored((address,uint256,bytes)[][],address,uint256,uint256,bytes)
  says: the logic has the signed batch function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05a15549, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: activity: the card says 0 transactions in 90 days while the study row says 14 (last 2026-09-27);
    I could not read incoming calls through the gateway, so left unverified, not a rating fact'
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Delegated batch account works only for its own key; real code would lock it. PQ-20 INFORMATIONAL
    (a migration notice), was LOW. Filed as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to 0x14373b86 and the recovered==account compare, ecrecover and msg.sender==account gate are all confirmed by node bytecode checks; fits PQ-20 as written."
  claims: "19947e74deadbc6ebbab7e5e50c333fedd33d4a9425a76922d8b27cb1d31cd27"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Delegation points to logic that recovers the signature and requires the account itself. All 5 checks re-ran ok on the node at block 26,438,999."
  claims: "ab1f2c6b7020ed1f7f24b68c8dce82d5775fcdf72ea2b7283d5de3bd2d03c79f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 21, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "0be227b2cd4d5acaf7101f35b7269ad66f3231f22f0dbb3d5bc9dbcf20f031c5"
related: []
---

## What happens

This account delegates to batch-execution logic that runs calls only for the account's own signature or its own call. If the account takes real code, that signature stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Delegation](https://etherscan.io/address/0x05a155496c13b85ea44982b66cd75cf615ede20e) points to logic that recovers the signature and requires the account itself.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0x14373b86b93bae968876f12057d59675cf1df51b. Its signed batch entry (selector c136429d) builds an EIP-712 digest with the account address, recovers the signer with ecrecover (all gas forwarded) and reverts unless the recovered address equals the account (bytecode offsets about 0x3e0-0x41d). The direct batch entries (3c5c1829, d1084123) revert unless msg.sender equals the account. Source is unverified; read from bytecode, decompiler as lead.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 accounts delegate to this code.
- Ruled out: no ERC-1271 branch seen in the signed path: the recovered address is compared with the account directly.
- Ruled out: no fixed gas on the recovery: the staticcall forwards GAS, so no PQ-14 card.
- Ruled out: balance and tokens of the account were not read beyond ETH, so nothing is said about what it holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 22 -> 21, every account on the delegate at block 26,438,999 (#3670).
