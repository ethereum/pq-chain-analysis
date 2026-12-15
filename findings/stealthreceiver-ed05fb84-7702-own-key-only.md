---
id: stealthreceiver-ed05fb84-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: confirmed
severity: INFORMATIONAL
justification: The signed claim must recover to the account running the code; no ERC-1271 selector is in the code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed05fb847fa0dee463d37107c56ec082e4385d6a'
  name: StealthReceiver
  code: verified
  code_url: https://etherscan.io/address/0xed05fb847fa0dee463d37107c56ec082e4385d6a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sweep with the account's own key signature before moving an account that runs this code to real code.
evidence_level: source
checks:
- id: name
  source: '0xed05fb847fa0dee463d37107c56ec082e4385d6a'
  file: StealthReceiver.sol
  line: 53
  has: contract StealthReceiver is
  says: the contract is named StealthReceiver
  for:
  - name
  - what
- id: claimeth
  source: '0xed05fb847fa0dee463d37107c56ec082e4385d6a'
  file: StealthReceiver.sol
  lines:
  - 250
  - 253
  has: address signer = _recoverSigner(claimHash, signature); if (signer != stealthAddress) { revert InvalidSignature();
    }
  says: claimETH reverts unless the recovered signer is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claimerc20
  source: '0xed05fb847fa0dee463d37107c56ec082e4385d6a'
  file: StealthReceiver.sol
  lines:
  - 279
  - 282
  has: address signer = _recoverSigner(claimHash, signature); if (signer != stealthAddress) { revert InvalidSignature();
    }
  says: claimERC20 reverts unless the recovered signer is the account itself
  for:
  - action
  - what
- id: erc1271
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  selector: '0xed05fb847fa0dee463d37107c56ec082e4385d6a'
  for:
  - justification
- id: diff-own
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x082e678b00000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d509942c6c35c77c833d744a0de9c545e98ac8784b12dc6e533ea781838ff9a569267a29f0a61fcd43b4b14f4ab0f2339d3cc32a114ac065fe666336b60a57261c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100ed05fb847fa0dee463d37107c56ec082e4385d6a'
  is: 0x
  says: an account given the delegation accepts its own key's signature
  for:
  - action
  - what
- id: diff-other
  call: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  data: '0x082e678b00000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004177bbb265a3978f2be405cbc0b50751a42937519525d3c0c14adf5182a7c8f2216264a34b3df4386008db2f0239ec9a551884a868046435b204a846077e892d1b1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0xef0100ed05fb847fa0dee463d37107c56ec082e4385d6a'
  reverts_with: '0x8baa579f'
  says: the same call with another key's signature reverts with InvalidSignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xed05fb84, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness, per patterns.md PQ-20 (accounts that run this logic
    hold value)'
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code pays out only when the signature
    recovers to the account itself, shown by a differential on an account given only this delegation; the first
    refuter''s one objection was the impact label (funds-locked vs liveness): the delegating accounts'' holdings
    were not read, so the card keeps liveness.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimETH/claimERC20 (StealthReceiver.sol:250-253, 279-282) revert unless recovered signer == address(this); diff-own/diff-other and absent 0x1626ba7e confirm."
  claims: "c48596fda55921ec32e081e3884f682cc85d34b69915ab615c925bdbdd300f91"
related: []
---

## What happens

StealthReceiver's claimETH and claimERC20 pay out only if the signature recovers to the address running the code. An account given this delegation accepts its own key's signature and refuses another key's.

## Evidence

- [claimETH](https://etherscan.io/address/0xed05fb847fa0dee463d37107c56ec082e4385d6a#code) compares the recovered signer with the account itself.

## Reviewer notes

### Mechanism

claimeth and claimerc20 compare the recovered signer with address(this). diff-own and diff-other run the same call on one account given the delegation, changing only the signing key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the selector is absent from the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
