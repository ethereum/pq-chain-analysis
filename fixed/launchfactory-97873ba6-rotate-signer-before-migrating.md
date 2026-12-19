---
id: launchfactory-97873ba6-rotate-signer-before-migrating
format: 2
title: LaunchFactory's price signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Launches priced by signature fail if the signer takes real code; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97873ba61d9c8081b2ca966c443369b4d976116c'
  name: LaunchFactory
  code: verified
  code_url: https://etherscan.io/address/0x97873ba61d9c8081b2ca966c443369b4d976116c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0bbc8c62693cf85e05f2735a7ecf84f3327a177'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the price signer with setPriceSigner, through the 48-hour timelock, before that key's account takes
  real code.
evidence_level: source
checks:
- id: signedpath
  source: '0x97873ba61d9c8081b2ca966c443369b4d976116c'
  file: src/core/LaunchFactory.sol
  lines:
  - 450
  - 451
  has: if (cfg.source == PriceSource.SIGNED) {
  says: a quote whose price source is SIGNED goes through the signature check
  for:
  - what
- id: ecdsa
  source: '0x97873ba61d9c8081b2ca966c443369b4d976116c'
  file: src/core/LaunchFactory.sol
  line: 470
  has: ECDSA.tryRecoverCalldata(digest, sp.signature)
  says: the price signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x97873ba61d9c8081b2ca966c443369b4d976116c'
  file: src/core/LaunchFactory.sol
  line: 471
  has: signer != priceSigner
  says: the recovered address must equal the stored price signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x97873ba61d9c8081b2ca966c443369b4d976116c'
  file: src/core/LaunchFactory.sol
  lines:
  - 303
  - 307
  has: function setPriceSigner(address newSigner) external onlyOwner {
  says: the owner replaces the price signer with a non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: psigner
  call: '0x97873ba61d9c8081b2ca966c443369b4d976116c'
  fn: priceSigner()(address)
  is: '0x7924670c874f44fcb70d3e9af4c7ae9ce294ad54'
  says: the stored price signer
  for:
  - action
  - what
- id: pscode
  code: '0x7924670c874f44fcb70d3e9af4c7ae9ce294ad54'
  is: empty
  says: the price signer account has no code at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x97873ba61d9c8081b2ca966c443369b4d976116c'
  fn: owner()(address)
  is: '0xd0bbc8c62693cf85e05f2735a7ecf84f3327a177'
  says: the owner that can call setPriceSigner
  for:
  - action
  - evidence-2
  - justification
- id: delay
  call: '0xd0bbc8c62693cf85e05f2735a7ecf84f3327a177'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the owner is a timelock with a 172,800 second (48 hour) delay
  for:
  - action
  - evidence-2
- id: paused
  call: '0x97873ba61d9c8081b2ca966c443369b4d976116c'
  fn: paused()(bool)
  is: true
  says: the factory is paused at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-97873ba6, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LaunchFactory''s price signer must rotate before its account takes real code. LaunchFactory takes
    a signed opening price for some quotes, from one stored ECDSA key, the price signer. If that key''s account
    takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The factory is paused now.
    Replace the price signer with setPriceSigner, through the 48-hour timelock, before that key''s account takes
    INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

LaunchFactory takes a signed opening price for some quotes, from one stored ECDSA key, the price signer. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The factory is paused now.

## Evidence

- [createLaunch](https://etherscan.io/address/0x97873ba61d9c8081b2ca966c443369b4d976116c#code) recovers the price signature with ECDSA and requires the stored price signer.
- [setPriceSigner](https://etherscan.io/address/0x97873ba61d9c8081b2ca966c443369b4d976116c#code) lets the owner, a 48-hour timelock contract, replace the key.
- The [price signer](https://etherscan.io/address/0x7924670c874f44fcb70d3e9af4c7ae9ce294ad54) holds no code at the block, and the factory's paused flag reads true.

## Reviewer notes

### Mechanism

createLaunch calls _price; for a quote whose source is SIGNED (lines 450-451) _verifySigned recovers the EIP-712 digest with ECDSA.tryRecoverCalldata and reverts BadPriceSignature unless the recovered address equals the stored priceSigner (lines 470-471). No ERC-1271 path exists. setPriceSigner (onlyOwner, non-zero) replaces the key; renounceOwnership always reverts, so the setter stays reachable. The owner is a contract answering getMinDelay() = 172,800 s. Under EIP-8151 a signer account with real code recovers nothing, so SIGNED launches revert until the owner sets a new signer. Quotes priced by Chainlink or vault NAV do not use the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: LaunchFactory has no such call (only ECDSA.tryRecoverCalldata, lines 470-471).
- Ruled out: Renounced or dead owner: owner() is a live contract with a 172,800 s delay, and renounceOwnership always reverts.
- Ruled out: Fixed gas: the recovery is OpenZeppelin ECDSA, which forwards all gas; no gas amount is fixed here.
- Ruled out: Unset key: priceSigner is non-zero, and an EOA with no code at the block.

### Questions

- Which quotes of the registry 0x40a6ac37c8a887723175adca9a6fd66b5d2e5e5a have source SIGNED at the block? Only its QuoteSet logs show it.
- Who holds the price signer key, and who can propose on the owner timelock? Only logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
