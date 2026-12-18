---
id: backpackboyzclubnft-ade8e792-rotate-signer-before-migrating
format: 2
title: 'BackpackboyzClubNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints and claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  name: BackpackboyzClubNFT
  code: verified
  code_url: https://etherscan.io/address/0xade8e7920e3425dc569fd1dab0ebff73a8a66472#code
  copies: 6
  family: ba2bfe35c1b06784458d9b9dfe97b00f
  upgradeable: 'no'
  admin: '0x408c51d28976237c630017d00481c91252d86000'
value:
  usd: 866
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  file: BackpackboyzClubNFT.sol
  line: 2007
  has: return signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  file: BackpackboyzClubNFT.sol
  line: 2079
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0cdd91b897e5cad7d3af7811f38fdbfe4b360c0e'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  file: 'BackpackboyzClubNFT.sol'
  line: 1918
  has: 'require(presaleLive, "Presale not live");'
  says: presaleMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  fn: 'presaleLive()(bool)'
  is: false
  says: At the block presaleLive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  file: 'BackpackboyzClubNFT.sol'
  lines:
  - 2063
  - 2064
  has: 'function setPresaleLive(bool live) external onlyOwner {'
  says: The owner can turn it on with setPresaleLive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xade8e7920e3425dc569fd1dab0ebff73a8a66472'
  fn: 'owner()(address)'
  is: '0x408c51d28976237c630017d00481c91252d86000'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(presaleLive, \"Presale not live\");') that fails at the block ( fn: 'presaleLive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setPresaleLive(bool live) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "23ee470ffb233fa3c3b7f31119211d98d728acc231dab18f9e3ce6e1564e2826"
related: []
---

## What happens

BackpackboyzClubNFT checks the signer's ECDSA signature for presale mints and claims, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints and claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xade8e7920e3425dc569fd1dab0ebff73a8a66472#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPresaleLive](https://etherscan.io/address/0xade8e7920e3425dc569fd1dab0ebff73a8a66472#code) change the signer and turn the presale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x0cdd…0c0e](https://etherscan.io/address/0x0cdd91b897e5cad7d3af7811f38fdbfe4b360c0e), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (BackpackboyzClubNFT.sol, line 2006) recovers a signer on line 2007 and tests it on line 2007 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (BackpackboyzClubNFT.sol, line 2079) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive() is false, so presaleMint, the signed entry, reverts at line 1918. The owner, an account without code that has sent transactions, can turn it on with setPresaleLive (line 2063); the path is not closed for good. Both signed entries (lines 1946 and 1961) go through the presaleValid modifier, so both are shut.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
