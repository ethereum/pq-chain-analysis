---
id: derivadex-6fb8aa6f-signed-shortcut-lost
format: 2
title: DerivaDEX voters lose signed votes once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Signed votes are ECDSA only, so they stop once a voter's account takes real code; castVote from the
  account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fb8aa6fc6f27e591423009194529ae126660027'
  name: DerivaDEX
  code: verified
  code_url: https://etherscan.io/address/0x6fb8aa6fc6f27e591423009194529ae126660027#code
  copies: 1
value:
  usd: 447215
  basis: held
activity: {}
impact: liveness
action: Tell voters to vote with castVote from their own account, not castVoteBySig, once that account takes real
  code.
evidence_level: bytecode
checks:
- id: route-sig
  call: '0x6fb8aa6fc6f27e591423009194529ae126660027'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x36a7f565'
  is: '0xe69b6d4b28e6627d2c6f054615903dc94be00367'
  says: the diamond routes castVoteBySig(uint128,bool,bytes) to facet 0xe69b6d4b28e6627d2c6f054615903dc94be00367
  for:
  - evidence-1
  - justification
  - what
- id: route-vote
  call: '0x6fb8aa6fc6f27e591423009194529ae126660027'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xdf18e809'
  is: '0xe69b6d4b28e6627d2c6f054615903dc94be00367'
  says: the diamond routes castVote(uint128,bool) to the same facet
  for:
  - action
  - evidence-1
  - justification
  - what
- id: domain
  bytecode: '0xe69b6d4b28e6627d2c6f054615903dc94be00367'
  has: 44445820476f7665726e616e6365
  says: the facet's code holds the text 'DDX Governance', the EIP-712 domain name of the signed vote
  for:
  - what
- id: ecdsa
  bytecode: '0xe69b6d4b28e6627d2c6f054615903dc94be00367'
  has: 6000600185858585604051600081526020016040526040516101f69493929190611064565b6020604051602081039080840390855afa15
  says: the facet's code holds a staticcall to address 1 (the ecrecover precompile) that forwards all remaining
    gas
  for:
  - justification
  - what
- id: sig-cast
  bytecode: '0xe69b6d4b28e6627d2c6f054615903dc94be00367'
  has: 5b6102a4818a8a61039f56
  says: the facet's code jumps from the recovered address to the vote routine at offset 0x39f
  for:
  - justification
  - what
- id: direct-cast
  bytecode: '0xe69b6d4b28e6627d2c6f054615903dc94be00367'
  has: 5b6102ec33838361039f56
  says: the facet's code jumps with CALLER to the same vote routine at offset 0x39f
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xe69b6d4b28e6627d2c6f054615903dc94be00367'
  has: 1626ba7e
  absent: true
  says: the facet's code does not hold the ERC-1271 isValidSignature selector 0x1626ba7e
  for:
  - what
- id: safe-code
  code: '0x433bef14e3bb522e4581f4f61cca1443471eed85'
  is: contract
  says: 0x433bef14e3bb522e4581f4f61cca1443471eed85 holds real code
  for:
  - action
  - evidence-2
  - what
- id: safe-vote
  tx: '0x72b02fc82ffe0827ea21690c5c04f4749c34db51ca4606a7127419b5517c3747'
  to: '0x433bef14e3bb522e4581f4f61cca1443471eed85'
  ok: true
  says: this transaction was sent to 0x433bef14e3bb522e4581f4f61cca1443471eed85 and succeeded
  for:
  - action
  - evidence-2
  - what
- id: vote-log
  logs: '0x6fb8aa6fc6f27e591423009194529ae126660027'
  topic: '0x7fb15dba4e9bcf0025568745d939c347014a2a18e2d2acdc4b5d284a6c73abfe'
  topics:
  - '0x000000000000000000000000433bef14e3bb522e4581f4f61cca1443471eed85'
  - '0x000000000000000000000000000000000000000000000000000000000000000f'
  from: 25504522
  to: 25504522
  count: 1
  says: the diamond logged one vote event with voter 0x433bef14e3bb522e4581f4f61cca1443471eed85 on proposal 15 in
    block 25,504,522
  for:
  - evidence-2
- id: count
  call: '0x6fb8aa6fc6f27e591423009194529ae126660027'
  fn: getProposalCount()(uint128)
  is: '15'
  says: the diamond reports 15 proposals
  for:
  - what
- id: state15
  call: '0x6fb8aa6fc6f27e591423009194529ae126660027'
  fn: state(uint128)(uint8)
  args:
  - '15'
  is: '7'
  says: proposal 15's state is 7 (Executed)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fb8aa6f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (DerivaDEX diamond): castVoteBySig in facet 0xe69b6d4b28e6627d2c6f054615903dc94be00367
    is ECDSA-only, castVote stays open; INFORMATIONAL candidate. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d17c52e90947cda3e97a435f4ff725588e8048f2676b2c2292dcbc22c50e6163"
related: []
---

## What happens

DerivaDEX governance counts votes signed off chain through castVoteBySig with ECDSA only. A voter whose account takes real code loses signed votes; an EIP-7702 delegation keeps working. castVote from the account still counts: a Safe voted so on the 15th and latest proposal, now executed.

## Evidence

- [The diamond](https://etherscan.io/address/0x6fb8aa6fc6f27e591423009194529ae126660027#code) routes castVoteBySig and castVote to [one facet](https://etherscan.io/address/0xe69b6d4b28e6627d2c6f054615903dc94be00367#code), whose code is unverified.
- [A Safe's vote](https://etherscan.io/tx/0x72b02fc82ffe0827ea21690c5c04f4749c34db51ca4606a7127419b5517c3747) on proposal 15 went through castVote from the Safe itself.

## Reviewer notes

### Mechanism

The diamond 0x6fb8aa6fc6f27e591423009194529ae126660027 routes castVoteBySig (0x36a7f565) and castVote (0xdf18e809) to facet 0xe69b6d4b28e6627d2c6f054615903dc94be00367 (unverified; code keccak 0x5c050d92ca7126566e18c74072ac760c51347047c15624217b02ac640c59fddc, 5,573 bytes). castVoteBySig builds an EIP-712 hash with domain name 'DDX Governance', version '1', the chain id and the diamond's address, takes v, r, s from the signature bytes, recovers with a staticcall to the ecrecover precompile forwarding all gas, requires a non-zero result and jumps to the shared vote routine (offset 0x39f) with the recovered address. castVote jumps to the same routine with CALLER. The routine reads votes with getPriorVotes (0x782d6fe1) and emits the VoteCast event. The diamond's own code hash matches the dossier's (0xc190a30c...).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other path for voters with real code in the signed vote: the facet has neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b), and its only other external calls are getPriorVotes and totalSupply reads.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a signature checked later on chain: a signed vote is counted in the same call that recovers it, so this is not a rated issue.
- Ruled out: a closed path: governance is in use (15 proposals; the latest was executed) and the diamond is not paused at the block.
- Ruled out: the diamond's operator attestation (RSA) is a separate card and is not judged here.

### Questions

- Whose is the $447,215 the diamond holds (USDT, USDC, USDtb, COMP): trader deposits, insurance fund stakes, or the operator's? No read here settles it, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
