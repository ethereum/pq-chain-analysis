---
id: bow-7aa811bc-rotate-signer-before-migrating
format: 2
title: 'BOW: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The contract is paused and minting is off. If the owner reopens both, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  name: BOW
  code: verified
  code_url: https://etherscan.io/address/0x7aa811bc84ad62534fa09cc249d0bb3992937747#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc364a82d8be814c36c673e91ccf3fe8067751164'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  file: src/BOW.sol
  line: 82
  has: .recover(_sig);
  says: mintBOW recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  file: src/BOW.sol
  line: 84
  has: if(sig_recover != signer) revert InvalidSignatureError();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  file: src/BOW.sol
  line: 90
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  fn: signer()(address)
  is: '0x02ca81c63b95012e795348788efdbb8a9e2ffe47'
  says: The signer it keeps in storage is 0x02ca81c63b95012e795348788efdbb8a9e2ffe47 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x02ca81c63b95012e795348788efdbb8a9e2ffe47'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  file: 'src/BOW.sol'
  line: 75
  has: 'if(paused) revert ContractPausedError();'
  says: mintBOW, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  fn: 'paused()(bool)'
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: mint-flag-condition
  source: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  file: 'src/BOW.sol'
  line: 76
  has: 'if(!minting) revert MintClosedError();'
  says: mintBOW also reverts while the minting flag is off
  for:
  - what
  - notes
- id: mint-flag-state
  call: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  fn: 'minting()(bool)'
  is: false
  says: At the block minting() is false, so mintBOW reverts behind the pause too
  for:
  - what
  - evidence-2
  - notes
- id: mint-flag-setter
  source: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  file: 'src/BOW.sol'
  lines:
  - 55
  - 56
  has: 'function flipMint() public onlyOwner {'
  says: flipMint turns the minting flag on, so the owner can reopen the second gate
  for:
  - what
  - notes
- id: guard-setter
  source: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  file: 'src/BOW.sol'
  lines:
  - 52
  - 53
  has: 'function flipPause() public onlyOwner {'
  says: flipPause unpauses the contract, one of the two shut gates
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7aa811bc84ad62534fa09cc249d0bb3992937747'
  fn: 'owner()(address)'
  is: '0xc364a82d8be814c36c673e91ccf3fe8067751164'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintBOW recovers via ECDSA (BOW.sol:82) and requires the stored signer (84); setSigner is onlyOwner (90); signer 0x02ca\u2026fe47 has no code; no 1271 selector."
  claims: "c5fd17715b64388691b3fb2deeccce30b0b19460f35d358e64bb546238817745"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if(paused) revert ContractPausedError();') that fails at the block ( fn: 'paused()(bool)'  is: true ); the owner, an account without code, can reopen it ('function flipPause() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "6b763fa4e95c006311dc90e0b5894b3012c8ea257c30434e2dc0c0f67f02e83f"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran ok: mintBOW sits behind paused and the off minting flag, and flipPause plus flipMint (onlyOwner, live owner) reopen both"
  claims: "bca422dffe603bfdf6068e7ab54495ede954e7d209acdba038cd512955038a70"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran ok: mintBOW sits behind paused and the off minting flag, and flipPause plus flipMint (onlyOwner, live owner) reopen both"
  claims: "fb19d46ba2ff244df776771e9486adb752c1c63c4ab729beb1c4e3518f87c8f7"
related: []
---

## What happens

BOW checks the signer's ECDSA signature for signed mints, but the contract is paused and the minting flag is off. The owner can reopen both; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintBOW](https://etherscan.io/address/0x7aa811bc84ad62534fa09cc249d0bb3992937747#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner, flipPause and flipMint](https://etherscan.io/address/0x7aa811bc84ad62534fa09cc249d0bb3992937747#code) change the signer and reopen minting, which is paused with its minting flag off; only the owner can call them.
- The signer at the block is [0x02ca…fe47](https://etherscan.io/address/0x02ca81c63b95012e795348788efdbb8a9e2ffe47), an account without code.

## Reviewer notes

### Mechanism

mintBOW (src/BOW.sol, line 73) recovers a signer on line 82 and tests it on line 84 against the signer it keeps in storage (signer() returns 0x02ca81c63b95012e795348788efdbb8a9e2ffe47). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/BOW.sol, line 90) writes it. mintBOW also reverts while the minting flag is off (line 76); minting() is false at the block, and flipMint (line 55) turns it on. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so mintBOW, the signed entry, reverts at line 75, and the minting flag at line 76 is off as well. The owner, an account without code that has sent transactions, can reopen both with flipPause (line 52) and flipMint (line 55); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: the second reading finds the minting flag also off (minting() is false); reopening needs flipMint besides flipPause.
