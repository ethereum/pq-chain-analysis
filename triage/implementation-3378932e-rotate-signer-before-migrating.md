---
id: implementation-3378932e-rotate-signer-before-migrating
format: 2
title: "A token bridge can't pay users out if this core's one guardian takes real code"
status: candidate
severity: HIGH
justification: "Users of the bridge on this core couldn't withdraw; only an upgrade the same guardian must sign first prevents it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3378932e90dbf0724edfd470f5b2ead2333d89eb'
  code: bytecode
  code_url: https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code
  proxy_of: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  copies: 4
  family: 3706c4176f5129fc60daf883320d038a
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
unfixed: third-party
action: "Replace the guardian key through a new guardian set before moving that key's account to real code."
evidence_level: source
checks:
- id: ecrecover
  source: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  file: Implementation.sol
  line: 959
  has: address signatory = ecrecover(hash, sig.v, sig.r, sig.s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  file: Implementation.sol
  line: 977
  has: if(signatory != guardianSet.keys[sig.guardianIndex]){
  says: the recovered address is compared with the stored guardian key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  file: Implementation.sol
  line: 1708
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set can be submitted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: currentset
  source: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  file: Implementation.sol
  line: 1827
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: governance messages must be signed by the current guardian set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: index
  call: '0x3378932e90dbf0724edfd470f5b2ead2333d89eb'
  fn: getCurrentGuardianSetIndex()(uint32)
  args: []
  is: '0'
  says: the current guardian set index is 0
  for:
  - what
- id: set0
  call: '0x3378932e90dbf0724edfd470f5b2ead2333d89eb'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - '0'
  is:
  - - '0xe38331ee9c9717ec7c5861b20d95a7dd5a8187cd'
  - 0
  says: set 0 holds one key
  for:
  - what
- id: keycode
  code: '0xe38331ee9c9717ec7c5861b20d95a7dd5a8187cd'
  is: empty
  says: that key's account has no code at the block
  for:
  - justification
  - what
- id: "who-sends"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "Implementation.sol"
  line: 859
  has: "function parseAndVerifyVM(bytes calldata encodedVM) public view"
  says: "anyone can have a signed message checked"
  for:
  - what
  - justification
  - notes
- id: bridge-core
  call: "0xedf0f8d602c44d52bc5c7d53439542493ec60c2f"
  fn: "wormhole()(address)"
  is: "0x3378932e90dbf0724edfd470f5b2ead2333d89eb"
  says: "the token bridge names this core"
  for: [what, justification, evidence-3, notes]
- id: bridge-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xedf0f8d602c44d52bc5c7d53439542493ec60c2f"]
  is: 136321382
  says: "the token bridge holds 136.32 USDC"
  for: [what, notes, justification]
- id: bridge-books
  call: "0xedf0f8d602c44d52bc5c7d53439542493ec60c2f"
  fn: "outstandingBridged(address)(uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 136321382
  says: "the bridge's books show the same USDC as sent to other chains, so it belongs to users"
  for: [what, notes]
- id: bridge-verifies
  source: "0xef0fd41574bcd95f0163e03d77df658c940f9149"
  file: "Bridge.sol"
  line: 496
  has: "wormhole().parseAndVerifyVM(encodedVm);"
  says: "a payout first has the core check the message's signatures"
  for: [what, evidence-3, justification]
- id: core-upgrade
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "Implementation.sol"
  line: 1656
  has: "function submitContractUpgrade(bytes memory _vm) public {"
  says: "the core upgrades itself on a message signed by the current guardian set"
  for: [justification, action, notes]
- id: bridge-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xedf0f8d602c44d52bc5c7d53439542493ec60c2f"]
  is: 10000000000000000
  says: "the token bridge holds 0.01 WETH"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x3378932e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled after the lead''s correction (#2282): whose describes value.usd by its basis; this
    address holds nothing, so whose is empty and the supply read no longer backs it; the text and the other checks
    are as the earlier accepted draft; a new reviewer verdict is recorded.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Messages.sol:116,134 ecrecover vs guardianSet.keys; Governance.sol:79,198 new set needs current index; set 0 holds one key (index 0, expiry 0), key account empty."
  claims: "4f276868398e354f7de415fe004b7f7d3d744dce43af16a501dfcdbb40a2be9f"
related: []
---

## What happens

This message core accepts a message only with an ECDSA signature of its one guardian. The token bridge 0xedf0…0c2f holds users' USDC and pays out only on such messages. If the guardian's account takes real code, no payout passes, and neither does an upgrade or a new guardian set.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code) recovers each signature with ecrecover and compares it with the guardian key at the given index.
- [submitNewGuardianSet](https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code) installs a new set only for a message signed by the current set.
- The [token bridge](https://etherscan.io/address/0xedf0f8d602c44d52bc5c7d53439542493ec60c2f) names this core and pays users only on messages it accepts.

## Reviewer notes

### Mechanism

ecrecover and compare show the recovery and the match against the stored key, with no ERC-1271 branch in those lines. setter and currentset show the replacement path. set0 and index show the stored set; keycode shows the key's account has no code at the block. Any contract or user brings the guardian's signature. A token bridge holding users' money relies on this core: 0xedf0f8d6…0c2f names it as wormhole() and calls parseAndVerifyVM in each payout. It held 136.32 USDC and 0.01 WETH at the block, and its own books show the same USDC as bridged out. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). The core and the bridge can be upgraded, by a message the same guardian signs. An upgrade is an update path even then (AGENTS.md, "Signers who replace their own keys"): HIGH. 

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a key with real code: ecrecover and compare show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: INFORMATIONAL to HIGH: "no contract holding money relies on this core" was wrong; a token bridge with users' USDC does (#6055).
- 2026-12-28: the bridge's WETH is now read; two counts no check showed are dropped (#6034).
