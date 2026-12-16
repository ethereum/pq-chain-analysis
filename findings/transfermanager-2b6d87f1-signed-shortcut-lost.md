---
id: transfermanager-2b6d87f1-signed-shortcut-lost
format: 2
title: Wallet owners whose accounts take real code lose relayed transfers here
status: candidate
severity: INFORMATIONAL
justification: Only relayed calls and signed messages stop for an owner with real code; direct calls from the owner
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  name: TransferManager
  code: verified
  code_url: https://etherscan.io/address/0x2b6d87f12b106e1d3fa7137494751566329d1045#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call this module directly from the owner account, not through signed relayed calls, before moving that account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  file: TransferManager.sol
  line: 478
  has: return ecrecover(_signedHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  file: TransferManager.sol
  lines:
  - 595
  - 596
  has: return isOwner(_wallet, signer);
  says: the recovered address must be the wallet's owner
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  file: TransferManager.sol
  lines:
  - 378
  - 380
  has: (success,) = address(this).call(_data);
  says: execute runs the relayed call only after validateSignatures passes
  for:
  - evidence-1
  - what
- id: direct
  source: '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  file: TransferManager.sol
  line: 227
  has: require(msg.sender == address(this) || isOwner(_wallet, msg.sender)
  says: owner actions accept a direct call from the wallet's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  file: TransferManager.sol
  lines:
  - 1006
  - 1015
  has: onlyWalletOwner(_wallet)
  says: transferToken is guarded by onlyWalletOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  file: TransferManager.sol
  lines:
  - 1293
  - 1296
  has: 'require(isOwner(BaseWallet(msg.sender), signer), "TM: Invalid signer");'
  says: the wallet's signed-message answer requires the ecrecover result to be the owner
  for:
  - what
- id: reg
  call: '0xc17d432bd8e8850fd7b32b0270f5afac65db0105'
  fn: isRegisteredModule(address)(bool)
  args:
  - '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  is: 'true'
  says: the module registry this module reads still lists it
  for:
  - notes
- id: regslot
  storage: '0x2b6d87f12b106e1d3fa7137494751566329d1045'
  slot: '0x0'
  is: '0x000000000000000000000000c17d432bd8e8850fd7b32b0270f5afac65db0105'
  says: slot 0 (registry) points to that registry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2b6d87f1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 (signed-shortcut-lost): Argent TransferManager relayed execute and ERC-1271 answers
    need the wallet owner''s ECDSA signature; every action also accepts a direct call from the owner (onlyWalletOwner,
    line 227); candidate: which wallets enable it is open. INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "9dbba9c5a91dee42615db7293fdae3ce90c259b87cd88b8979c0a6db8e71b23e"
related: []
---

## What happens

This wallet module moves a wallet's funds when the wallet's owner calls it, or when a relayer brings the owner's ECDSA signature. An owner whose account takes real code loses relayed calls and the wallet's signed-message answers; direct calls still work.

## Evidence

- [execute](https://etherscan.io/address/0x2b6d87f12b106e1d3fa7137494751566329d1045#code) runs a relayed call only if the ECDSA signer equals the wallet's owner.
- [transferToken](https://etherscan.io/address/0x2b6d87f12b106e1d3fa7137494751566329d1045#code) and the other actions also accept a direct call from the wallet's owner.

## Reviewer notes

### Mechanism

execute (lines 360-386) builds the signed hash, checks the incremental nonce (checkAndUpdateNonce), requires the relayed data to target the same wallet, requires one 65-byte signature, then validateSignatures (lines 585-597) recovers it with ecrecover (recoverSigner, line 478) and compares it with wallet.owner() (isOwner, line 274). On a match it calls itself with the data; every owner action (transferToken, approveToken, callContract, approveTokenAndCallContract, addToWhitelist, removeFromWhitelist, cancelPendingTransfer, changeLimit, disableLimit, addModule) is guarded by onlyWalletOwner (line 227), which accepts the module itself or msg.sender == owner, plus onlyWhenUnlocked (a per-wallet guardian lock). So the owner reaches the same acts by a direct call. isValidSignature (lines 1293-1298), which the wallet forwards by static call after init, recovers with ecrecover and requires the owner; it has no other branch. The owner key itself is changed by other modules of the wallet, not by this one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: recoverSigner calls ecrecover as a Solidity builtin with all remaining gas (line 478).
- Ruled out: an ERC-1271 path for owners with code: validateSignatures and isValidSignature only compare the ecrecover result with owner() (lines 595-596, 1295-1296).
- Ruled out: a closed path: the module is still registered in the registry it reads (call reg), so wallets can still add and use it; activity is zero in the 90 days to the block.

### Questions

- Which wallets have this module authorised at block 26,438,999 (its ModuleInitialised events, or the wallets' AuthorisedModule events), and do any of them hold funds?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
