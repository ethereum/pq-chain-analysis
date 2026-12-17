---
id: eliteforces-64def90e-rotate-signer-before-migrating
format: 2
title: Presale stops accepting signatures if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the presale signer's account takes real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  name: EliteForces
  code: verified
  code_url: https://etherscan.io/address/0x64def90eacd6437262c76e0a103ed00ab0ea72a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2b2703197928c7895e9c0ab775d9f9f63eeaa340'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setUpPresale before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  file: EliteForces.sol
  line: 2424
  has: address recoveredAddress = digest.recover(signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  file: EliteForces.sol
  line: 2427
  has: recoveredAddress == _presaleConfig.whitelistSigner,
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  file: EliteForces.sol
  lines:
  - 2291
  - 2313
  has: 'whitelistSigner: whitelistSigner,'
  says: setUpPresale writes the signer and presale window into storage
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  file: EliteForces.sol
  line: 2295
  has: ) external onlyOwner {
  says: setUpPresale can only be called by the contract owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  fn: owner()(address)
  is: '0x2b2703197928c7895e9c0ab775d9f9f63eeaa340'
  says: the owner that can call setUpPresale is 0x2b2703197928c7895e9c0ab775d9f9f63eeaa340
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x2b2703197928c7895e9c0ab775d9f9f63eeaa340'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x2b2703197928c7895e9c0ab775d9f9f63eeaa340'
  is: 27
  says: the owner account is live and has sent 27 transactions
  for:
  - evidence-2
- id: signer
  call: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  fn: presaleConfig()(address,uint32,uint32)
  is:
  - '0x6bbe0df92e9a11c82563537ec5c87ff59ff842c3'
  - 1636734991
  - 1636821346
  says: the stored signer is 0x6bbe0df92e9a11c82563537ec5c87ff59ff842c3 and the window ended in 2021
  for:
  - evidence-3
  - what
- id: signercode
  code: '0x6bbe0df92e9a11c82563537ec5c87ff59ff842c3'
  is: empty
  says: the stored presale signer has no code at the block
  for:
  - evidence-3
- id: ended
  call: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  fn: mintPresaleTokens(uint256,uint256,bytes)
  args:
  - 1
  - 1
  - 0x
  reverts_with: 'Elite Forces: presale ended'
  says: a presale mint reverts at the block because the presale has ended
  for:
  - evidence-3
  - what
- id: supply
  call: '0x64def90eacd6437262c76e0a103ed00ab0ea72a9'
  fn: totalSupply()(uint256)
  is: 200
  says: 200 tokens have been minted at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-64def90e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EliteForces 0x64def90e: presale mints recover an ECDSA signature against the stored whitelist signer
    0x6Bbe...42c3 (no code); setUpPresale is onlyOwner and the owner 0x2B2703197928c7895E9c0aB775D9F9F63EEAA340
    is a live EOA (nonce 27). The presale window ended in 2021, but the owner can reopen it with setUpPresale, so
    the path is dormant, not closed. INFORMATIONAL PQ-17 migration notice. Refuter agreed; no corrections.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresaleTokens recovers ECDSA and compares presaleConfig.whitelistSigner (EliteForces.sol:2424-2427); onlyOwner setUpPresale (2295) rotates it; node confirms signer, owner, ended window, supply 200."
  claims: "c39c475786bf8e48707f90575c92e9feed3fd54ae59053d5a98828045162e6c5"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresaleTokens recovers ECDSA and compares presaleConfig.whitelistSigner (EliteForces.sol:2424-2427); onlyOwner setUpPresale (2295) rotates it; node confirms signer, owner, ended window, supply 200."
  claims: "c39c475786bf8e48707f90575c92e9feed3fd54ae59053d5a98828045162e6c5"
related: []
---

## What happens

Presale mints need the stored signer's ECDSA signature. The presale has ended; the owner can reopen it. If that signer's account takes real code, presale mints fail until the owner replaces the signer with setUpPresale. An EIP-7702 delegation at the signer still works. 200 tokens have been minted.

## Evidence

- [Verified source](https://etherscan.io/address/0x64def90eacd6437262c76e0a103ed00ab0ea72a9#code) recovers the presale signature with ECDSA and requires the stored whitelist signer (lines 2424-2428).
- [setUpPresale](https://etherscan.io/address/0x64def90eacd6437262c76e0a103ed00ab0ea72a9#code) is onlyOwner and writes the stored signer; the owner is 0x2B2703197928c7895E9c0aB775D9F9F63EEAA340.
- The [stored signer](https://etherscan.io/address/0x64def90eacd6437262c76e0a103ed00ab0ea72a9#code) is 0x6Bbe0DF92E9a11C82563537EC5C87FF59FF842c3, its account has no code, and the presale window ended in 2021; presale mints revert at this block.

## Reviewer notes

### Mechanism

mintPresaleTokens (EliteForces.sol lines 2374-2445) builds an EIP-712 digest over msg.sender and maxCount, recovers it with digest.recover(signature) (line 2424; the ECDSA library calls ecrecover at line 454) and requires the recovered address to equal presaleConfig.whitelistSigner (lines 2425-2429). There is no ERC-1271 path. setUpPresale (lines 2291-2316, onlyOwner at line 2295) writes a new whitelistSigner, startTime and endTime into presaleConfig (lines 2309-2313). At block 26,438,999 the stored signer is 0x6bbe0df92e9a11c82563537ec5c87ff59ff842c3 (an account with no code), the window is 1636734991 to 1636821346 (November 2021), and mintPresaleTokens reverts "Elite Forces: presale ended" because the block timestamp is 1794969479. The owner 0x2b2703197928c7895e9c0ab775d9f9f63eeaa340 is an account with no code and nonce 27, so it can call setUpPresale to reopen the presale with a new signer. Under EIP-8151 ecrecover returns empty output for an account with real code, so ECDSA.tryRecover sees address(0) and recover reverts "ECDSA: invalid signature" (lines 373-380, 454-456): presale mints then fail for every buyer until the owner replaces the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: none; mintPresaleTokens recovers with ECDSA directly and compares the address (lines 2424-2428).
- Ruled out: Implementation-only: not a proxy; the code at the address has no DELEGATECALL and 200 tokens are minted (totalSupply 200).
- Ruled out: Key state: presaleConfig.whitelistSigner is set to 0x6bbe0df92e9a11c82563537ec5c87ff59ff842c3 and that account has no code at the block, so its signatures work today.
- Ruled out: Path closed: the presale window ended and mintPresaleTokens reverts "Elite Forces: presale ended", but setUpPresale is onlyOwner and takes a new signer and window; the owner is a live account (nonce 27), so the path is dormant, not closed for good.
- Ruled out: PQ-15: the signature is checked in the same call that uses it (mintPresaleTokens), not on a later step.
- Ruled out: Gas: ECDSA.recover calls ecrecover with forwarded gas (line 454); there is no fixed gas amount, so nothing fails on activation day with nobody migrating.
- Ruled out: Direct path: mintTokens is the public sale, takes no signature and charges the sale price; it does not replace the presale whitelist signature.
- Ruled out: Value: 0 ETH and no priced tokens at the block (tool read); copies 1 and no scan leads in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
