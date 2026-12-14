---
id: heptadfactory-9be5a0f4-rotate-signer-before-migrating
format: 2
title: Heptad quote signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's own account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  name: HeptadFactory
  project: heptad
  code: verified
  code_url: https://etherscan.io/address/0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77dfacff2cceea45134aafccce5f207e18dda491'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Rotate quote signing to a fresh key and set it with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: quote-ecdsa
  source: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  file: src/HeptadFactory.sol
  line: 505
  has: ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer
  says: the price quote is recovered with plain ECDSA and must equal the stored signer address
  for:
  - evidence-1
  - justification
  - what
- id: creator-check
  source: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  file: src/HeptadFactory.sol
  line: 504
  has: SignatureChecker.isValidSignatureNow(creator, creatorDigest(lh), creatorSig)
  says: the creator's signature is verified through a helper that also accepts ERC-1271 wallet signatures
  for:
  - what
- id: creator-erc1271
  source: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 22
  - 29
  has: if (signer.code.length == 0)
  says: an account with code is asked over ERC-1271, so a creator that takes real code keeps working
  for:
  - notes
- id: set-signer
  source: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  file: src/HeptadFactory.sol
  lines:
  - 278
  - 282
  has: function setSigner(address s) external onlyOwner
  says: the owner replaces the stored signer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund-cancel
  source: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  file: src/HeptadFactory.sol
  lines:
  - 416
  - 423
  has: if (msg.sender != e.creator) revert NotCreator();
  says: a pending deposit is cancelled and refunded by its creator, with no signature
  for:
  - what
- id: refund-reclaim
  source: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  file: src/HeptadFactory.sol
  lines:
  - 437
  - 445
  has: if (msg.sender != e.creator) revert NotCreator();
  says: a stalled deposit is reclaimed after the deadline by its creator, with no signature
  for:
  - what
