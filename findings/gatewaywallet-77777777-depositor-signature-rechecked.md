---
id: gatewaywallet-77777777-depositor-signature-rechecked
format: 2
title: Circle Gateway burns recheck depositors' signatures after minting elsewhere
status: confirmed
severity: LOW
justification: A depositor who takes real code voids its burn intent; Circle's owner can register a vouch signer to sign it.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x77777777dcc4d5a8b6e418fd04d8997ef11000ee"
  name: "GatewayWallet"
  project: circle
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77777777dcc4d5a8b6e418fd04d8997ef11000ee#code
  proxy_of: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2a6a86466f181721ec8ff946967b56f1aa4758c5"
value:
  usd: 63196635
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep a vouch signer registered, and burn a depositor's intent with its signature if the depositor's own one stops recovering.
evidence_level: source
checks:
- id: batch
  source: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  file: src/modules/wallet/Burns.sol
  lines: [276, 280]
  has: "for (uint256 i = 0; i < intents.length; i++) {"
  says: gatewayBurn processes every depositor's burn intent of the batch in one loop
  for: [what, evidence-1]
- id: recover
  source: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  file: src/modules/wallet/Burns.sol
  line: 326
  has: "ECDSA.tryRecover(digest, signature);"
  says: each burn intent's signature is recovered with ECDSA and must match the depositor
  for: [what, evidence-1, justification]
- id: revert
  source: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  file: src/modules/wallet/Burns.sol
  lines: [351, 354]
  has: "revert InvalidSignature();"
  says: a recovery that fails, for a depositor not on the contract-signer allowlist, reverts the whole burn
  for: [what, evidence-1]
- id: vouch
  source: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  file: src/modules/wallet/Burns.sol
  lines: [336, 340]
  has: "if (isContractSignatureSigner(recoveredSigner)) {"
  says: a signature by a registered vouch signer over the same intent is accepted for the depositor
  for: [evidence-2, justification, action]
- id: vouch-live-1
  call: "0x77777777dcc4d5a8b6e418fd04d8997ef11000ee"
  fn: isContractSignatureSigner(address)(bool)
  args: ["0xfd88e666f0fd61c42a747ce786d11e90795b0e7f"]
  is: true
  says: a vouch signer is registered at the block
  for: [evidence-2, justification, action]
- id: vouch-live-2
  call: "0x77777777dcc4d5a8b6e418fd04d8997ef11000ee"
  fn: isContractSignatureSigner(address)(bool)
  args: ["0xdaf42a48075f48ce8a2209a17c7a6e7ffac6c667"]
  is: true
  says: a second vouch signer is registered at the block
  for: [notes]
- id: vouch-eoa-1
  code: "0xfd88e666f0fd61c42a747ce786d11e90795b0e7f"
  is: empty
  says: the registered vouch signer is an EOA, so EIP-8151 does not void its own signatures
  for: [justification, notes]
- id: vouch-eoa-2
  code: "0xdaf42a48075f48ce8a2209a17c7a6e7ffac6c667"
  is: empty
  says: the second registered vouch signer is also an EOA
  for: [notes]
- id: unpaused
  call: "0x77777777dcc4d5a8b6e418fd04d8997ef11000ee"
  fn: paused()(bool)
  is: false
  says: the burn path is not paused at the block
  for: [notes]
- id: token
  call: "0x77777777dcc4d5a8b6e418fd04d8997ef11000ee"
  fn: isTokenSupported(address)(bool)
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: true
  says: USDC burns are enabled at the block
  for: [notes]
- id: delay
  call: "0x77777777dcc4d5a8b6e418fd04d8997ef11000ee"
  fn: withdrawalDelay()(uint256)
  is: 50400
  says: a depositor's own withdrawal waits 50,400 blocks, so it cannot take its balance back before Circle burns
  for: [what, notes]
- id: owner
  call: "0x77777777dcc4d5a8b6e418fd04d8997ef11000ee"
  fn: owner()(address)
  is: "0x2a6a86466f181721ec8ff946967b56f1aa4758c5"
  says: the owner that can add or remove vouch signers
  for: [justification, notes]
- id: owner-live
  nonce: "0x2a6a86466f181721ec8ff946967b56f1aa4758c5"
  min: 1
  says: the owner has sent transactions, so the setting and upgrade paths are live
  for: [justification, notes]
- id: add-vouch
  source: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  file: src/modules/wallet/ContractSignatureSigners.sol
  lines: [59, 63]
  has: "function addContractSignatureSigner(address signer) public onlyOwner {"
  says: the owner can register a vouch signer, which the burn path then accepts for any depositor
  for: [justification, action]
- id: self-authorized
  source: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  file: src/modules/wallet/Delegation.sol
  lines: [153, 163]
  has: "if (addr == depositor) return true;"
  says: a depositor is always authorized for its own balance, so a vouch signer needs no prior delegation for the depositor's own intent
  for: [notes]
