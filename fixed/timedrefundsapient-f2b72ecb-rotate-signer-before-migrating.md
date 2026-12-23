---
id: timedrefundsapient-f2b72ecb-rotate-signer-before-migrating
format: 2
title: Timed refunds stop if an allowlisted signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an allowlisted signer moves to real code; the allowlist owner can swap that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5'
  name: TimedRefundSapient
  code: verified
  code_url: https://etherscan.io/address/0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5#code
  copies: 3
  family: a4073cfd1ed14c132a58df334f2ff17f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new refund signer to the allowlist and remove the old one before that signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5'
  file: src/autoRecovery/TimedRefundSapient.sol
  line: 72
  has: return ecrecover(hash, v, r, s);
  says: the approval signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5'
  file: src/autoRecovery/TimedRefundSapient.sol
  line: 106
  has: if (signer == address(0)) revert InvalidRecoveredSigner();
  says: a recovery that returns no address is refused
  for:
  - evidence-1
  - what
- id: allowed
  source: '0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5'
  file: src/autoRecovery/TimedRefundSapient.sol
  line: 107
  has: if (!allowlist.isAllowed(signer)) revert SignerNotAllowed(signer);
  says: the recovered signer must be on the allowlist
  for:
  - evidence-1
  - justification
  - what
- id: refund
  source: '0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5'
  file: src/autoRecovery/TimedRefundSapient.sol
  lines:
  - 108
  - 133
  has: if (call.to != destination) revert UnauthorizedTransaction(i);
  says: after the unlock time only transfers to the fixed destination are approved
  for:
  - what
- id: list
  call: '0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5'
  fn: allowlist()(address)
  is: '0x553c782c632e318b22c00706daed6c71c87e362a'
  says: the allowlist this contract asks
  for:
  - evidence-2
  - what
- id: s1
  call: '0x553c782c632e318b22c00706daed6c71c87e362a'
  fn: isAllowed(address)(bool)
  args:
  - '0xa73793b25699b21986af43b0b6a1d4f4bebf54b2'
  is: true
  says: the first signer is allowlisted
  for:
  - evidence-2
- id: s2
  call: '0x553c782c632e318b22c00706daed6c71c87e362a'
  fn: isAllowed(address)(bool)
  args:
  - '0xe0b2e56fc8720382502fadd248bc38f94b3ba188'
  is: true
  says: the second signer is allowlisted
  for:
  - evidence-2
- id: c1
  code: '0xa73793b25699b21986af43b0b6a1d4f4bebf54b2'
  is: empty
  says: the first signer has no code
  for:
  - evidence-2
- id: c2
  code: '0xe0b2e56fc8720382502fadd248bc38f94b3ba188'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: add
  selector: '0x553c782c632e318b22c00706daed6c71c87e362a'
  fn: add(address)
  says: the allowlist has add(address), owner-only in its source
  for:
  - action
  - evidence-2
  - justification
- id: remove
  selector: '0x553c782c632e318b22c00706daed6c71c87e362a'
  fn: remove(address,uint256)
  says: the allowlist has remove(address,uint256), owner-only in its source
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x553c782c632e318b22c00706daed6c71c87e362a'
  fn: owner()(address)
  is: '0x007a47e6bf40c1e0ed5c01ae42fdc75879140bc4'
  says: the allowlist's owner, a live account that can add and remove signers
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x007a47e6bf40c1e0ed5c01ae42fdc75879140bc4'
  is: contract
  says: the owner is a contract wallet, not zero or dead
  for:
  - action
  - justification
- id: addsrc
  source: '0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5'
  file: src/autoRecovery/Allowlist.sol
  line: 37
  has: function add(address addr) external onlyOwner {
  says: in the published allowlist source, only the owner adds a signer
  for:
  - action
  - evidence-2
  - justification
- id: remsrc
  source: '0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5'
  file: src/autoRecovery/Allowlist.sol
  line: 53
  has: function remove(address addr, uint256 index) external onlyOwner {
  says: in the published allowlist source, only the owner removes a signer
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f2b72ecb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TimedRefundSapient: approves a timed refund only when the ECDSA-recovered signer is on its allowlist,
    no ERC-1271 path; two signers listed, neither with code. PQ-17 migration notice, re-rated LOW to INFORMATIONAL:
    it breaks only if a listed key''s account takes real code, and the allowlist owner (a live contract wallet)
    can swap keys first with add and remove. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover then allowlist.isAllowed (TimedRefundSapient.sol:72,105-107), no ERC-1271 path; getAllowed() returns the two codeless signers; add/remove onlyOwner (Allowlist.sol:37,53)"
  claims: "462bb5d7da4a6adf209a4100d14e9140897ccfad89e722faab0d076a406e645d"
related: []
---

## What happens

This contract approves timed refunds out of a smart wallet to a fixed destination when a key on an owner-managed allowlist signs with ECDSA. If that key's account takes real code, no signer is recovered and the refund is refused; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xf2b72ecb5348d0cf0b5387c4649b17c8aa5f43a5#code) recovers the approval with ecrecover and refuses a signer not on the allowlist.
- The [allowlist](https://etherscan.io/address/0x553c782c632e318b22c00706daed6c71c87e362a) has two signers today, both without code; its owner can add and remove keys.

## Reviewer notes

### Mechanism

recoverSapientSignature (lines 89-136) decodes (destination, unlockTimestamp, 64-byte compact signature), recovers the signer of the wallet payload hash with ecrecover (line 72, via line 105), reverts on address zero (line 106) and when allowlist.isAllowed(signer) is false (line 107), then waits for unlockTimestamp and allows only ERC-20 transfers or plain ETH transfers to destination. The allowlist (immutable, 0x553c...362a) is an Ownable list: add and remove are onlyOwner; its owner at the block is 0x007a...0bc4, a minimal proxy wallet contract. Under EIP-8151 a signer whose account has real code recovers zero and the approval reverts; the owner can rotate the key with add and remove.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: recoverSapientSignature has none (lines 89-136).
- Ruled out: a fixed gas amount to the precompile: the Solidity ecrecover builtin forwards the available gas.
- Ruled out: a dead allowlist owner: owner() is a contract wallet (0x007a...0bc4), not zero or dead.
- Ruled out: holdings: the contract holds 0 ETH and is a stateless signer module; funds stay in the wallets that install it, which only event logs or wallet configurations would list.
- Ruled out: use: the dossier records no calls in the 90 days to the block; the notice is filed regardless of activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
