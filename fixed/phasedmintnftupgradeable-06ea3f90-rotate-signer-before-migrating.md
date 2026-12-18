---
id: phasedmintnftupgradeable-06ea3f90-rotate-signer-before-migrating
format: 2
title: 'PhasedMintNFTUpgradeable: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mints are off: both phases have ended. If the owner reopens a phase, a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06ea3f90c6e8ff20262f2c5ed59808cbdb770305'
  name: PhasedMintNFTUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x0a69f6bad90068d40711583b9f9804ddd8b3c596#code
  proxy_of: '0x0a69f6bad90068d40711583b9f9804ddd8b3c596'
  copies: 26
  family: 4642b7a12d5f8be80fbfc649f1899c82
  upgradeable: 'no'
  admin: '0x91db77cbc92e5cfa2ae02e6ab487c38ad57643f5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0a69f6bad90068d40711583b9f9804ddd8b3c596'
  file: contracts/upgradeable/SignatureGateUpgradeable.sol
  line: 133
  has: address recovered = ECDSA.recover(digest, signature);
  says: _redeemVoucher recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0a69f6bad90068d40711583b9f9804ddd8b3c596'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0a69f6bad90068d40711583b9f9804ddd8b3c596'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0a69f6bad90068d40711583b9f9804ddd8b3c596'
  file: contracts/upgradeable/SignatureGateUpgradeable.sol
  line: 134
  has: if (recovered != mintSigner) revert VoucherInvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0a69f6bad90068d40711583b9f9804ddd8b3c596'
  file: contracts/upgradeable/SignatureGateUpgradeable.sol
  line: 68
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x06ea3f90c6e8ff20262f2c5ed59808cbdb770305'
  fn: mintSigner()(address)
  is: '0x4d885961d86285b5bc5a0a44dec586e2d0dfad51'
  says: The signer it keeps in storage is 0x4d885961d86285b5bc5a0a44dec586e2d0dfad51 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4d885961d86285b5bc5a0a44dec586e2d0dfad51'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0a69f6bad90068d40711583b9f9804ddd8b3c596'
  file: contracts/upgradeable/PhasedMintNFTUpgradeable.sol
  line: 354
  has: 'require(phase.endTime == 0 || block.timestamp < phase.endTime, "Phase ended");'
  says: mint, the signed entry, reverts once the chosen phase has ended
  for:
  - what
  - justification
  - notes
- id: guard-phases
  call: '0x06ea3f90c6e8ff20262f2c5ed59808cbdb770305'
  fn: phaseCount()(uint256)
  is: 2
  says: The collection has two phases at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  call: '0x06ea3f90c6e8ff20262f2c5ed59808cbdb770305'
  fn: canMint(address,uint256,uint64,uint32,bytes32[])(bool,string)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 1
  - 1
  - []
  is:
  - false
  - Phase ended
  says: At the block phase 0 has ended, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-1
  call: '0x06ea3f90c6e8ff20262f2c5ed59808cbdb770305'
  fn: canMint(address,uint256,uint64,uint32,bytes32[])(bool,string)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  - 1
  - []
  is:
  - false
  - Phase ended
  says: At the block phase 1 has ended, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0a69f6bad90068d40711583b9f9804ddd8b3c596'
  file: contracts/upgradeable/PhasedMintNFTUpgradeable.sol
  lines:
  - 443
  - 452
  has: 'function updatePhase( uint256 phaseId, string calldata name_, uint96 price_, uint32 maxPerWallet_, uint32 maxSupply_, uint64 startTime_, uint64 endTime_, bool active_ ) external onlyOwner {'
  says: The owner can reopen a phase with updatePhase
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x06ea3f90c6e8ff20262f2c5ed59808cbdb770305'
  fn: owner()(address)
  is: '0x91db77cbc92e5cfa2ae02e6ab487c38ad57643f5'
  says: The owner can reopen a phase
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x91db77cbc92e5cfa2ae02e6ab487c38ad57643f5'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x91db77cbc92e5cfa2ae02e6ab487c38ad57643f5'
  min: 1
  says: The owner has sent transactions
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
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint redeems a voucher signed by mintSigner (SignatureGateUpgradeable.sol:133-134); canMint returns 'Phase ended' for both phases; owner EOA can reopen via updatePhase (line 443) and rotate via setMintSigner (line 68)"
  claims: "aec89282bfe0aea5a8578787ea7d267c6dbb05bcf7e13d76fbfb23ab64369864"
related: []
---

## What happens

PhasedMintNFTUpgradeable checks the signer's ECDSA signature on every mint voucher, but mints are off: both phases have ended. The owner can reopen a phase; then a signer that takes real code breaks mints. EIP-7702 delegations still work. setMintSigner changes the signer.

## Evidence

- [_redeemVoucher](https://etherscan.io/address/0x0a69f6bad90068d40711583b9f9804ddd8b3c596#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner and updatePhase](https://etherscan.io/address/0x0a69f6bad90068d40711583b9f9804ddd8b3c596#code) change the signer and reopen a phase; both phases have ended, so mints are off. Only the owner can call them.
- The signer at the block is [0x4d88…ad51](https://etherscan.io/address/0x4d885961d86285b5bc5a0a44dec586e2d0dfad51), an account without code.

## Reviewer notes

### Mechanism

_redeemVoucher (contracts/upgradeable/SignatureGateUpgradeable.sol, line 120) recovers a signer on line 133 and tests it on line 134 against the signer it keeps in storage (mintSigner() returns 0x4d885961d86285b5bc5a0a44dec586e2d0dfad51). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (contracts/upgradeable/SignatureGateUpgradeable.sol, line 68) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintingActive() is true, but the collection's two phases ended (canMint returns "Phase ended" for both), so mint reverts at line 354 of contracts/upgradeable/PhasedMintNFTUpgradeable.sol. The owner, an account without code that has sent transactions, can reopen a phase with updatePhase (line 443) or add one with createPhase (line 393), both onlyOwner; the path is not closed for good. No signature recovery by this address is on record; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
