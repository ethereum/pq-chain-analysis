---
id: contract-0077e513-7702-own-key-only
format: 2
title: Otim account's signed instructions stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0077e513e9c03a4c243de9cbb0b8f74351922d5e'
  code: verified
  code_url: https://etherscan.io/address/0x23e5f9c457a69ce776d20a8fe812a6701d66fce8#code
  copies: 77
  family: '0x749146a2b6ed1ded54cf1fe86a6e1da845bd22c8bd2403a351d813b938dedb4a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x0077e513e9c03a4c243de9cbb0b8f74351922d5e'
  is: delegation
  target: '0x23e5f9c457a69ce776d20a8fe812a6701d66fce8'
  says: the account's code is an EIP-7702 delegation to the verified OtimDelegate logic
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x0077e513e9c03a4c243de9cbb0b8f74351922d5e'
  is: 1
  says: the account has sent one transaction
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0077e513e9c03a4c243de9cbb0b8f74351922d5e'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: exec
  source: '0x23e5f9c457a69ce776d20a8fe812a6701d66fce8'
  file: src/OtimDelegate.sol
  lines:
  - 110
  - 114
  has: if (signer != address(this)) revert InvalidSignature(instructionId);
  says: an instruction runs only on the account's own signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deact
  source: '0x23e5f9c457a69ce776d20a8fe812a6701d66fce8'
  file: src/OtimDelegate.sol
  lines:
  - 168
  - 171
  has: if (signer != address(this)) revert InvalidSignature(deactivation.instructionId);
  says: a cancellation needs the account's own signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x23e5f9c457a69ce776d20a8fe812a6701d66fce8'
  file: src/OtimDelegate.sol
  lines:
  - 76
  - 79
  has: 'return signer == address(this) ? this.isValidSignature.selector : bytes4(0);'
  says: ERC-1271 accepts only the account's own ECDSA signature
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0077e513-7702, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeInstruction (OtimDelegate.sol lines 83-150) recovers the EIP-712 instruction hash with
    ECDSA.tryRecover on the first execution and reverts unless the signer equals address(this). deactivateInstruction
    (lines 155-175) does the same for a cancellation. isValidSignature (lines 73-80) answers ERC-1271 only for the
    account''s own ECDSA signature. No stored key or other signer stands beside it. INFORMATIONAL PQ-20 (was LOW),
    as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to OtimDelegate verified on the node; executeInstruction, deactivateInstruction and isValidSignature accept only signer == address(this) with no other key, matching PQ-20 as an INFORMATIONAL migration notice; impact liveness fits an account holding no value."
  claims: "db4f15bb4ca6047fba6a6e158f408010b86df5fb86f93fd657eb0d593e4de03e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 77, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "fcc1ca5a4b9e43ad44084ff05d674a36dcb0f3613e2ec537d4da1f4c443769b2"
related: []
---

## What happens

This account delegates to Otim's account logic, which runs instructions and cancels them only when the signature recovers to the account itself. As a delegation this keeps working; if the account took this logic as real code, its own signatures would stop counting.

## Evidence

- [executeInstruction](https://etherscan.io/address/0x23e5f9c457a69ce776d20a8fe812a6701d66fce8#code) reverts unless the recovered signer is the account itself.
- [deactivateInstruction](https://etherscan.io/address/0x23e5f9c457a69ce776d20a8fe812a6701d66fce8#code) and [isValidSignature](https://etherscan.io/address/0x23e5f9c457a69ce776d20a8fe812a6701d66fce8#code) accept only the account's own signature.
- [The account](https://etherscan.io/address/0x0077e513e9c03a4c243de9cbb0b8f74351922d5e) holds an EIP-7702 delegation to this logic and no ETH.

## Reviewer notes

### Mechanism

executeInstruction (OtimDelegate.sol lines 83-150) recovers the EIP-712 instruction hash with ECDSA.tryRecover on the first execution and reverts unless the signer equals address(this). deactivateInstruction (lines 155-175) does the same for a cancellation. isValidSignature (lines 73-80) answers ERC-1271 only for the account's own ECDSA signature. No stored key or other signer stands beside it.

### Checks

- Header facts: this address alone, at block 26,438,999; 77 accounts delegate to this code.
- Ruled out: an ERC-1271 path for a signer with code: the account itself is the signer, and isValidSignature only recovers ECDSA (lines 73-80).
- Ruled out: a fixed gas amount: the recovery goes through ECDSA.tryRecover, which forwards all gas.
- Ruled out: a break with nobody migrating: as a delegation the account still recovers under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 78 -> 77, every account on the delegate at block 26,438,999 (#3670).