- id: whose
  source: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  file: src/modules/wallet/Withdrawals.sol
  lines: [104, 110]
  has: "function withdraw(address token) external whenNotPaused tokenSupported(token) {"
  says: the USDC held is depositors' balances, which each depositor withdraws
  for: [notes]
- id: team
  source: "0xf7a6d9d7df917c072ac8987a820c58aa27a0e798"
  file: src/GatewayWallet.sol
  line: 2
  has: "Copyright 2025 Circle Internet Group, Inc."
  says: the source's copyright line names Circle
  for: [project]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "T-01a290ff-b610-7741-addf-2d9abcfe7fa1, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Burns.sol recovers each depositor's ECDSA signature and reverts the batch on failure; a registered vouch signer is accepted for the same intent, and the live owner can register one."
  claims: "1490e367d4c820a14c1d582e4c61dbbd72fd660a98ec88df6419ba103413f094"
- who: "skylenet:T-01a2ad7c-f654-72bb-9dea-84f2dfbda86e, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran at block 26,660,000: burns recheck each depositor's ECDSA signature and revert the batch on failure; a registered vouch signer path stays open to Circle and the owner can add one. LOW under R4 holds."
  claims: "fcc3f788db348f976f70ec8695983061863ed16c22a6fd773a3f3f55c5063d7c"
related: []
---

## What happens

Circle's Gateway burns a depositor's balance here after the depositor minted USDC elsewhere, in batches, rechecking each depositor's ECDSA signature. If one depositor's account takes real code in between, its recovery fails and the batch reverts, unless a Circle vouch signer signs that intent.

## Evidence

- [Burns.sol, lines 276 to 354](https://etherscan.io/address/0xf7a6d9d7df917c072ac8987a820c58aa27a0e798#code): each intent's signature is recovered with ECDSA, and a failed recovery reverts the whole batch.
- [Burns.sol, lines 336 to 340](https://etherscan.io/address/0xf7a6d9d7df917c072ac8987a820c58aa27a0e798#code): a registered vouch signer's signature over the same intent is accepted instead, and two are registered at the block.

## Reviewer notes

### Mechanism

`gatewayBurn` checks the burn signer's signature over the batch, decodes intents, signatures and fees, and loops `_validateAndProcessIntentPayload`. `_validateSignatureAndGetSigner` calls `ECDSA.tryRecover`; under EIP-8151 a depositor with real code recovers nothing, so path 1 fails. Path 3 (ERC-1271) is open only to depositors once allowlisted. Otherwise `revert InvalidSignature()` undoes the whole batch. Circle has already minted on the destination chain against the intent, so Circle is the party that relied on the signature (PQ-15). The withdrawal delay of 50,400 blocks keeps a depositor from taking its balance back first without migrating. Path 2 lets a registered vouch signer sign the same digest, so the same act stays open to Circle: the owner can register a vouch signer (`addContractSignatureSigner`, onlyOwner) and the burn signer recomposes the batch with that signature. LOW ("the same act stays open to the affected party by another path", and a setting).

Read under R4 (the owner, 2026-12-25): stays LOW; the same act stays open to Circle through a registered vouch signer.

### Checks

- eth_getCode at block 26,660,000: 163 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xf7a6d9d7df917c072ac8987a820c58aa27a0e798
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: 0x2a6a86466f181721ec8ff946967b56f1aa4758c5
- the verified source of 0xf7a6d9d7df917c072ac8987a820c58aa27a0e798 can upgrade: _authorizeUpgrade in GatewayCommon does not always revert
- Sourcify/Blockscout/Routescan for 0x77777777dcc4d5a8b6e418fd04d8997ef11000ee: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xf7a6d9d7df917c072ac8987a820c58aa27a0e798: verified, name GatewayWallet
- value at block 26,660,000: 0.00 ETH + 1 priced token = $63,196,635
- the path is live at the block: paused() false, USDC supported, both registered vouch signers EOAs, owner nonce 18.
- the vouch path has no depositor registration: `isContractSignatureSigner` is the only check on the recovered signer, and `_wasEverAuthorizedForBalance` is true when sourceSigner == sourceDepositor.
- resolved: the TEE's policy for a migrated EOA is off-chain; the LOW rests on the owner's setting and upgrade path, not on the TEE's practice.
- ruled out: the operator signers (batch and burn signers) are other cards, PQ-4 and PQ-17; this card is about depositors' signatures only.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the selector scan of #3703; judged LOW because the vouch path stays open to Circle.
- 2026-12-20: confirmed by skylenet:T-01a290ff-b610-7741-addf-2d9abcfe7fa1; re-read every fact, check and guard at the block, reworded the justification to the owner's setting, and added the live guards.
- 2026-12-25: re-read under R4, the owner, 2026-12-25: stays LOW; the same act stays open to Circle through a registered vouch signer.

