---
id: idstaking-49e40184-rotate-signer-before-migrating
format: 2
title: 'IDStaking: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its only round ended in 2022. If the owner opens one, a signer with real code stops staking; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  name: IDStaking
  code: verified
  code_url: https://etherscan.io/address/0x49e401841d0b4f5884131d634c1d17a1f7371e41#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26c958dee4d9cca4c106cb0d20f1dacfbdcd5fd2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  file: contracts/IDStaking.sol
  line: 168
  has: address signer = ECDSA.recover(digest, signature);
  says: stakeUsers recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  file: contracts/IDStaking.sol
  line: 170
  has: require(signer == trustedSigner, "Signature not from a trusted signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  file: contracts/IDStaking.sol
  line: 79
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  fn: trustedSigner()(address)
  is: '0x7ba1e5e9d013eae624d274bfbac886459f291081'
  says: The signer it keeps in storage is 0x7ba1e5e9d013eae624d274bfbac886459f291081 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7ba1e5e9d013eae624d274bfbac886459f291081'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: round-condition
  source: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  file: contracts/IDStaking.sol
  lines:
  - 55
  - 58
  has: rounds[roundId].start + rounds[roundId].duration > block.timestamp
  says: stakeUsers needs an existing round that has not ended, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: latest-round
  call: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  fn: latestRound()(uint256)
  is: '1'
  says: one round exists at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-meta
  call: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  fn: fetchRoundMeta(uint256)(uint256,uint256,uint256,string)
  args:
  - '1'
  is:
  - 1662508800
  - 1209600
  - 6150665700000000000037
  - Grants Round 15
  says: round 1 started at 1662508800 (2022-09-07) and lasted 1209600 seconds, so it ended on 2022-09-21
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-inactive
  call: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  fn: isActiveRound(uint256)(bool)
  args:
  - '1'
  is: 'false'
  says: round 1 is not active at the block
  for:
  - what
  - evidence-3
  - notes
- id: round-setter
  source: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  file: contracts/IDStaking.sol
  lines:
  - 85
  - 89
  has: ') external onlyOwner {'
  says: the owner can create a new round with createRound
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x49e401841d0b4f5884131d634c1d17a1f7371e41'
  fn: owner()(address)
  is: '0x26c958dee4d9cca4c106cb0d20f1dacfbdcd5fd2'
  says: the owner can create a round and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x26c958dee4d9cca4c106cb0d20f1dacfbdcd5fd2'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x26c958dee4d9cca4c106cb0d20f1dacfbdcd5fd2'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stakeUsers needs an open round (IDStaking.sol:55-58) then the trustedSigner match (170); round 1 ended 2022; owner can createRound and updateSigner"
  claims: "536d569ffeb3404c12aea4bdc6bca86332e603125c72ac2f4c7c6edfdcf01c86"
related: []
---

## What happens

IDStaking's signed staking, stakeUsers, is dormant: its only round ended in 2022. If the owner creates a new round, stakes need the stored signer's ECDSA signature and fail if that signer takes real code; EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [stakeUsers](https://etherscan.io/address/0x49e401841d0b4f5884131d634c1d17a1f7371e41#code) needs a round that has not ended, then checks an ECDSA signature against the stored signer.
- [createRound and updateSigner](https://etherscan.io/address/0x49e401841d0b4f5884131d634c1d17a1f7371e41#code) open a new round and replace the signer; only the owner can call them.
- The only round ended on 2022-09-21; the owner is [0x26c9…5fd2](https://etherscan.io/address/0x26c958dee4d9cca4c106cb0d20f1dacfbdcd5fd2), an account without code.

## Reviewer notes

### Mechanism

stakeUsers (contracts/IDStaking.sol, line 141) recovers a signer on line 168 and tests it on line 170 against the signer it keeps in storage (trustedSigner() returns 0x7ba1e5e9d013eae624d274bfbac886459f291081). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/IDStaking.sol, line 79) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: latestRound is 1 and round 1 ended on 2022-09-21, so canStakeRound (lines 55-58) refuses every call. The owner, an account without code that has sent transactions, can open a round with createRound (line 85); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the only staking round, ended in 2022, and the owner's createRound that reopens it; migration notice and rating stand.
