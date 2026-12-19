---
id: aggregatorvaulthook-7e8372ee-rotate-signer-before-migrating
format: 2
title: Vault hook's rebalances stop if its curator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the curator moves to code without ERC-1271; the owner can name a new curator after two days.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  name: "AggregatorVaultHook"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e8372eeda9938b8f851abbf436af788e77ce888#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x8db6f549d141271e8c328836863ed4f94c34ce9f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Name a new curator with proposeCurator, or give the curator's new code ERC-1271, before it migrates.
evidence_level: source
checks:
- id: sig
  source: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  file: src/CuratedVaultHook.sol
  line: 559
  has: "if (!RebalanceLib.isValidSignature(curator, intentHash, signature)) revert InvalidSignature();"
  says: a rebalance intent must carry the stored curator's signature
  for: [what, evidence-1]
- id: rebalance
  source: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  file: src/CuratedVaultHook.sol
  line: 510
  has: "function rebalance(RebalanceIntent calldata intent, bytes calldata signature) external nonReentrant {"
  says: anyone sends a signed intent through rebalance
  for: [what]
- id: lib
  source: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  file: src/libraries/RebalanceLib.sol
  line: 244
  has: "return SignatureChecker.isValidSignatureNow(signer, digest, signature);"
  says: the library checks it with OpenZeppelin's SignatureChecker
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  file: lib/v4-core/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines: [22, 26]
  has: "(address recovered, ECDSA.RecoverError error, ) = ECDSA.tryRecover(hash, signature);"
  says: that version (5.0) tries ecrecover first and falls back to the signer's ERC-1271
  for: [what, justification, evidence-1]
- id: propose
  source: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  file: src/CuratedVaultHook.sol
  line: 355
  has: "function proposeCurator(address newCurator) external onlyOwner {"
  says: the owner names a new curator
  for: [action, justification, evidence-2]
- id: withdraw
  source: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  file: src/CuratedVaultHook.sol
  line: 486
  has: "function withdraw(uint256 shares, uint256 amount0Min, uint256 amount1Min, address recipient)"
  says: withdrawals take no signature
  for: [notes]
- id: curator
  call: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  fn: curator()(address)
  is: "0x8db6f549d141271e8c328836863ed4f94c34ce9f"
  says: the curator
  for: [what, evidence-2]
- id: owner
  call: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  fn: owner()(address)
  is: "0x8db6f549d141271e8c328836863ed4f94c34ce9f"
  says: the owner is the same account
  for: [action, justification]
- id: delay
  call: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  fn: curatorDelay()(uint32)
  is: "172800"
  says: a named curator takes over after two days
  for: [justification, evidence-2]
- id: curator-eoa
  code: "0x8db6f549d141271e8c328836863ed4f94c34ce9f"
  is: empty
  says: the curator has no code at the block
  for: [notes]
- id: propose-owner
  call: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  fn: proposeCurator(address)()
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0x8db6f549d141271e8c328836863ed4f94c34ce9f"
  is: ""
  says: the owner's proposeCurator goes through at the block
  for: [action, justification]
- id: propose-stranger
  call: "0x7e8372eeda9938b8f851abbf436af788e77ce888"
  fn: proposeCurator(address)()
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: anyone else is refused (NotOwner)
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread as a second reader: rebalance needs the curator signature (ECDSA, then the curator ERC-1271), the owner can name a new curator, withdrawals take no signature; matches the migration notice."
  claims: "2faffaef458f6272af75143f1a192348f9ea636c3a9ada6062624344242f9e1e"
related: []
---

## What happens

This Uniswap v4 vault hook moves its range only on an intent its curator signs, checked with
ecrecover first and the curator's ERC-1271 second. If the curator's account takes code that does not answer
ERC-1271, rebalances stop until the owner names a new curator; withdrawals need no signature.

## Evidence

- [rebalance](https://etherscan.io/address/0x7e8372eeda9938b8f851abbf436af788e77ce888#code) accepts an intent only with the curator's signature, through OpenZeppelin 5.0's SignatureChecker.
- [The hook](https://etherscan.io/address/0x7e8372eeda9938b8f851abbf436af788e77ce888#readContract) names one curator, also its owner; a new curator takes over two days after the owner names it.

## Reviewer notes

### Mechanism

The address runs AggregatorVaultHook itself (verified). rebalance (CuratedVaultHook line 510) calls _check, which requires
RebalanceLib.isValidSignature(curator, ...) (line 559); RebalanceLib (line 244) calls OpenZeppelin 5.0's
SignatureChecker.isValidSignatureNow, which tries ECDSA recovery first and falls back to the curator's ERC-1271
(lines 22-26). Under EIP-8151 a curator with real code is not recovered, so only an ERC-1271 answer from its new code
keeps intents valid. The owner calls proposeCurator (line 355) and anyone calls appointCurator once curatorDelay
has passed. withdraw (line 486) needs no signature, so nothing is locked.

### Checks

- Header facts at block 26,590,000; row 448 of the post-snapshot proxy rows (#524), family `0x8a31f4b1` (the shared
  RebalanceLib library the scan flagged); the five hooks of that family each run their own code, one card each.
- The curator and owner is one account with no code (nonce 189). The owner's proposeCurator returns at the block; a
  stranger's reverts NotOwner.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified hook (task #561).
