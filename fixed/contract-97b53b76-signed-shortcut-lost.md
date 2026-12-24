---
id: contract-97b53b76-signed-shortcut-lost
format: 2
title: Smart account owner loses user operations if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  code: bytecode
  code_url: https://etherscan.io/address/0x97b53b76f032d2495d1781437185d2a0132e8168#code
  proxy_of: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  copies: 1
  upgradeable: 'yes'
  admin: '0xda893db86a390da6d91beb3df15d34bd121cc6eb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: validate-foreign
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000097b53b76f032d2495d1781437185d2a0132e81680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation whose signature recovers another address fails validation
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: owner
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  fn: owner()(address)
  is: '0xda893db86a390da6d91beb3df15d34bd121cc6eb'
  says: the account's owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0xda893db86a390da6d91beb3df15d34bd121cc6eb'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: exec-owner
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xda893db86a390da6d91beb3df15d34bd121cc6eb'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  data: '0x4f1ef2860000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a69900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xda893db86a390da6d91beb3df15d34bd121cc6eb'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - what
- id: upg-other
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  data: '0x4f1ef2860000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a69900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the account
  for:
  - notes
- id: withdraw-owner
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  data: '0x4d44560d000000000000000000000000da893db86a390da6d91beb3df15d34bd121cc6eb0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xda893db86a390da6d91beb3df15d34bd121cc6eb'
  is: 0x
  says: the owner can call withdrawDepositTo directly
  for:
  - notes
- id: ep
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  fn: entryPoint()(address)
  is: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  says: user operations come through this EntryPoint
  for:
  - notes
- id: nonce
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  fn: nonce()(uint256)
  is: '0'
  says: no user operation has run through the account
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x97b53b76f032d2495d1781437185d2a0132e8168'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: deposit
  call: '0x97b53b76f032d2495d1781437185d2a0132e8168'
  fn: getDeposit()(uint256)
  is: '0'
  says: the account has no EntryPoint deposit
  for:
  - notes
- id: gasfwd
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 5afa
  says: the implementation's static calls forward all remaining gas
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the EntryPoint 0x0576a174... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-97b53b76, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A proxy of the unverified SimpleAccount-style logic 0x4cc8335e (not the family''s parent, 0xcc04f1f4):
    user operations run only when ECDSA recovers the owner, with no ERC-1271 path and no transferOwnership; the
    owner, which has no code, can still call execute, withdrawDepositTo and upgradeToAndCall directly. Moved from
    signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19), kept a candidate because the logic is unverified.
    It holds no ETH and its nonce is 0. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode ECDSA check in the unverified logic 0x4cc8335e, the owner direct execute and upgrade paths with other callers refused, the stored owner, the nonce and the balance. PQ-19 at INFORMATIONAL fits, and the card stays a candidate because the logic is bytecode evidence."
  claims: "e51a28180fa9349d1e2bdf36ab4e56f62fad485afba61130820a27b7896fd8fe"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "977978770540a2ad1b33f326ce1b94fde3eb6589e5d7d03f49e5b6cb839990c9"
related: []
---

## What happens

This account runs user operations signed with ECDSA by its owner, who can also call execute or upgrade it directly. It holds no ETH and has run no user operation. If the owner's account takes real code, it can send its own operation to the EntryPoint: its wallet runs first and vouches.

## Evidence

- [The account](https://etherscan.io/address/0x97b53b76f032d2495d1781437185d2a0132e8168#code) refuses a user operation whose signature recovers another address, and its code has no ERC-1271 branch.
- [The account](https://etherscan.io/address/0x97b53b76f032d2495d1781437185d2a0132e8168#readProxyContract) names its owner, who can call execute directly; anyone else is refused.

## Reviewer notes

### Mechanism

The address is an 845-byte ERC-1967 proxy of 0x4cc8335e, unverified, whose selectors (validateUserOp, execute, executeBatch, upgradeTo, upgradeToAndCall, nonce, entryPoint, addDeposit, withdrawDepositTo) and revert strings ('account: not from EntryPoint', 'account: not Owner or EntryPoint', 'only owner') match eth-infinitism's SimpleAccount with an in-account nonce packed beside the owner in slot 1. validateUserOp, called by its EntryPoint 0x0576a174, returns 1 (failed) for a signature that recovers anyone but the stored owner. execute and withdrawDepositTo accept the owner's direct call and upgradeToAndCall needs the owner, so the owner keeps every act if its signatures stop recovering: a lost signed shortcut. No function other than an upgrade replaces the owner. The account's nonce is 0 and it holds no ETH and no EntryPoint deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the three STATICCALLs in the implementation (offsets 0xb27, 0xec8, 0x190e) all forward GAS.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: PQ-17 as filed (signer replaceable only by upgrade): the owner keeps execute, withdrawDepositTo and upgradeToAndCall by direct call, so only the signed path is lost.
- Ruled out: a locked balance: the account holds 0 ETH and getDeposit is 0 at the block.
- Ruled out: an unused address: the account is initialized (slot 0 is 1, owner set in slot 1); its implementation 0x4cc8335e is a separate address and not this card.
- Ruled out: the EntryPoint's own re-check of pending operations is the EntryPoint's issue, not this account's.
- Covered by the amended text: the signer can be its own bundler: the EntryPoint 0x0576a174... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
