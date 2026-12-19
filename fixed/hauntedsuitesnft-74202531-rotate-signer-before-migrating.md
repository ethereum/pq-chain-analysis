---
id: hauntedsuitesnft-74202531-rotate-signer-before-migrating
format: 2
title: 'HauntedSuitesNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintPresale is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  name: HauntedSuitesNFT
  code: verified
  code_url: https://etherscan.io/address/0x74202531e7b58d29a116ad0a8c4b5fb829d44195#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9bf644dbd181b81f460c1e3a055d28b19f72e10'
value:
  usd: 54
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigners before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  file: HauntedSuitesNFT.sol
  line: 858
  has: return getRecoverAddress(signature) == signer;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  file: HauntedSuitesNFT.sol
  line: 847
  has: function setSigners
  says: setSigners changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xded8549b624d1829bf0ee0731e1a43236661da67'
  is: delegation
  target: '0x868f2d39449bdc83c9aa92620b182a8affc049f1'
  says: 'the address recovered in the latest signature check on record holds an EIP-7702 delegation: an ECDSA key
    still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  file: 'HauntedSuitesNFT.sol'
  line: 1053
  has: 'require(presaleOpen, "Presale is not open");'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  fn: 'presaleOpen()(bool)'
  is: false
  says: 'presaleOpen at the block: mintPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  file: 'HauntedSuitesNFT.sol'
  lines: [989, 990]
  has: 'function startPresale() external onlyOwner { presaleOpen = true;'
  says: 'the owner can turn it on with startPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x74202531e7b58d29a116ad0a8c4b5fb829d44195'
  fn: 'owner()(address)'
  is: '0xe9bf644dbd181b81f460c1e3a055d28b19f72e10'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (presaleOpen() read; HauntedSuitesNFT.sol:1053); the owner can reopen it with startPresale (line 989); recovery against the signer, no 1271 selector."
  claims: "6e2ba2b463ee814b5abc9ad8e56de0a118a10eb8f8eb7e2cbf4604b7d4bbbb03"
related: []
---

## What happens

HauntedSuitesNFT's mintPresale checks the stored signer's ECDSA signature, and at the block mintPresale is shut: presaleOpen is off. The owner can turn it on; then a signer that takes real code breaks mintPresale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x74202531e7b58d29a116ad0a8c4b5fb829d44195#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigners and startPresale](https://etherscan.io/address/0x74202531e7b58d29a116ad0a8c4b5fb829d44195#code) change the signer and reopen mintPresale, which is shut at the block.
- The address recovered in its latest signature check on record is [0xded8…da67](https://etherscan.io/address/0xded8549b624d1829bf0ee0731e1a43236661da67), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

verifySignature (HauntedSuitesNFT.sol, line 857) recovers a signer on line 858 and tests it on line 858 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigners (HauntedSuitesNFT.sol, line 847) writes it. The signer's account holds an EIP-7702 delegation to 0x868f2d39449bdc83c9aa92620b182a8affc049f1. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleOpen() is false at the block, so mintPresale reverts (line 1053). The owner, an account without code that has sent transactions, can turn it on with startPresale (line 989); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
