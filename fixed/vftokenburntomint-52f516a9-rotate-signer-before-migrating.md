---
id: vftokenburntomint-52f516a9-rotate-signer-before-migrating
format: 2
title: 'VFTokenBurnToMint: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block (minting off). An admin can turn it on; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  name: VFTokenBurnToMint
  code: verified
  code_url: https://etherscan.io/address/0x52f516a94d0eb5fd8fa628484e864c80bed497e4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  file: contracts/examples/VFTokenBurnToMintV1.sol
  line: 213
  has: address signer = txHash.toEthSignedMessageHash().recover(signature);
  says: _isValidMintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  file: contracts/examples/VFTokenBurnToMintV1.sol
  line: 214
  has: return signer == _mintSigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  file: contracts/examples/VFTokenBurnToMintV1.sol
  line: 70
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x91e29c8cfdc161217d75286188507f07a576629b'
  is: delegation
  target: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  says: 'the address recovered in the latest signature check on record holds an EIP-7702 delegation: an ECDSA key
    still controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: mint-condition
  source: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  file: contracts/examples/VFTokenBurnToMintV1.sol
  line: 155
  has: ') external nonReentrant notLocked mintActive {'
  says: burnAndMint runs only through the notLocked and mintActive modifiers
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-active-rule
  source: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  file: contracts/token/ERC721VF.sol
  lines:
  - 68
  - 69
  has: if (!isMintActive) { revert ERC721VFMintIsNotActive();
  says: mintActive reverts while isMintActive is false
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-active-now
  call: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  fn: isMintActive()(bool)
  is: false
  says: minting is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: not-locked-now
  call: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  fn: mintingPermanentlyLocked()(bool)
  is: false
  says: minting is not locked for good at the block
  for:
  - what
  - evidence-3
  - notes
- id: toggle-setter
  source: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  file: contracts/examples/VFTokenBurnToMintV1.sol
  line: 110
  has: function toggleMintActive() external onlyRole(getAdminRole()) {
  says: a holder of the admin role can call toggleMintActive
  for:
  - what
  - action
  - evidence-2
  - notes
- id: toggle-write
  source: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  file: contracts/token/ERC721VF.sol
  line: 510
  has: isMintActive = !isMintActive;
  says: toggleMintActive flips isMintActive, so it turns minting back on
  for:
  - what
  - evidence-2
  - notes
- id: control-contract
  storage: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  slot: 8
  is: '0x000000000000000000cdf831868185c4e92433b2f66a88123523011ecf010000'
  says: 'slot 8 holds the role contract 0xcdf8…1ecf beside the flags: locked false, mint active false, burn active true'
  for:
  - evidence-3
  - notes
- id: admin-role
  call: '0x52f516a94d0eb5fd8fa628484e864c80bed497e4'
  fn: getAdminRole()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role is the role contract's default admin role
  for:
  - evidence-3
  - notes
- id: admin-holder
  call: '0xcdf831868185c4e92433b2f66a88123523011ecf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: true
  says: 0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8 holds the admin role at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: admin-code
  code: '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  is: empty
  says: the admin-role holder is an account without code
  for:
  - evidence-3
  - notes
- id: admin-live
  nonce: '0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8'
  min: 1
  says: the admin-role holder has sent transactions, so it can turn minting on
  for:
  - what
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: burnAndMint recovers ECDSA against _mintSigner (VFTokenBurnToMintV1.sol:213-214), gated by mintActive (off, not locked); live EOA admin can toggle it and call setMintSigner (line 70)"
  claims: "9ab1d31ab185aa22a0ba09191977d0aec8fcc9042fd85548ad901b08333460eb"
related: []
---

## What happens

VFTokenBurnToMint checks the stored signer's ECDSA signature in burnAndMint, but minting is off at the block. An admin can turn it on with toggleMintActive; then a signer that takes real code breaks burn-to-mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [burnAndMint](https://etherscan.io/address/0x52f516a94d0eb5fd8fa628484e864c80bed497e4#code) runs only while minting is on, then recovers the signature with ECDSA against the stored signer.
- [toggleMintActive and setMintSigner](https://etherscan.io/address/0x52f516a94d0eb5fd8fa628484e864c80bed497e4#code) turn minting on and replace the signer; only an admin-role holder can call them.
- Minting is off and not locked at the block; an admin is [0xefbf…b8a8](https://etherscan.io/address/0xefbf105ca4bd45c3bdff25a7a4e2fe0a7ff2b8a8), an account without code.

## Reviewer notes

### Mechanism

_isValidMintSignature (contracts/examples/VFTokenBurnToMintV1.sol, line 209) recovers a signer on line 213 and tests it on line 214 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (contracts/examples/VFTokenBurnToMintV1.sol, line 70) writes it. The signer's account holds an EIP-7702 delegation to 0xd6cedde84be40893d153be9d467cd6ad37875b28. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: burnAndMint carries notLocked and mintActive (line 155), and mintActive reverts while isMintActive is false (ERC721VF.sol, line 68); isMintActive() is false and mintingPermanentlyLocked() is false at the block. toggleMintActive (line 110) flips it and needs the admin role (0x00) in the role contract 0xcdf8…1ecf, which 0xefbf…b8a8, an account without code that has sent transactions, holds; the path is not closed for good. It last recovered a signature on record on 2023-05-17, recovering 0x91e2…629b; 51 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states that minting is off and that an admin-role holder can turn it on with toggleMintActive; migration notice and rating stand.
