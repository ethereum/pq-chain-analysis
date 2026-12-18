---
id: launchfactoryv3-077e21e0-rotate-signer-before-migrating
format: 2
title: Price signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed launches stop once the signer's account takes real code; the owner can replace the key and
  nothing is held.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  name: LaunchFactoryV3
  code: verified
  code_url: https://etherscan.io/address/0x077e21e0802b53a01e0586be8b5fcd30bb006b99#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0bbc8c62693cf85e05f2735a7ecf84f3327a177'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: signed-branch
  source: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  file: LaunchFactoryV3.sol
  line: 453
  has: if (cfg.source == PriceSource.SIGNED) {
  says: a quote whose price source is SIGNED takes the signed-price path
  for:
  - what
- id: ecdsa
  source: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  file: LaunchFactoryV3.sol
  line: 474
  has: ECDSA.tryRecoverCalldata(digest, sp.signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  file: LaunchFactoryV3.sol
  line: 475
  has: if (err != ECDSA.RecoverError.NoError || signer != priceSigner) revert BadPriceSignature();
  says: a failed recovery or an address other than the stored key reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  file: LaunchFactoryV3.sol
  line: 306
  has: function setPriceSigner(address newSigner) external onlyOwner {
  says: setPriceSigner replaces the stored key and is owner-only
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  fn: owner()(address)
  is: '0xd0bBC8C62693CF85e05F2735A7ECf84f3327A177'
  says: the owner is the timelock contract
  for:
  - evidence-2
  - justification
  - what
- id: delay
  call: '0xd0bbc8c62693cf85e05f2735a7ecf84f3327a177'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the owner's minimum delay is 172,800 seconds (48 hours)
  for:
  - evidence-2
- id: signer-read
  call: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  fn: priceSigner()(address)
  is: '0x7924670c874F44fCB70D3E9af4c7Ae9Ce294AD54'
  says: the stored price signer
  for:
  - evidence-3
- id: signer-code
  code: '0x7924670c874f44fcb70d3e9af4c7ae9ce294ad54'
  is: empty
  says: the price signer's account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x7924670c874f44fcb70d3e9af4c7ae9ce294ad54'
  is: 0
  says: the price signer has never sent a transaction
  for:
  - evidence-3
- id: paused
  call: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  fn: paused()(bool)
  is: true
  says: the factory is paused
  for:
  - what
- id: launches
  call: '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  fn: launchCount()(uint256)
  is: 0
  says: no launch has been made
  for:
  - what
- id: family-on
  call: '0x4f8213a8b341e3d71cd1c0b8a0c85e9f5058efe6'
  fn: familyEnabled()(bool)
  is: true
  says: the registry's issuer family is enabled
  for:
  - what
- id: family
  call: '0x4f8213a8b341e3d71cd1c0b8a0c85e9f5058efe6'
  fn: familyTemplate()(uint8,uint8,bool,uint8,address,uint8,uint32,uint128,uint128,uint16,address,address)
  is:
  - 2
  - 2
  - true
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 300
  - 10000000000000000
  - 1000000000000000000000000
  - 1000
  - '0x0000000000000000000000000000000000000000'
  - '0x558bF37125Fb8EA27bE093C15bA65fCf3A9e79d8'
  says: the family template is a STOCK quote (kind 2) with the SIGNED price source (2), enabled
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x077e21e0802b53a01e0586be8b5fcd30bb006b99'
  is: 0
  says: the factory holds no ETH
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-077e21e0, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty though the fix is clear and known; it should say: Replace the price signer
    with setPriceSigner before moving the current signer''s account to real code.'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Price signer key must be rotated before its account takes real code. Launches priced by a signed
    quote need a signature from one stored price-signer key, recovered with ECDSA. If that key''s account takes
    real code (an EIP-7702 delegation still works), those launches revert until the owner sets a new key. The factory
    is paused and has made no launches. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter disagree,
    objections kept as the reader''s notes, none a failing part: action: left empty though the fix is clear and
    known; it should say: Replace the price signer with setPriceSigner before moving the current signer''s account
    to real code..'
related: []
---

## What happens

Launches priced by a signed quote need a signature from one stored price-signer key, recovered with ECDSA. If that key's account takes real code (an EIP-7702 delegation still works), those launches revert until the owner sets a new key. The factory is paused and has made no launches.

## Evidence

- [_verifySigned](https://etherscan.io/address/0x077e21e0802b53a01e0586be8b5fcd30bb006b99#code) recovers the signature with ECDSA and reverts unless it equals the stored priceSigner.
- [setPriceSigner](https://etherscan.io/address/0x077e21e0802b53a01e0586be8b5fcd30bb006b99#code) replaces the key; only the owner calls it, a timelock with a 48-hour delay.
- The [price signer](https://etherscan.io/address/0x7924670c874F44fCB70D3E9af4c7Ae9Ce294AD54) is an account with no code that has never sent a transaction.

## Reviewer notes

### Mechanism

createLaunch (line 189) reverts while paused (198). For a quote whose price source is SIGNED (453) it calls _verifySigned, which recovers the signer from the EIP-712 digest with ECDSA.tryRecoverCalldata (474) and reverts BadPriceSignature unless there is no recover error and the address equals the stored priceSigner (475). The recovered address is never asked through ERC-1271. setPriceSigner (306) is onlyOwner and sets a new non-zero key. The owner is a contract with a 48-hour minimum delay. The registry's issuer-family template is SIGNED and the family switch is on, so family quotes use this path; other quote kinds (native ETH, USDC) are priced by Chainlink feeds and do not need the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySigned has none (lines 474-475).
- Ruled out: a direct path without the signature for SIGNED quotes: the SIGNED branch (453-459) is the only price source for them; Chainlink-priced quotes are not affected.
- Ruled out: a failure under EIP-8151 with nobody migrating: no fixed gas to the precompile; ECDSA.tryRecoverCalldata is OpenZeppelin's library call.
- Ruled out: owner unable to act: the owner is a 48-hour timelock contract; who proposes to it cannot be read without logs, so this is not shown either way.
- Ruled out: value at stake: the factory holds no ETH at the block.
- Ruled out: the guardian Safe (0x7bc0...) is a separate role that can only pause; its calls are unrelated to the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
