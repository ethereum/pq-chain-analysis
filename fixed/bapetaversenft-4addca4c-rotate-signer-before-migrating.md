---
id: bapetaversenft-4addca4c-rotate-signer-before-migrating
format: 2
title: 'BapetaverseNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Minting is closed by status and cap. If the owner reopens both, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  name: BapetaverseNFT
  code: verified
  code_url: https://etherscan.io/address/0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7651a35c042326eefb176fab02d0e6096fdf100e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 159
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  file: BapetaverseNFT.sol
  line: 1547
  has: if (signerOwner(_signature) == signerAddress) {
  says: _mintPublic recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  file: BapetaverseNFT.sol
  line: 1633
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  fn: signerAddress()(address)
  is: '0x1d80ffd75c924bc19f22b21e85a1bc472558184a'
  says: The signer it keeps in storage is 0x1d80ffd75c924bc19f22b21e85a1bc472558184a at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x1d80ffd75c924bc19f22b21e85a1bc472558184a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  file: 'BapetaverseNFT.sol'
  line: 1501
  has: 'require(mintStatus != MintStatus.CLOSED, "Minting is closed");'
  says: mint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  fn: 'mintStatus()(uint8)'
  is: 0
  says: At the block mintStatus() is 0, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: supply-require
  source: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  file: 'BapetaverseNFT.sol'
  line: 1502
  has: 'require(supply.current() + _mintAmount <= maxSupply, "Max supply exceeded");'
  says: mint also requires the minted count plus the amount to fit under maxSupply
  for:
  - what
  - notes
- id: supply-minted
  call: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  fn: 'totalSupply()(uint256)'
  is: 10000
  says: At the block totalSupply() is 10000
  for:
  - what
  - notes
- id: supply-cap
  call: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  fn: 'maxSupply()(uint256)'
  is: 10000
  says: At the block maxSupply() is 10000, so the supply require fails for any amount
  for:
  - what
  - evidence-2
  - notes
- id: supply-setter
  source: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  file: 'BapetaverseNFT.sol'
  lines:
  - 1610
  - 1611
  has: 'function setMaxSupply(uint256 _newSupply) public onlyOwner {'
  says: setMaxSupply raises the cap, so the owner can reopen the supply gate
  for:
  - what
  - notes
- id: guard-setter
  source: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  file: 'BapetaverseNFT.sol'
  lines:
  - 1653
  - 1654
  has: 'function setMintStatus(uint8 _status) external onlyOwner {'
  says: setMintStatus flips the mint status, one of the two shut gates
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b'
  fn: 'owner()(address)'
  is: '0x7651a35c042326eefb176fab02d0e6096fdf100e'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(mintStatus != MintStatus.CLOSED, \"Minting is closed\");') that fails at the block ( fn: 'mintStatus()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setMintStatus(uint8 _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "41a98aaf50b5dddbe0d523f95a9310d20b3d81b09c79aa377300109625f18136"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran ok: the signed mint sits behind the CLOSED status and the full 10000-token cap, and setMintStatus plus setMaxSupply (onlyOwner, live owner) reopen it"
  claims: "354c666db2f21c2df8b2f3830ed0c1a2c9ce24aac3b4c1163ff6711a56d71a23"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran ok: the signed mint sits behind the CLOSED status and the full 10000-token cap, and setMintStatus plus setMaxSupply (onlyOwner, live owner) reopen it"
  claims: "f3b4c4600f45351073b0727f495c132be044b78df6b9e6c1cd947f47689570d2"
related: []
---

## What happens

BapetaverseNFT checks the signer's ECDSA signature for signed mints, but minting is closed: the status is CLOSED and the 10000-token cap is reached. The owner can reopen both; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_mintPublic](https://etherscan.io/address/0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress, setMintStatus and setMaxSupply](https://etherscan.io/address/0x4addca4c07a5e9a6b4973094d03ad5aae7735e5b#code) change the signer and reopen minting, which is closed by status and cap; only the owner can call them.
- The signer at the block is [0x1d80…184a](https://etherscan.io/address/0x1d80ffd75c924bc19f22b21e85a1bc472558184a), an account without code.

## Reviewer notes

### Mechanism

_mintPublic (BapetaverseNFT.sol, line 1544) recovers a signer on line 1547 and tests it on line 1547 against the signer it keeps in storage (signerAddress() returns 0x1d80ffd75c924bc19f22b21e85a1bc472558184a). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (BapetaverseNFT.sol, line 1633) writes it. mint's mintCompliance modifier also requires the minted count plus the amount to fit under maxSupply (line 1502); totalSupply() is 10000 and maxSupply() is 10000 at the block, so that require fails for any amount, and setMaxSupply (line 1610) raises the cap. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStatus() is 0, CLOSED, so mint, the signed entry, reverts at line 1501, and the supply require at line 1502 also fails (10000 of the 10000 cap minted). The owner, an account without code that has sent transactions, can reopen both with setMintStatus (line 1653) and setMaxSupply (line 1610); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: the second reading finds the supply gate also shut (totalSupply 10000 equals maxSupply 10000); reopening needs setMaxSupply besides setMintStatus.
