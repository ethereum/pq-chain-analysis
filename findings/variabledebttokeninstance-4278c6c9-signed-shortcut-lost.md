---
id: variabledebttokeninstance-4278c6c9-signed-shortcut-lost
format: 2
title: Delegation signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses the signed path; the direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4278c6c95a42b7b1df4c18bc3ce38e0720dfc769'
  name: VariableDebtTokenInstance
  code: verified
  code_url: https://etherscan.io/address/0xb2715ba1afc01c977ebc51dbd770e28452d11f70#code
  proxy_of: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve borrowing by a direct approveDelegation call, not by signature, once an account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x4278c6c95a42b7b1df4c18bc3ce38e0720dfc769'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b2715ba1afc01c977ebc51dbd770e28452d11f70'
  says: the implementation slot names the code this address runs
  for:
  - proxy_of
- id: name
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/instances/VariableDebtTokenInstance.sol
  line: 6
  has: contract VariableDebtTokenInstance is VariableDebtToken
  says: the contract's declaration
  for:
  - name
- id: sig
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 65
  has: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: the signed path compares the recovered address with the delegator
  for:
  - evidence-1
  - justification
  - what
- id: twin
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 38
  has: function approveDelegation(address delegatee, uint256 amount) external override {
  says: the direct call approves for the caller
  for:
  - action
  - justification
- id: supply
  call: '0x4278c6c95a42b7b1df4c18bc3ce38e0720dfc769'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
- id: good
  call: '0x4278c6c95a42b7b1df4c18bc3ce38e0720dfc769'
  data: '0x0b52d558000000000000000000000000e53bca4387c808edb18903ffeccc74ffb737acde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c71cc8bc2e6565ca1811ec60d7bb8a408870c82a70e8bca763d674dd9862224fa16f61c8ee382e12d4071f47e5bc4337fb8b5acf9887a0964e7c1023ee2ca2ea4'
  is: ''
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: badnostub
  call: '0x4278c6c95a42b7b1df4c18bc3ce38e0720dfc769'
  data: '0x0b52d558000000000000000000000000e53bca4387c808edb18903ffeccc74ffb737acde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b1d15540db7c7d7bd8d0a577906de18d3e996a9221ee42bcb5980c5aeb08bf9ac3a84aecb446b754310642106eaed657dca368346c6a9a58bc98b7e6d4f3503e5'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739'
  says: a bad signature is refused
  for:
  - notes
- id: badstub
  call: '0x4278c6c95a42b7b1df4c18bc3ce38e0720dfc769'
  data: '0x0b52d558000000000000000000000000e53bca4387c808edb18903ffeccc74ffb737acde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b1d15540db7c7d7bd8d0a577906de18d3e996a9221ee42bcb5980c5aeb08bf9ac3a84aecb446b754310642106eaed657dca368346c6a9a58bc98b7e6d4f3503e5'
  override:
    '0xe53bca4387c808edb18903ffeccc74ffb737acde':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739'
  says: the same bad signature is refused with code that answers the magic value at the delegator
  for:
  - what
- id: direct
  call: '0x4278c6c95a42b7b1df4c18bc3ce38e0720dfc769'
  data: '0xc04a8a1000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe53bca4387c808edb18903ffeccc74ffb737acde'
  override:
    '0xe53bca4387c808edb18903ffeccc74ffb737acde':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  says: the direct call runs from an address holding that code
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4278c6c9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegationWithSig requires delegator == ecrecover (DebtTokenBase.sol:65), no ERC-1271 (badstub reverts like badnostub), direct approveDelegation runs, valid signature accepted at the block"
  claims: "1185994ef655a59d4e9e96765d6f6e7072212d68a9fec25414dab17eadf8ee01"
related: []
---

## What happens

The delegationWithSig function recovers the signer with ecrecover and sets a borrow allowance. A holder whose account takes real code is not accepted; a direct approveDelegation call from it still runs. An EIP-7702 delegation is not covered here. Total supply reads 0; a valid signature is accepted.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0x4278c6c95a42b7b1df4c18bc3ce38e0720dfc769#code) compares the recovered address with the delegator.

## Reviewer notes

### Mechanism

sig recovers the delegator with ecrecover; twin is the direct approveDelegation; good accepts a valid signature, badnostub and badstub revert alike when the owner address holds code answering the ERC-1271 magic value; direct runs from such an address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: badstub reverts like badnostub with a stub at the owner that answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
