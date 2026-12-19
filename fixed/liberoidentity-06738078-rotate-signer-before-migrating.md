---
id: liberoidentity-06738078-rotate-signer-before-migrating
format: 2
title: 'LiberoIdentity: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The edition's whitelist window (Dec 2023) has ended; the manager's newEdition reopens it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  name: LiberoIdentity
  code: verified
  code_url: https://etherscan.io/address/0x06738078fbf50cd9e5af9dd8ac7bd08aae552504#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41d59614ee32102d371f3549a0103b3b88bf256a'
value:
  usd: 45
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setManager before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  file: contracts/LiberoIdentity.sol
  line: 302
  has: address recoveredSigner = ECDSA.recover(
  says: mintWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  file: contracts/LiberoIdentity.sol
  line: 307
  has: require(recoveredSigner == _manager, "WHITELIST_NEEDS_VALID_SIGNATURE");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  file: contracts/LiberoIdentity.sol
  line: 65
  has: function setManager
  says: setManager changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the address recovered in the latest signature check on record holds an EIP-7702 delegation: an ECDSA key
    still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-dates
  call: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  fn: getActiveEditionInfo()(string,uint64,uint16,uint16,uint8,uint8,uint16,uint256,uint256,uint256,uint256)
  from: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  is: ["ipfs://QmewkvgmiioDQ7rKgVLHBTzi9hwh8qZRunqbRuW9zCpBKt/", 5000000000000000, 8000, 9999, 2, 5, 0, 70, 1702040400, 1702213200, 1702299600]
  says: The active edition's whitelist window (whitelistStart, mintStart) is 1702040400 to 1702213200
  for:
  - what
  - evidence-1
  - evidence-3
  - justification
  - notes
- id: window-check
  source: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  file: contracts/LiberoIdentity.sol
  lines: [286, 289]
  has: 'block.timestamp >= whitelistStart && block.timestamp < mintStart, "WHITELIST_MINT_NOT_ACTIVE"'
  says: mintWhitelist requires the current time inside the whitelist window, before the signature check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: edition-setter
  source: '0x06738078fbf50cd9e5af9dd8ac7bd08aae552504'
  file: contracts/LiberoIdentity.sol
  line: 69
  has: 'function newEdition('
  says: The manager can open a new edition with a new whitelist window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: manager-nonce
  nonce: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  min: 1805
  says: The manager's transaction count at the block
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist window 1702040400-1702213200 past (getActiveEditionInfo); only recover at LiberoIdentity.sol:302; newEdition onlyManager, setManager onlyOwner"
  claims: "2a9386114d35f593a041812868f48a20eca89b0d3ec1f88161563efa73399649"
related: []
---

## What happens

LiberoIdentity's whitelistMint is dormant: the edition's whitelist window (Dec 2023) has ended. The manager can start a fresh edition with a new window; mintWhitelist then needs the manager's ECDSA signature, refused if that account takes real code. EIP-7702 delegations keep working.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x06738078fbf50cd9e5af9dd8ac7bd08aae552504#code) requires block.timestamp within the active edition's whitelist window, then checks the signature.
- [newEdition](https://etherscan.io/address/0x06738078fbf50cd9e5af9dd8ac7bd08aae552504#code) opens a fresh window; only the manager can call it.
- The active edition's window ran 1702040400 to 1702213200 (Dec 2023), long past; the [manager](https://etherscan.io/address/0x94d84a02448856005124c678dd435fe3b87f54c7) holds an EIP-7702 delegation and still signs.

## Reviewer notes

### Mechanism

mintWhitelist (contracts/LiberoIdentity.sol, line 280) recovers a signer on line 302 and tests it on line 307 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setManager (contracts/LiberoIdentity.sol, line 65) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: The active edition's whitelist window (whitelistStart 1702040400, mintStart 1702213200, line 202 getActiveEditionDates) ended in Dec 2023; mintWhitelist's WHITELIST_MINT_NOT_ACTIVE check (line 287) always fails now. The manager, an account with an EIP-7702 delegation and 1,805 transactions sent, can open a new window with newEdition (line 69); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the current edition's whitelist window (Dec 2023) has ended and the manager's newEdition that opens a fresh one; migration notice and rating stand.