- id: escrow-source
  source: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  file: src/HeptadFactory.sol
  lines:
  - 403
  - 412
  has: escrows[lh] = Escrow(
  says: a launch deposit is held in escrow for the creator who paid it
  for:
  - whose
- id: team
  source: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  file: src/HeptadFactory.sol
  lines:
  - 57
  - 59
  has: every Heptad chain
  says: the verified source names the platform and its chains Heptad
  for:
  - project
- id: signer-at-block
  call: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  fn: signer()(address)
  is: '0x01f99cec3150a864adefa4ccaa5507afe9d5ceed'
  says: the stored quote signer at the pinned block
  for:
  - what
- id: signer-eoa
  code: '0x01f99cec3150a864adefa4ccaa5507afe9d5ceed'
  is: empty
  says: the signer account holds no code, so nothing is broken yet
  for:
  - justification
- id: signer-live
  nonce: '0x01f99cec3150a864adefa4ccaa5507afe9d5ceed'
  min: 1
  says: the signer key is an account that transacts
  for:
  - notes
- id: relayer-at-block
  call: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  fn: relayer()(address)
  is: '0x01f99cec3150a864adefa4ccaa5507afe9d5ceed'
  says: the relayer that must call launch is the same account as the signer
  for:
  - notes
- id: owner-at-block
  call: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  fn: owner()(address)
  is: '0x77dfacff2cceea45134aafccce5f207e18dda491'
  says: the owner that can call setSigner at the pinned block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x77dfacff2cceea45134aafccce5f207e18dda491'
  min: 1
  says: the owner key has sent transactions and can act
  for:
  - action
  - justification
- id: running
  call: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  fn: paused()(bool)
  is: false
  says: the factory is not paused at the pinned block
  for:
  - notes
- id: escrow-empty
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  is: 0
  says: the factory holds no ETH, so its escrow is empty
  for:
  - notes
- id: tokens-launched
  call: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  fn: allTokensLength()(uint256)
  is: 3
  says: three tokens have launched through this factory
  for:
  - evidence-3
- id: launch-tx
  tx: '0x1c73a7cb3cb51262466c620ec3187c59f6afb97ea3bacb0d0d2b026566dc9169'
  to: '0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5'
  ok: true
  says: a launch through this factory completed in the 90-day window
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9be5a0f4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HeptadFactory, a launch-escrow contract (verified): each launch''s price quote is checked with
    plain ECDSA against a stored signer, which setSigner (owner-only) replaces; the same platform account (0x01f99cec...,
    no code, nonce 40) is both signer and relayer, so the team holds the key itself and the action lands with it.
    PQ-17 migration notice, INFORMATIONAL (the row was LOW): nothing breaks until that account takes real code;
    an EIP-7702 delegation keeps working; the creator path asks accounts with code through ERC-1271 (line 504) and
    no fixed gas amount is set on any recovery. The escrow holds 0 ETH at the block, but deposits are escrowed creators''
    funds (whose=users); cancel and reclaim are direct signatureless calls, so impact is liveness only. A launch
    ran in October 2026, so the contract is live. Refuter agreed with no objections (20 re-run checks); reader settled
    from the sheet.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the launch path checks the creator through SignatureChecker (ERC-1271 for accounts with code, line 504) and the price quote with plain ECDSA.recover compared against the stored signer (line 505, re-read), so only the quote signer's account is exposed to the change; setSigner is owner-only (lines 278-282) and both keys are live at the block (signer=relayer 0x01f99cec with nonce 40, owner 0x77dfacff with nonce 9, both codeless); the factory is unpaused, three tokens have launched (allTokensLength 3) with a completed launch transaction in the window, and the escrow is empty while deposit, cancel and reclaim compare msg.sender and escrow state without any signature, so deposits stay refundable and the impact is liveness only. PQ-17 and INFORMATIONAL fit: a stored key one function replaces, nothing breaks until that account takes real code, and an EIP-7702 delegation keeps working. OpenZeppelin's recover forwards all remaining gas, so no fixed gas amount is on the path (not PQ-14). project=heptad is backed by the source lines naming the platform. whose left empty is consistent with an empty escrow and liveness-only impact. No other card covers this address or issue."
  claims: "18baa9323a1f33af5135cdc12c576cd7d0ddece0546fc2560aa734fa1c83ef41"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the quote is ECDSA.recover against the stored signer (line 505), the creator goes through SignatureChecker; owner-only setSigner, live owner and signer; refunds need no signature"
  claims: "18baa9323a1f33af5135cdc12c576cd7d0ddece0546fc2560aa734fa1c83ef41"
related: []
---

## What happens

A launch needs the creator's signature and a price quote from a stored signer. The quote is checked with plain ECDSA; if the signer's account takes real code, launches revert until the owner sets a new signer. An EIP-7702 delegation keeps working; deposits stay refundable without a signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x9be5a0f441f883e0986bd9c932cd4707be2f3ce5#code) recovers the price quote with ECDSA and reverts unless it matches the stored signer address.
- The [owner](https://etherscan.io/address/0x77dfacff2cceea45134aafccce5f207e18dda491) can replace the signer address at any time with setSigner.
- A [launch](https://etherscan.io/tx/0x1c73a7cb3cb51262466c620ec3187c59f6afb97ea3bacb0d0d2b026566dc9169) through this factory completed on 2026-10-25; three tokens have launched through it.

## Reviewer notes

### Mechanism

launch (lines 451-479) is relayer-only and checks two signatures in _verify (lines 500-507): the creator's through SignatureChecker.isValidSignatureNow (line 504), which asks an account that holds code over ERC-1271, and the price quote with ECDSA.recover compared with the stored signer (line 505). OpenZeppelin's recover calls the precompile with all remaining gas (ECDSA.sol line 142), so the recovery carries no fixed gas amount. Under EIP-8151 an account with real code stops recovering, so every launch reverts with BadSignature until the owner calls setSigner (lines 278-282); an account that only takes an EIP-7702 delegation keeps recovering. At the pinned block the factory is unpaused, its escrow is empty, three tokens have launched through it, the signer and relayer are the same EOA (0x01f99..., nonce 40) and the owner and treasury are another EOA (0x77df..., nonce 9). deposit, begin, cancel and reclaim compare msg.sender and escrow state and never check a signature, so they keep working: a Processing deposit is reclaimable by its creator once the signed deadline passes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the quote signer: launch compares the recovery with the stored signer directly (line 505); there is none.
- Ruled out: A break on the creator's side: that signature goes through SignatureChecker.isValidSignatureNow (line 504), which asks accounts with code over ERC-1271 (SignatureChecker.sol lines 22-29), so a creator whose account takes real code keeps launching.
- Ruled out: A fixed gas amount on the recovery: it is OpenZeppelin's ECDSA.recover, which gives the precompile all remaining gas (ECDSA.sol line 142), and the study's scan of this code found no gas constant.
- Ruled out: A failure with nobody migrating: both recoveries in a launch today recover keyless accounts, which the change still recovers, and the study lists no replay of this code, so nothing fails on activation day by itself.
- Ruled out: The relayer gate: launch is relayer-only (lines 241-244) and the change does not alter msg.sender, so a relayer account that takes real code keeps passing the check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
