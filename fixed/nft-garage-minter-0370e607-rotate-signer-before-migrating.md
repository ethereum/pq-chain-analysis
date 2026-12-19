---
id: nft-garage-minter-0370e607-rotate-signer-before-migrating
format: 2
title: 'NFT_Garage_Minter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is paused. If the owner unpauses it, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  name: NFT_Garage_Minter
  code: verified
  code_url: https://etherscan.io/address/0x0370e60707df4b75afc409cd4ee2537c8a7285ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x68685230ad0f1491d0e0a680e9818a4c23e5071c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  file: contracts/common/EIP712Whitelisting.sol
  line: 56
  has: return digest.recover(signature) == whitelistSigningKey;
  says: checkWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  file: contracts/common/EIP712Whitelisting.sol
  line: 40
  has: function setWhitelistSigningAddress
  says: setWhitelistSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  file: 'contracts/NFT_Garage_Minter.sol'
  line: 215
  has: 'require(!isPaused,  "Minting is paused");'
  says: 'whiteListMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  fn: 'isPaused()(bool)'
  is: true
  says: 'At the block isPaused() is true, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  file: 'contracts/NFT_Garage_Minter.sol'
  lines:
  - 306
  - 307
  has: 'function setPaused(bool _state) external onlyOwner {'
  says: 'The owner can unpause it with setPaused'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0370e60707df4b75afc409cd4ee2537c8a7285ba'
  fn: 'owner()(address)'
  is: '0x68685230ad0f1491d0e0a680e9818a4c23e5071c'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkWhitelist compares the ECDSA-recovered address only with stored whitelistSigningKey (EIP712Whitelisting.sol:56), no 1271 selectors; owner-only setWhitelistSigningAddress (line 40) replaces it"
  claims: "89740d15b3de3b8db5a69f999023c16c29e883c08ffbf55e98d8f093898c8894"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!isPaused,  \"Minting is paused\");') that fails at the block ( fn: 'isPaused()(bool)'  is: true ); the owner, an account without code, can reopen it ('function setPaused(bool _state) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "19efe8225fcfcb6c514084a608d6f8080a89f6f2e09990314671f898564b7cd1"
related: []
---

## What happens

NFT_Garage_Minter checks the signer's ECDSA signature for whitelist mints, but minting is paused. The owner can unpause it; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [checkWhitelist](https://etherscan.io/address/0x0370e60707df4b75afc409cd4ee2537c8a7285ba#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigningAddress and setPaused](https://etherscan.io/address/0x0370e60707df4b75afc409cd4ee2537c8a7285ba#code) change the signer and unpause minting, which is paused; only the owner can call them.

## Reviewer notes

### Mechanism

checkWhitelist (contracts/common/EIP712Whitelisting.sol, line 44) recovers a signer on line 56 and tests it on line 56 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigningAddress (contracts/common/EIP712Whitelisting.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPaused() is true, so whiteListMint, the signed entry, reverts at line 215. The owner, an account without code that has sent transactions, can unpause it with setPaused (line 306); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
