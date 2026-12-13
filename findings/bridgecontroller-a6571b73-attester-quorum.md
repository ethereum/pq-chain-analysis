---
id: bridgecontroller-a6571b73-attester-quorum
format: 2
title: Wrapped Pearl bridge mints on its two relayers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forging both relayer keys mints unbacked Wrapped Pearl within daily limits; the fix is an upgrade through a timelock.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xa6571b73489d4ebfa269a107208665df7c80aef5"
  name: "BridgeController"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa6571b73489d4ebfa269a107208665df7c80aef5#code
  proxy_of: "0xf73ed14e53c834ad06353b44be3dbcac74d96620"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc07c5b10fa35c0db94ab47484b9f667b7b649762"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge controller to check post-quantum relayer signatures.
evidence_level: source
checks:
- id: recover
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1492
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: _verifyAttesterQuorum recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: role
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1493
  has: if (!hasRole(RELAYER_ROLE, signer)) revert BC_NotAttester();
  says: each recovered signer must hold the relayer role
  for:
  - what
  - evidence-1
- id: count
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1482
  has: if (signatures.length < threshold) revert BC_BelowThreshold();
  says: a mint needs at least threshold relayer signatures
  for:
  - what
  - evidence-1
- id: threshold
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: threshold()(uint256)
  is: 2
  says: two relayer signatures are needed
  for:
  - what
  - evidence-1
  - justification
- id: mint-verify
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 838
  has: _verifyMintSignatures(pearlTxId, recipient, grossAmount, deadline, signatures);
  says: executeMint, open to anyone, checks the relayers' signatures first
  for:
  - what
  - evidence-2
- id: mint
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  line: 1029
  has: wpearl.mint(recipient, netAmount);
  says: the mint creates Wrapped Pearl for the signed recipient
  for:
  - what
  - evidence-2
  - justification
- id: daily
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: dailyMintLimit()(uint256)
  is: 500000000000000
  says: mints are capped at 5,000,000 Wrapped Pearl a day (8 decimals)
  for:
  - evidence-2
  - justification
  - notes
- id: slow-delay
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: slowMintDelay()(uint256)
  is: 86400
  says: a mint above the fast window waits one day, during which the relayers can cancel it
  for:
  - evidence-2
  - notes
- id: decimals
  call: '0x07696dcab55e62cfef953666b29fe1970518cb00'
  fn: decimals()(uint8)
  is: 8
  says: Wrapped Pearl has 8 decimals
  for:
  - notes
- id: supply
  call: '0x07696dcab55e62cfef953666b29fe1970518cb00'
  fn: totalSupply()(uint256)
  is: 440587561110243
  says: about 4.41 million Wrapped Pearl exist at the block
  for:
  - whose
  - notes
- id: not-paused
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: upgrade-auth
  source: '0xf73ed14e53c834ad06353b44be3dbcac74d96620'
  file: contracts/BridgeController.sol
  lines:
  - 1352
  - 1355
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can upgrade the controller
  for:
  - evidence-3
  - justification
  - action
- id: admin
  call: '0xa6571b73489d4ebfa269a107208665df7c80aef5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc07c5b10fa35c0db94ab47484b9f667b7b649762'
  is: true
  says: 0xc07c5b10 holds the admin role
  for:
  - evidence-3
  - justification
- id: timelock
  call: '0xc07c5b10fa35c0db94ab47484b9f667b7b649762'
  fn: getMinDelay()(uint256)
  is: 86400
  says: that admin is a timelock with a one-day delay
  for:
  - evidence-3
  - justification
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyAttesterQuorum recovers sorted distinct relayer ECDSA signatures up to threshold two; executeMint mints within daily limits; timelock admin can upgrade"
  claims: "6ba0262c91e8c909dd1c730a597d85e755269027de82138ac42f4f6288ecf6fd"
related: []
---

## What happens

This controller mints Wrapped Pearl on Ethereum for Pearl deposited on its own chain, once two relayers sign, each signature recovered with ECDSA. A quantum attacker who derives both relayer keys can mint unbacked Wrapped Pearl, up to the daily limit, and sell it to those who hold or trade it.

## Evidence

- [_verifyAttesterQuorum](https://etherscan.io/address/0xf73ed14e53c834ad06353b44be3dbcac74d96620#code) recovers each signature with ECDSA and needs two relayers.
- [executeMint](https://etherscan.io/address/0xf73ed14e53c834ad06353b44be3dbcac74d96620#code) then mints to the signed recipient, at most 5 million a day; larger mints wait a day.
- The [controller](https://etherscan.io/address/0xa6571b73489d4ebfa269a107208665df7c80aef5) is a UUPS proxy its admin, a one-day timelock, can upgrade.

## Reviewer notes

### Mechanism

executeMint (BridgeController.sol 820-881) is open to anyone, whenNotPaused and not in drain mode; it checks the deadline and that the Pearl transaction is unused, then _verifyMintSignatures builds the EIP-712 digest and _verifyAttesterQuorum (1478-1497) recovers each signature with ECDSA.recover, sorted, each a RELAYER_ROLE holder, at least threshold (2 of 2 at the block). It charges the daily mint window (dailyMintLimit) and mints at once within the fast window, else queues the mint for slowMintDelay; finalizeMint (896-) is open to anyone after it. Relayers can cancel a queued mint (cancelPendingMint, again on their signatures). The admin role, a timelock, upgrades (_authorizeUpgrade, 1352). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,600,000: 130 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xf73ed14e53c834ad06353b44be3dbcac74d96620
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0xc07c5b10fa35c0db94ab47484b9f667b7b649762
- Sourcify/Blockscout for 0xa6571b73489d4ebfa269a107208665df7c80aef5: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xf73ed14e53c834ad06353b44be3dbcac74d96620: verified, name BridgeController
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Guards read at block 26,600,000: paused() false; threshold() 2; dailyMintLimit() 5,000,000 and dailyFastMintLimit() 500,000 Wrapped Pearl; slowMintDelay() 86,400 s; tvlCap() 0, so no supply cap. 4.41 million Wrapped Pearl exist.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
