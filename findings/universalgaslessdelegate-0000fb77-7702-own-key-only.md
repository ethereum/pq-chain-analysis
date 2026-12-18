---
id: universalgaslessdelegate-0000fb77-7702-own-key-only
format: 2
title: Fireblocks delegate signature checks compare with the account's own address
status: candidate
severity: INFORMATIONAL
justification: Its signature checks compare the recovered address with the account itself; a migration notice for
  the key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000fb77025a78b9000a031842b8194fa7204482'
  name: UniversalGaslessDelegate
  project: fireblocks
  code: verified
  code_url: https://etherscan.io/address/0x0000fb77025a78b9000a031842b8194fa7204482#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell accounts using this logic to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: single
  source: '0x0000fb77025a78b9000a031842b8194fa7204482'
  file: src/UniversalGaslessDelegate.sol
  line: 283
  has: require(address(this) == ECDSA.recover(sDigest, signature), LibErrors.UnauthorizedExecution());
  says: a relayed single call runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: batch
  source: '0x0000fb77025a78b9000a031842b8194fa7204482'
  file: src/UniversalGaslessDelegate.sol
  line: 311
  has: require(address(this) == ECDSA.recover(bDigest, signature), LibErrors.UnauthorizedExecution());
  says: a relayed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x0000fb77025a78b9000a031842b8194fa7204482'
  file: src/UniversalGaslessDelegate.sol
  line: 317
  has: require(msg.sender == address(this), LibErrors.UnauthorizedCaller());
  says: without a signature, a batch runs only when the account itself calls
  for:
  - evidence-1
  - what
- id: raw
  source: '0x0000fb77025a78b9000a031842b8194fa7204482'
  file: src/UniversalGaslessDelegate.sol
  lines:
  - 748
  - 749
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: the ERC-1271 check accepts only a signature that recovers the account itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271own
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x1626ba7e95d63ec18102e91cc237fb7e3dc3ee8a81f0cf665610d5187fbb137a5f9e5d5200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cd0a82eb6b9ddd641fe13e1749087619576392d881df2a4e78a358d2b5f7b5d718983af082a0969d77c34b02e935dc25943a6065505cb146b76f636c46b79c601b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef01000000fb77025a78b9000a031842b8194fa7204482'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: an account given the delegation to this logic accepts a hash signed by its own key through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: erc1271other
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  data: '0x1626ba7e95d63ec18102e91cc237fb7e3dc3ee8a81f0cf665610d5187fbb137a5f9e5d52000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000419441960466056cf89bd98f1624db755c4c85a3a1b10413c6f6d789096bfafa49487fa87f6ddc8b50720c3856e0b32b9e495683465c124eac09f330d590ffe18a1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef01000000fb77025a78b9000a031842b8194fa7204482'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x0000fb77025a78b9000a031842b8194fa7204482'
  fn: isPaused()(bool)
  args: []
  is: 'false'
  says: the kill switch is not paused at the block
  for:
  - notes
- id: team
  source: '0x0000fb77025a78b9000a031842b8194fa7204482'
  file: src/UniversalGaslessDelegate.sol
  line: 2
  has: Copyright (C) 2025 Fireblocks <support@fireblocks.com>
  says: the verified source names Fireblocks as its author
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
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
- who: reader-165, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fireblocks UniversalGaslessDelegate logic (EIP-7702 delegate): relayed execute (lines 283, 311)
    and isValidSignature (748-749) accept only the account''s own key; INFORMATIONAL PQ-20 migration notice, impact
    liveness, as on the SDADelegate card. The author''s removal was disputed by the second refuter and redrafted
    as this card; I had dropped an unbacked sentence about what the own key could do as real code. The refuter''s
    remaining objection (no delegating account shown) is kept under Questions, so the card stays a candidate.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (lines 283, 311, 317) and isValidSignature via _isValidRawSignature (748-749) accept only address(this); the override calls confirm own key accepted, other refused"
  claims: "2ffd12bc5ee20d44ec922782638632571b759dc3a3aec1de402685629125a0b1"
related: []
---

## What happens

This EIP-7702 delegate runs a relayed call or batch, and answers ERC-1271, only when the signature recovers to the account itself. Without a signature, only the account itself may call execute. An EIP-7702 delegation keeps recovering under the change.

## Evidence

- Its [execute](https://etherscan.io/address/0x0000fb77025a78b9000a031842b8194fa7204482#code) runs a relayed call or batch only when ECDSA recovers the account itself; otherwise only the account may call it.
- Its [isValidSignature](https://etherscan.io/address/0x0000fb77025a78b9000a031842b8194fa7204482#code) accepts a hash signed by the delegating account's key and refuses one signed by another key.

## Reviewer notes

### Mechanism

UniversalGaslessDelegate is EIP-7702 delegate logic; its functions revert at its own address (onlyProxy, line 138). execute with an opData signature (single call, line 283; batch, line 311) requires address(this) == ECDSA.recover(digest, signature) over an EIP-712 digest binding the calls, nonce, deadline and relayer. Without opData, the batch runs only when msg.sender is the account itself (line 317). isValidSignature (lines 413-414) uses _isValidRawSignature, which accepts only a signature that recovers address(this) (lines 748-749). No stored key, owner or module stands beside the own key. erc1271own and erc1271other run isValidSignature on a throwaway account given the delegation: its own key returns the magic value, another key returns 0xffffffff. execute and isValidSignature also stop while an external kill switch is paused; isPaused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other key path: every signed path compares the recovered address with address(this) (lines 283, 311, 749); the state-override calls show the own key accepted and another key refused.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA forwards all gas to the precompile, and an EIP-7702 delegation keeps recovering under EIP-8151.
- Ruled out: a paused kill switch closing the path: isPaused() returns false at the block.

### Questions

- No account that delegates to this logic (code 0xef0100 followed by this address) is named: the study's table lists none at block 26,438,999, and Blockscout shows no list of delegating accounts. Which accounts delegate here, so that each gets its own row?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
