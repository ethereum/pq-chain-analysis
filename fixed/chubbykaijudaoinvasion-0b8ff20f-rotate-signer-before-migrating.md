---
id: chubbykaijudaoinvasion-0b8ff20f-rotate-signer-before-migrating
format: 2
title: 'ChubbyKaijuDAOInvasion: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is closed. If the owner reopens it, a signer with real code breaks presale mints; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  name: ChubbyKaijuDAOInvasion
  code: verified
  code_url: https://etherscan.io/address/0x0b8ff20f6f5516a43e7994334933deb076e01a13#code
  copies: 1
  upgradeable: 'no'
  admin: '0xba6f51199725d4f1f6b1a9e5fefdc597edc89b8a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  file: ChubbyKaijuDAOInvasion.sol
  line: 253
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  file: ChubbyKaijuDAOInvasion.sol
  line: 315
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x94faa3f32f622e7b0c770d8590df8dbe39b1fdbb'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  file: ChubbyKaijuDAOInvasion.sol
  line: 115
  has: require(ispreSale1 || ispreSale2 || ispreSale3, "Not Presale Period");
  says: preSale, the caller of isWhitelisted, runs only in one of the three presale stages
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-closed
  storage: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  slot: 10
  is: '0x000000000000000000000000ba6f51199725d4f1f6b1a9e5fefdc597edc89b8a'
  says: Slot 10 holds the owner and, in bytes 20 to 22, the three presale flags; all three are false at the block
  for:
  - what
  - evidence-3
  - notes
- id: presale-setter
  source: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  file: ChubbyKaijuDAOInvasion.sol
  line: 284
  has: function setSale(uint16 step) external onlyOwner {
  says: The owner can reopen a presale stage with setSale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x0b8ff20f6f5516a43e7994334933deb076e01a13'
  fn: owner()(address)
  is: '0xba6f51199725d4f1f6b1a9e5fefdc597edc89b8a'
  says: The owner can reopen the signed sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xba6f51199725d4f1f6b1a9e5fefdc597edc89b8a'
  is: delegation
  says: The owner is an account a key controls (an EIP-7702 delegation)
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xba6f51199725d4f1f6b1a9e5fefdc597edc89b8a'
  min: 845
  says: The owner has sent transactions
  for:
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSale needs a presale flag (line 115), all three off in slot 10; owner (7702-delegated EOA) can setSale and setSigner (lines 284,315)"
  claims: "7db7caf1ae07d40e3a3482872edc691ad0e6f732b93ca6f5b6e4653efcd04ded"
related: []
---

## What happens

ChubbyKaijuDAOInvasion's presale, its only signed function, is closed: its three stages are off. The owner can reopen one; then presale mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [preSale](https://etherscan.io/address/0x0b8ff20f6f5516a43e7994334933deb076e01a13#code) runs only in a presale stage and checks the signature with ECDSA against the stored signer (isWhitelisted).
- [setSigner and setSale](https://etherscan.io/address/0x0b8ff20f6f5516a43e7994334933deb076e01a13#code) replace the signer and reopen a presale stage; only the owner can call them.
- All three presale stages are off; the owner is [0xba6f…9b8a](https://etherscan.io/address/0xba6f51199725d4f1f6b1a9e5fefdc597edc89b8a), an account a key controls (an EIP-7702 delegation).

## Reviewer notes

### Mechanism

isWhitelisted (ChubbyKaijuDAOInvasion.sol, line 249) recovers a signer on line 253 and tests it on line 253 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (ChubbyKaijuDAOInvasion.sol, line 315) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: slot 10 holds the owner and the presale flags (bytes 20 to 22), all false, and preSale (line 115) needs one of them. The owner, a key-held account with an EIP-7702 delegation and 845 transactions, can reopen a stage with setSale (line 284); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed presale stages and the owner's way to reopen them; migration notice and rating stand.
