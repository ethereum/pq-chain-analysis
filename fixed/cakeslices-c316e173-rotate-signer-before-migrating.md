---
id: cakeslices-c316e173-rotate-signer-before-migrating
format: 2
title: 'CakeSlices: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No sliced cake is whitelisted, so no mint is signed. If the owner whitelists one, a signer with real code breaks it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  name: CakeSlices
  code: verified
  code_url: https://etherscan.io/address/0xc316e173eed7a8b49b0a39904432da6dd022c359#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57e9b574fdaab5352b0c5634fcede53d9b498d77'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  file: CakeSlices.sol
  line: 1655
  has: require(recover(hash,signature) == signer, "Invalid Signature");
  says: mintSlice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  file: CakeSlices.sol
  line: 1555
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: signer()(address)
  is: '0x5fb0cb478cda3e95467045f7a256094094fa19e1'
  says: The signer it keeps in storage is 0x5fb0cb478cda3e95467045f7a256094094fa19e1 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5fb0cb478cda3e95467045f7a256094094fa19e1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: whitelist-condition
  source: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  file: CakeSlices.sol
  line: 1653
  has: if (inWhitelistState(tokenId)) {
  says: mintSlice checks the signature only for a cake in its whitelist state
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sliced-condition
  source: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  file: CakeSlices.sol
  line: 1636
  has: require(_cake.sliced, "The cake has not been cut");
  says: mintSlice needs a sliced cake
  for:
  - what
  - evidence-1
  - notes
- id: cake-0
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 0
  is:
  - false
  - true
  - '0'
  - '0'
  says: Cake 0 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
  - evidence-3
  - justification
  - what
- id: cake-1
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 1
  is:
  - true
  - false
  - '10'
  - '111'
  says: Cake 1 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-2
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 2
  is:
  - true
  - false
  - '10'
  - '98'
  says: Cake 2 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-3
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 3
  is:
  - true
  - false
  - '11'
  - '141'
  says: Cake 3 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-4
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 4
  is:
  - true
  - false
  - '11'
  - '120'
  says: Cake 4 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-5
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 5
  is:
  - true
  - false
  - '10'
  - '68'
  says: Cake 5 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-6
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 6
  is:
  - true
  - false
  - '10'
  - '59'
  says: Cake 6 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-7
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 7
  is:
  - true
  - false
  - '11'
  - '129'
  says: Cake 7 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-8
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 8
  is:
  - true
  - false
  - '11'
  - '80'
  says: Cake 8 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-9
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 9
  is:
  - true
  - false
  - '29'
  - '98'
  says: Cake 9 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
  - evidence-3
  - justification
  - what
- id: cake-10
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 10
  is:
  - true
  - false
  - '10'
  - '92'
  says: Cake 10 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-11
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 11
  is:
  - true
  - false
  - '11'
  - '73'
  says: Cake 11 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-12
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 12
  is:
  - true
  - false
  - '13'
  - '93'
  says: Cake 12 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-13
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 13
  is:
  - true
  - false
  - '11'
  - '68'
  says: Cake 13 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-14
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 14
  is:
  - true
  - false
  - '31'
  - '68'
  says: Cake 14 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-15
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 15
  is:
  - true
  - false
  - '14'
  - '97'
  says: Cake 15 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-16
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 16
  is:
  - true
  - false
  - '10'
  - '78'
  says: Cake 16 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-17
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 17
  is:
  - false
  - false
  - '0'
  - '0'
  says: Cake 17 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-18
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 18
  is:
  - true
  - false
  - '12'
  - '130'
  says: Cake 18 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-19
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 19
  is:
  - true
  - false
  - '69'
  - '69'
  says: Cake 19 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-20
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 20
  is:
  - true
  - false
  - '11'
  - '85'
  says: Cake 20 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-21
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 21
  is:
  - false
  - false
  - '0'
  - '0'
  says: Cake 21 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-22
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 22
  is:
  - false
  - false
  - '0'
  - '0'
  says: Cake 22 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-23
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 23
  is:
  - false
  - false
  - '0'
  - '0'
  says: Cake 23 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-24
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 24
  is:
  - false
  - false
  - '0'
  - '0'
  says: Cake 24 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: cake-25
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: cakes(uint256)(bool,bool,uint256,uint256)
  args:
  - 25
  is:
  - false
  - false
  - '0'
  - '0'
  says: Cake 25 at the block (sliced, whitelist, supply, maxTokens)
  for:
  - notes
- id: owner-slice-gate
  source: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  file: CakeSlices.sol
  line: 1619
  has: require(_cake.maxTokens != 0, "Max Tokens not specified");
  says: A cake's holder cannot slice it while it has no maximum
  for:
  - notes
- id: whitelist-setter
  source: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  file: CakeSlices.sol
  line: 1588
  has: function toggleWhitelist(uint256 tokenId) external onlyOwner {
  says: The owner can put any cake in its whitelist state
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xc316e173eed7a8b49b0a39904432da6dd022c359'
  fn: owner()(address)
  is: '0x57e9b574fdaab5352b0c5634fcede53d9b498d77'
  says: The owner at the block
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0x57e9b574fdaab5352b0c5634fcede53d9b498d77'
  is: empty
  says: The owner's account has no code
  for:
  - evidence-2
  - notes
- id: owner-live
  nonce: '0x57e9b574fdaab5352b0c5634fcede53d9b498d77'
  min: 1
  says: The owner's account has sent transactions, so it can act
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: signature checked only for whitelisted cakes (line 1653); cake 0 whitelisted but unsliced, sliced cakes not whitelisted; live owner toggleWhitelist (line 1588) reopens it"
  claims: "ccb5c9e4acfbd4a97cfc64d814ab64210ae51b70085db8968dee71542cb7657e"
related: []
---

## What happens

CakeSlices checks an ECDSA signature of its stored signer in mintSlice only for a sliced, whitelisted cake, and none is: the whitelisted cake is not sliced. The owner can whitelist a sliced cake; then a signer with real code breaks it. EIP-7702 delegations still work. setSigner changes the signer.

## Evidence

- [mintSlice](https://etherscan.io/address/0xc316e173eed7a8b49b0a39904432da6dd022c359#code) needs a sliced cake and, for a whitelisted one, recovers the signature with ECDSA against the signer kept in storage.
- [toggleWhitelist](https://etherscan.io/address/0xc316e173eed7a8b49b0a39904432da6dd022c359#code) whitelists a cake; only the owner, [0x57e9…8d77](https://etherscan.io/address/0x57e9b574fdaab5352b0c5634fcede53d9b498d77), an account without code that has sent transactions, can call it.
- At the block [cake 0](https://etherscan.io/address/0xc316e173eed7a8b49b0a39904432da6dd022c359#readContract) is whitelisted but not sliced, with no maximum; cake 9 is sliced, not whitelisted, with 29 of 98 slices minted.

## Reviewer notes

### Mechanism

mintSlice (CakeSlices.sol, line 1630) recovers a signer on line 1655 and tests it on line 1655 against the signer it keeps in storage (signer() returns 0x5fb0cb478cda3e95467045f7a256094094fa19e1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (CakeSlices.sol, line 1555) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintSlice requires a sliced cake (CakeSlices.sol:1636) and recovers only when inWhitelistState(tokenId) (line 1653). Of cakes 0-25 read at the block, cake 0 is the only whitelisted one and is unsliced with maxTokens 0, so its holder cannot slice it (line 1619); cakes 1-16 and 18-20 are sliced and not whitelisted. Cakes above 25 were not read. The owner 0x57e9b574fdaab5352b0c5634fcede53d9b498d77, an account without code that has sent transactions, can toggleWhitelist (line 1588) a sliced cake with room left, such as cake 9 (29 of 98). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states no sliced cake in its whitelist state and how the owner can whitelist one; migration notice and rating stand.
