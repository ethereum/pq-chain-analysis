---
id: ercdice-035afa4d-fixed-gas-recovery
format: 2
title: ERCDICE can never settle a roll once ecrecover needs more than 3,000 gas
status: confirmed
severity: CRITICAL
justification: Every randomness proof check gives ecrecover a fixed 3,000 gas, and nothing can change the code.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x035afa4df29cdae9b0829aea574d3f2e07c09129'
  name: ERCDICE
  code: verified
  code_url: https://etherscan.io/address/0x035afa4df29cdae9b0829aea574d3f2e07c09129#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57874469355598002c59ea87ed6ae3ae5bbf4ee1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: gas
  source: '0x035afa4df29cdae9b0829aea574d3f2e07c09129'
  file: provableAPI_0.5.sol
  line: 1286
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x035afa4df29cdae9b0829aea574d3f2e07c09129'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
- id: cb
  source: '0x035afa4df29cdae9b0829aea574d3f2e07c09129'
  file: ERCDICE_2.sol
  line: 216
  has: require(msg.sender == provable_cbAddress());
  says: only the Provable callback sender delivers a roll's result
  for:
  - what
- id: verify
  source: '0x035afa4df29cdae9b0829aea574d3f2e07c09129'
  file: ERCDICE_2.sol
  lines:
  - 218
  - 225
  has: provable_randomDS_proofVerify__returnCode(
  says: the proof is checked before a roll is settled
  for:
  - what
- id: wd
  source: '0x035afa4df29cdae9b0829aea574d3f2e07c09129'
  file: ERCDICE_2.sol
  lines:
  - 158
  - 171
  has: function withdrawal(address token, uint256 shares) public {
  says: backers withdraw their share without the oracle
  for:
  - what
- id: deposit
  source: '0x035afa4df29cdae9b0829aea574d3f2e07c09129'
  file: ERCDICE_2.sol
  line: 135
  has: function deposit(address token, uint256 amount) payable public {
  says: the house bankroll is deposited by backers
  for:
  - whose
- id: noproxy
  storage: '0x035afa4df29cdae9b0829aea574d3f2e07c09129'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: n1
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: a known Provable sender's count in 2021
  for:
  - what
- id: n2
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n3
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the other known sender unchanged since January 2022
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-035afa4d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: ERCDICE: every Provable proof check gives ecrecover a fixed 3,000 gas, and nothing can upgrade
    it or change that gas, so under EIP-8151 no roll settles: re-rated from MEDIUM to CRITICAL PQ-14 (a fixed gas
    with no update path, whatever it holds); impact liveness, since backers still withdraw without the oracle. Holds
    0 ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover calls address 1 with fixed 3000 gas (provableAPI_0.5.sol:1286); __callback settles only on proof code 0 (ERCDICE_2.sol:216-225); no proxy, owner setters are gas/limits only"
  claims: "8926934e98ed8838cbd42eca27ce43d16e6e06c433b702ab9a235c2d3b81b9fc"
related: []
---

## What happens

ERCDICE settles dice rolls only after it verifies Provable's randomness proof with ecrecover, and gives that recovery a fixed 3,000 gas. Under EIP-8151 the check fails, so no roll settles; backers can still withdraw. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [The proof check](https://etherscan.io/address/0x035afa4df29cdae9b0829aea574d3f2e07c09129#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

__callback (ERCDICE_2.sol 209-219) requires the Provable callback sender and runs provable_randomDS_proofVerify__returnCode; only a zero return code settles the roll. The proof verification calls verifySig (provableAPI 1136-1158), which recovers through safer_ecrecover, a call to address 1 with 3,000 gas (line 1286). Above 3,000 gas per recovery the call fails, the signer does not match and the roll is never settled. The contract has no proxy and no setter for the proof path; the owner only sets callback gas, gas price, max and min pay. withdrawal (158-171) lets backers take their share without the oracle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 slot, no setter for the verifier; setgasforcallback sets the callback gas, not the recovery gas.
- Ruled out: funds locked: withdrawal needs no oracle; the contract held 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
