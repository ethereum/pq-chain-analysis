---
id: l1nativetokenpredicate-3ca373f5-rotate-signer-before-migrating
format: 2
title: LightLink ETH bridge validators must swap keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A validator on real code stops counting; the registry's multisig can swap that validator out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ca373f5ecb92ac762f9876f6e773082a4589995'
  name: L1NativeTokenPredicate
  project: lightlink
  code: verified
  code_url: https://etherscan.io/address/0x468b89d930ca7974196d7195033600b658011756#code
  proxy_of: '0x468b89d930ca7974196d7195033600b658011756'
  copies: 2
  family: 773d9925f40b961b68dace546d3283ae
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator in the registry (modifyValidators, removeValidators) before its account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x468b89d930ca7974196d7195033600b658011756'
  file: contracts/bridge/v2/core/L1/predicates/L1NativeTokenPredicate.sol
  line: 163
  has: address signer = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: listed
  source: '0x468b89d930ca7974196d7195033600b658011756'
  file: contracts/bridge/v2/core/L1/predicates/L1NativeTokenPredicate.sol
  lines:
  - 164
  - 165
  has: validValidator(signer)
  says: the recovered address must match the listed validator and be registered
  for:
  - evidence-1
  - justification
  - what
- id: power
  source: '0x468b89d930ca7974196d7195033600b658011756'
  file: contracts/bridge/v2/core/L1/predicates/L1NativeTokenPredicate.sol
  line: 181
  has: require(cumulativePower >= _powerThreshold
  says: the summed power must reach the threshold
  for:
  - what
- id: threshold
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  fn: consensusPowerThreshold()(uint256)
  is: 80
  says: the registry's threshold is 80
  for:
  - what
- id: validators
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  fn: getValidators()((address,uint256)[])
  is:
  - - '0x12ece4aa73ee8ea958be327dae41dd785c997118'
    - 40
  - - '0x6f933814903561f79137099587737dfb24c6e86d'
    - 20
  - - '0xb44c32dd1ec374224eed43fd827ebe64db16b0df'
    - 20
  - - '0xab0ddc4b1fc1f24d4f7f67ab87b5dd8e5e0c5ac9'
    - 40
  - - '0xc8225ca10f570d4d7ad6cdb6f0bfeb683dc7c938'
    - 40
  says: five validators hold 40, 20, 20, 40 and 40 power, 160 in all
  for:
  - what
- id: val1
  code: '0x12ece4aa73ee8ea958be327dae41dd785c997118'
  is: empty
  says: validator 1 has no code
  for:
  - what
- id: val2
  code: '0x6f933814903561f79137099587737dfb24c6e86d'
  is: empty
  says: validator 2 has no code
  for:
  - what
- id: val3
  code: '0xb44c32dd1ec374224eed43fd827ebe64db16b0df'
  is: empty
  says: validator 3 has no code
  for:
  - what
- id: val4
  code: '0xab0ddc4b1fc1f24d4f7f67ab87b5dd8e5e0c5ac9'
  is: empty
  says: validator 4 has no code
  for:
  - what
- id: val5
  code: '0xc8225ca10f570d4d7ad6cdb6f0bfeb683dc7c938'
  is: empty
  says: validator 5 has no code
  for:
  - what
- id: paused
  call: '0x3ca373f5ecb92ac762f9876f6e773082a4589995'
  fn: isPaused()(bool)
  is: true
  says: the bridge is paused
  for:
  - evidence-3
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3ca373f5ecb92ac762f9876f6e773082a4589995'
  is: 0
  says: the bridge holds no ETH
  for:
  - what
- id: rotate-modify
  source: '0xc48f0e7c3c4e385ae84b4f678a0482e00208cf3e'
  file: contracts/bridge/v2/core/L1/L1BridgeRegistry.sol
  lines:
  - 56
  - 59
  has: function modifyValidators(address[] memory _validators, uint256[] memory _powers) public requireMultisig
  says: modifyValidators adds a validator or changes its power, for the multisig
  for:
  - action
  - evidence-2
  - justification
- id: rotate-remove
  source: '0xc48f0e7c3c4e385ae84b4f678a0482e00208cf3e'
  file: contracts/bridge/v2/core/L1/L1BridgeRegistry.sol
  lines:
  - 65
  - 68
  has: function removeValidators(address[] memory _accounts) public requireMultisig
  says: removeValidators removes validators, for the multisig
  for:
  - action
  - evidence-2
  - justification
- id: gate
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  fn: removeValidators(address[])()
  args:
  - []
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Multisig required
  says: another caller is refused
  for:
  - action
  - evidence-2
  - justification
- id: multisig-ok
  call: '0x624631881655a310adcf0d1336658cc977609b72'
  data: '0x761c91c10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3345702fea1669efa1e085610a62f89d159bc0c8'
  is: 0x
  says: a call to modifyValidators from the registry's multisig is accepted
  for:
  - action
- id: team
  source: '0x3ca373f5ecb92ac762f9876f6e773082a4589995'
  file: contracts/bridge/bsc/core/proxy/PredicateProxy.sol
  line: 7
  has: // LightLink 2023
  says: the proxy's source carries the LightLink 2023 header
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LightLink ETH bridge validators must swap keys before moving to real code. The bridge releases ETH
    when registered validators holding 80 of 160 power sign with ECDSA. A validator whose account moves to real
    code stops counting; an EIP-7702 delegation keeps working. All five validators are plain accounts, and the bridge
    is paused with no ETH. Replace a validator in the registry (modifyValidators, removeValidators) before its account
    takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter unsure, objections kept as
    the reader''s notes, none a failing part: activity: the card shows $0 held and 0 transactions in 90 days, which
    by AGENTS.md means no finding; the study''s row says 1 call on 2026-09-22 (the multisig''s pause or sweep, internal
    calls). Dossier and row disagree and I could not date the call with a pinned read (multisig emits no logs in
    blocks 26.022M-26.048M); a person must settle whether the card exists; what-3: true, but could add that the
    registry''s multisig itself paused the bridge and swept its ETH (its transactions 20 and 21); not a defect.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 7 of PredicateProxy.sol in the verified source reads \"// LightLink 2023\"."
  claims: "5cb76fbebd3f52a28313cc2a10315a306f73db722124919df358ad978f3e285d"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lightlink: PredicateProxy.sol:7 reads \"// LightLink 2023\"; all 17 checks and the header facts hold on the node"
  claims: "6643e8c95550a9b620015a8cc3b133b2a7c8e0a7db4a18aa1865ed5c762a57c7"
related: []
---

## What happens

The bridge releases ETH when registered validators holding 80 of 160 power sign with ECDSA. A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working. All five validators are plain accounts, and the bridge is paused with no ETH.

## Evidence

- [The signature check](https://etherscan.io/address/0x468b89d930ca7974196d7195033600b658011756#code) recovers each signer with ECDSA and requires a registered validator.
- [The registry](https://etherscan.io/address/0xc48f0e7c3c4e385ae84b4f678a0482e00208cf3e#code) lets its multisig replace validators with modifyValidators and removeValidators.
- [The bridge](https://etherscan.io/address/0x3ca373f5ecb92ac762f9876f6e773082a4589995#readProxyContract) reports isPaused as true at the block.

## Reviewer notes

### Mechanism

syncWithdraw (L1NativeTokenPredicate.sol, lines 65-96) calls _checkValidatorSignatures (151-183): each signature is recovered with ECDSA (line 163), must equal the validator given at the same place in the list (164) and be registered in the bridge registry (165); power from the registry is summed and must reach consensusPowerThreshold (181, threshold read from the registry at line 87). The registry (L1BridgeRegistry.sol) stores the validator set; modifyValidators (56-62) adds a validator or changes its power and removeValidators (65-71) removes one, both only for its multisig. The bridge is paused (isPaused true); toggleIsPaused (107-109) is multisig-only. Owner of the paused flag, upgrades and recovery() is the same multisig.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: _checkValidatorSignatures (lines 151-183) only recovers and compares; no branch on the signer's code.
- Ruled out: a gas amount fixed in the code: the source gives the recovery no gas figure, so no PQ-14 or PQ-18 issue was found here.
- Ruled out: an unused implementation: this address is the proxy; its own state (registry, L2 predicate, paused flag) is set.
- Ruled out: a way to withdraw without validator signatures: the only other ETH exit, recovery() (lines 49-53), needs the multisig.
- Ruled out: the study counts one more address running this code; this card is about this address only.
- Ruled out: who holds the multisig's keys and the validators' keys is not read here; the card does not say.
- Team: line 7 of PredicateProxy.sol in the verified source reads "// LightLink 2023".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
