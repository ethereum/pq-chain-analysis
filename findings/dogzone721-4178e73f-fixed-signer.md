---
id: dogzone721-4178e73f-fixed-signer
format: 2
title: 'DogZone721: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  name: DogZone721
  code: verified
  code_url: https://etherscan.io/address/0x4178e73f2f942b814ca454a77706429f53dfae10#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb38b903bca8426f65a600aa239fdcccf9a3c911'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  file: DogZone721.sol
  line: 1908
  has: recoverSigner(hash, signature) == signer && !usedSignatures[signature],
  says: freeMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  file: DogZone721.sol
  line: 1720
  has: address private immutable signer = 0x304cE1e59421aCBc6adA104ba1b5F07f2f4676Cb;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  file: 'DogZone721.sol'
  line: 1901
  has: 'require(giveawayAllowed, "Giveaway not enabled");'
  says: 'freeMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  fn: 'giveawayAllowed()(bool)'
  is: false
  says: 'giveawayAllowed at the block: freeMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  file: 'DogZone721.sol'
  lines: [1890, 1892]
  has: 'function enableGiveaway() public onlyOwner { require(!giveawayFrozen, "Giveaway can not be enabled, it is frozen!"); giveawayAllowed = true;'
  says: 'the owner can turn it on with enableGiveaway'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x4178e73f2f942b814ca454a77706429f53dfae10'
  fn: 'owner()(address)'
  is: '0xfb38b903bca8426f65a600aa239fdcccf9a3c911'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: "who-sends"
  source: "0x4178e73f2f942b814ca454a77706429f53dfae10"
  file: "DogZone721.sol"
  line: 1915
  has: "_safeMint(msg.sender, mintIndex);"
  says: "freeMint acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x4178e73f2f942b814ca454a77706429f53dfae10"
  file: "DogZone721.sol"
  line: 1788
  has: "(bool success, ) = address_.call{value: amt_}(\"\");"
  says: "the ETH held is paid out by the team"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint is shut at the block (giveawayAllowed() read; DogZone721.sol:1901); the owner can reopen it with enableGiveaway (line 1890); recovery against the signer, no 1271 selector."
  claims: "743c63e6214eba4fc9fc529d18bc0af166e9f326c482caa048ae6f078f82692c"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "1fe1b83b072bc86c81dd0aa068e1e1d365d51d51e2e7e1779243ac55b7b03e8a"
related: []
---

## What happens

DogZone721's freeMint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: giveawayAllowed is off. If the owner reopens it, a signer with real code breaks it; Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [freeMint](https://etherscan.io/address/0x4178e73f2f942b814ca454a77706429f53dfae10#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x4178e73f2f942b814ca454a77706429f53dfae10#code); the verified source has no function that writes it afterwards.
- At the block giveawayAllowed is off; the owner can turn it on with [enableGiveaway](https://etherscan.io/address/0x4178e73f2f942b814ca454a77706429f53dfae10#code).

## Reviewer notes

### Mechanism

freeMint (DogZone721.sol, line 1900) recovers a signer on line 1908 and tests it on line 1908 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 1720 of DogZone721.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: giveawayAllowed() is false at the block, so freeMint reverts (line 1901). The owner, an account without code that has sent transactions, can turn it on with enableGiveaway (line 1890); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
