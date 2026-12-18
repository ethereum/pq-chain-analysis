---
id: rootchain-18c3a22f-signature-rechecked
format: 2
title: "Plasma payees cannot exit received coins once a payer's account takes real code"
status: candidate
severity: HIGH
justification: "Every exit re-checks the last owner's signature; once that account takes real code, no coin can leave the chain."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  name: "RootChain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have users exit received coins and deposits before any payer's account moves to real code; no upgrade path exists."
evidence_level: source
checks:
- id: exit-last-owner
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [1215, 1215]
  has: 'require(exitingTxData.hash.ecverify(signature, prevTxData.owner), "Invalid signature");'
  says: a spend exit recovers, again at exit time, the exiting spend's signature and requires it to match the previous owner, the payer
  for: [what, evidence-1, justification]
- id: exit-caller
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [802, 802]
  has: "require(msg.sender == exitingTxBytes.getOwner());"
  says: only the exiting transaction's owner, the payee, can start the exit
  for: [what]
- id: deposit-own-sig
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [1194, 1194]
  has: 'require(txData.hash.ecverify(signature, txData.owner), "Invalid signature");'
  says: a deposit exit needs the depositor's own signature over the deposit transaction to recover
  for: [what, justification]
- id: ecrecover-precompile
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [283, 287]
  has: "return ecrecover("
  says: the recovery calls the ecrecover precompile only, so a signer whose account has real code recovers to nothing
  for: [what, evidence-2]
- id: challenge-after-sig
  source: "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  file: RootChain.sol
  lines: [1114, 1114]
  has: 'require(txData.hash.ecverify(signature, coins[slot].exit.prevOwner), "Invalid signature");'
  says: the after-exit challenge also needs the previous owner's signature to recover, so no challenge survives either
  for: [notes]
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc"
  is: "0"
  says: the contract holds 0 ETH at the block
  for: [evidence-3, what]
sources:
- who: "parithosh:01a25f3a-cd7a (Zhipu GLM)"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The chain pays an exit only after recovering, at exit time, the previous owner's signature over the exiting spend; a deposit exit needs the depositor's own signature. Once that account takes real code the recovery fails and the coin can never leave. Any deposit would lock.

## Evidence

- [startExit](https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code) recovers, again at exit time, the exiting spend's signature and requires it to match the previous owner (lines 802, 1215).
- [recover](https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code) calls the ecrecover precompile only (lines 283-287); a signer whose account has real code recovers to nothing.
- The [contract](https://etherscan.io/address/0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc#code) holds 0 ETH at the block; a coin deposited later could leave only through the same exit checks.

## Reviewer notes

### Mechanism

A payee exits a received coin with startExit (lines 792-806): only the exiting transaction's owner (the recipient) may call it (line 802), and doInclusionChecks (lines 827-849) branches on the block type. A spend exit runs checkBothIncludedAndSigned (lines 1198-1225), which requires the exiting spend's signature to recover to the previous transaction's owner, the payer (line 1215); a deposit exit runs the deposit check (lines 1190-1196), which requires the depositor's own signature (line 1194). Both recover through ECVerify.ecverify (lines 290-292) to recover (lines 264-288), which calls the ecrecover precompile only (line 283) — no ERC-1271 and no code lookup. Under EIP-8151, once the payer's or depositor's account has real code, that recovery fails, every exit reverts, and no coin can leave the chain. The challenges die the same way: challengeAfter requires the challenging transaction to be signed by the exit's previous owner (line 1114), and the direct-spend challenge by the exit's owner (line 1121).

Not a proxy, no upgrade path (scaffold checks). Difference from the settled PlasmaMVP card (0x0cdd78c3, PQ-15 CRITICAL, funds-loss): there the deposit owner exits by a direct call and its challenge dies, so the payer can still take the spent deposit. Here even the payer's own exit needs its signature to recover, so nothing moves and the value locks — HIGH funds-locked, not CRITICAL.

### Checks

- eth_getCode at block 26,650,000: 16,627 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x18c3a22f94ceeea7eee9cbcdc75b12b1450c14bc: verified, name RootChain
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Only ETH balances were read at the block (0 on all three RootChain deployments of this compilation: this address, 0x2564e6f956b7f6d809d6d71c8dafbcfba776f804, 0x79cef9d439d8717b038d130bdbe9cc3de40bd7dc); deposits of unpriced tokens are not established.
- No team is known; the code resembles the 2018 kfichter/plasma-mvp RootChain but no project is established.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
