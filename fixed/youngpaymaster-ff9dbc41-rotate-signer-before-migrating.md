---
id: youngpaymaster-ff9dbc41-rotate-signer-before-migrating
format: 2
title: 'YoungPaymaster: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Sponsorship is shut at the block (no signer listed). The owner can add one; a signer with real code then breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  name: YoungPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xff9dbc41559ad67c8d885ac22e41b5a528f3962c#code
  copies: 2
  family: b56869f1959effa2844334071489b306
  upgradeable: 'no'
  admin: '0x0a5ca5762be7c2118197d901a13bba25d0f7b74b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addSigners so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  file: src/paymaster/Paymaster.sol
  line: 416
  has: address recoveredSigner = ECDSA.recover(
  says: _verifySigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  file: src/paymaster/Paymaster.sol
  line: 421
  has: return isAllowedSigner[recoveredSigner];
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  file: src/paymaster/BasePaymaster.sol
  line: 82
  has: function addSigners
  says: addSigners changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-condition
  source: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  file: src/paymaster/Paymaster.sol
  line: 421
  has: return isAllowedSigner[recoveredSigner];
  says: a signature is accepted only when its signer is on the signer list
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: signer-add-write
  source: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  file: src/paymaster/BasePaymaster.sol
  lines:
  - 82
  - 90
  has: function addSigners(address[] memory signers) external onlyOwner { uint256 len = signers.length; require(len > 0, InvalidSigners()); for (uint8 i = 0; i < len; i++) { address signer = signers[i]; isAllowedSigner[signer] = true; emit SignerAdded(signer);
  says: only the owner adds signers, and each addition emits SignerAdded
  for:
  - what
  - action
  - evidence-1
  - justification
  - notes
- id: signer-remove-write
  source: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  file: src/paymaster/BasePaymaster.sol
  lines:
  - 94
  - 102
  has: function removeSigners(address[] memory signers) external onlyOwner { uint256 len = signers.length; require(len > 0, InvalidSigners()); for (uint8 i = 0; i < len; i++) { address signer = signers[i]; isAllowedSigner[signer] = false; emit SignerRemoved(signer);
  says: only the owner removes signers, and each removal emits SignerRemoved
  for:
  - evidence-1
  - notes
- id: signer-added-once
  logs: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  from: 25501137
  count: 1
  has: dead4fa1b9ba4fb3b34ebccd64ce74baf9682ac6
  says: from its creation block to the block, one signer was ever added, 0xdead…2ac6
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: signer-removed
  logs: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  topic: '0x3525e22824a8a7df2c9a6029941c824cf95b6447f1e13d5128fd3826d35afe8b'
  from: 25501137
  count: 1
  has: dead4fa1b9ba4fb3b34ebccd64ce74baf9682ac6
  says: that one signer was removed before the block
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: signer-off
  call: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  fn: isAllowedSigner(address)(bool)
  args:
  - '0xdead4fa1b9ba4fb3b34ebccd64ce74baf9682ac6'
  is: false
  says: the only signer ever added is not on the list at the block, so no signature is accepted
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: no-deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  is: 0
  says: the paymaster holds no deposit in the EntryPoint at the block
  for:
  - notes
- id: owner
  call: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  fn: owner()(address)
  is: '0x0a5ca5762be7c2118197d901a13bba25d0f7b74b'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: no-renounce
  source: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  file: src/core/Ownable.sol
  lines:
  - 15
  - 16
  has: function renounceOwnership() public pure override(Ownable) { revert("Not supported");
  says: ownership cannot be renounced
  for:
  - notes
- id: owner-code
  code: '0x0a5ca5762be7c2118197d901a13bba25d0f7b74b'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x0a5ca5762be7c2118197d901a13bba25d0f7b74b'
  min: 1
  says: the owner's account has sent transactions, so it can add a signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: guard
  source: '0xff9dbc41559ad67c8d885ac22e41b5a528f3962c'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  lines:
  - 63
  - 64
  has: if (owner() != _msgSender()) {
  says: onlyOwner checks only that the caller is the owner and recovers no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySigner (Paymaster.sol:416-421) accepts only isAllowedSigner after ECDSA.recover; owner-only addSigners (BasePaymaster.sol:82) and the cited add/remove txs back the dormant, reopenable path"
  claims: "6dcd36af47f4578dd9373e32fa7d5871245ad73e22d6969c375f2ff5963eefa1"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner 0x0a5c...b74b, an account without code that has sent transactions and cannot renounce (owner, owner-code, owner-live, no-renounce), calls addSigners and removeSigners directly behind onlyOwner, a plain caller check (setter, signer-add-write, signer-remove-write, guard), and installs a new signer without any signature being recovered."
related: []
---

## What happens

YoungPaymaster accepts only an ECDSA signature from an address on its signer list, but sponsorship is shut at the block: its one signer was removed and the list is empty. The owner can add signers with addSigners; then a signer that takes real code breaks sponsorship. EIP-7702 delegations work.

## Evidence

- [_verifySigner](https://etherscan.io/address/0xff9dbc41559ad67c8d885ac22e41b5a528f3962c#code) recovers the signature with ECDSA and accepts only a listed signer; only the owner adds or removes signers.
- Its only signer, added in [this transaction](https://etherscan.io/tx/0xd7307b0ba5e152847af398e98ec98657356080c60813ff265d6c3b3f73dcb321), was removed in [this one](https://etherscan.io/tx/0x6905fafec0ad32f61a52b3e9915f4145fb66b2853672aab115a0f7716de58a75); none was added after.
- The owner is [0x0a5c…b74b](https://etherscan.io/address/0x0a5ca5762be7c2118197d901a13bba25d0f7b74b), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

_verifySigner (src/paymaster/Paymaster.sol, line 409) recovers a signer on line 416 and tests it on line 421 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addSigners (src/paymaster/BasePaymaster.sol, line 82) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _verifySigner accepts a signature only if isAllowedSigner[recoveredSigner] (Paymaster.sol line 421). The only SignerAdded event, for 0xdead…2ac6 in block 25,501,138, was followed by its SignerRemoved in block 25,688,677, and isAllowedSigner(0xdead…2ac6) is false at the block, so no signature is accepted; the paymaster also holds no EntryPoint deposit. The owner, an account without code that has sent transactions, can add signers with addSigners (BasePaymaster.sol line 82, onlyOwner; renounceOwnership reverts); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#520) states the empty signer list and the owner's way to add a signer; migration notice and rating stand.
- 2026-12-19: #3781: kept in fixed/: addSigners and removeSigners replace the key by a direct caller-checked call.
