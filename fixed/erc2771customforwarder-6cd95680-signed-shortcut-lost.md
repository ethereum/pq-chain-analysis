---
id: erc2771customforwarder-6cd95680-signed-shortcut-lost
format: 2
title: Relayed registry calls stop for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated signer loses only the relayed path and can call the registry directly; the gas failure
  is a separate card.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  name: ERC2771CustomForwarder
  code: verified
  code_url: https://etherscan.io/address/0x6cd956807d9e4ec85f184f03a136e5f80778871f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have registry admins call the IdentityRegistry directly, not by signed relayed requests, before their accounts
  take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  file: contracts/metatx/ERC2771CustomForwarder.sol
  line: 252
  has: ).tryRecover(request.signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  file: contracts/metatx/ERC2771CustomForwarder.sol
  line: 225
  has: isValid && recovered == request.from,
  says: the recovered address must equal the request's from
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  file: contracts/metatx/ERC2771CustomForwarder.sol
  lines:
  - 289
  - 291
  has: revert ERC2771CustomForwarder_InvalidSigner(signer, request.from);
  says: execute reverts when the signer does not match
  for:
  - evidence-1
  - what
- id: ecr0
  source: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: an empty recovery is reported as an invalid signature
  for:
  - what
- id: trusted
  call: '0xe5e6365237b0f04114f9afefc92d9c492126efbd'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  is: true
  says: the IdentityRegistry trusts this forwarder at the block
  for:
  - action
  - evidence-2
  - what
- id: trusted-imm
  source: '0xe5e6365237b0f04114f9afefc92d9c492126efbd'
  file: lib/openzeppelin-contracts/contracts/metatx/ERC2771Context.sol
  line: 23
  has: address private immutable _trustedForwarder;
  says: the registry's trusted forwarder is fixed at deployment
  for:
  - what
- id: direct
  source: '0xe5e6365237b0f04114f9afefc92d9c492126efbd'
  file: lib/openzeppelin-contracts/contracts/metatx/ERC2771Context.sol
  lines:
  - 58
  - 63
  has: return super._msgSender();
  says: the registry takes any caller other than the forwarder as the sender itself
  for:
  - action
  - justification
  - what
- id: admin-role
  call: '0xe5e6365237b0f04114f9afefc92d9c492126efbd'
  fn: hasRole(address,uint256)(bool)
  args:
  - '0x267bf8718151b522c1f7fbb4a8330a110b4f8e9e'
  - '4'
  is: true
  says: the relayed request's signer holds the registry's wallets-admin role (4) at the block
  for:
  - action
  - evidence-2
- id: lastuse
  tx: '0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5'
  to: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  ok: true
  says: a relayer's execute call to the forwarder succeeded at block 26,437,636
  for:
  - evidence-2
  - what
- id: no-owner
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: owner()
  absent: true
  says: the forwarder has no owner()
  for:
  - what
- id: no-pause
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: pause()
  absent: true
  says: the forwarder has no pause()
  for:
  - what
- id: no-upgrade
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: upgradeTo(address)
  absent: true
  says: the forwarder has no upgradeTo
  for:
  - what
- id: no-upgrade-call
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the forwarder has no upgradeToAndCall
  for:
  - what
- id: no-transfer-owner
  selector: '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  fn: transferOwnership(address)
  absent: true
  says: the forwarder has no transferOwnership
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6cd956807d9e4ec85f184f03a136e5f80778871f'
  is: '0'
  says: the forwarder holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cd95680, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself / pattern / severity: the dossier''s replay of the cited relayed request fails
    under EIP-8151 with nobody migrating (InvalidOpcode at its 99,460 gas limit, forwarded-gas check lines 402-408);
    with no eip8151_more_gas run, PQ-18 vs a rated finding is open, so the card must stay a candidate with that
    question; what-2: ''an EIP-7702 delegation still works'' is contradicted for the real request by the eip8151_signer_delegated
    replay, which fails the same way; the card should say a dele (the card was edited after this answer)'
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC2771CustomForwarder: relays ECDSA-signed calls to the IdentityRegistry, no ERC-1271, no owner,
    pause or upgrade; a migrated signer keeps the direct registry call. INFORMATIONAL PQ-19; live. The refuter''s
    objections were about gas: the EIP-8151 failure at the relayer''s limit is the separate card erc2771customforwarder-6cd95680-sender-gas-limits,
    whose more-gas question stays open there; the delegation sentence now says only that a delegated signer still
    recovers, and the justification points to the gas card.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only tryRecover (line 252) must equal request.from (225, revert 289-291); registry trusts it immutably, others pass as msg.sender (58-63); tx relayed 0x267b to registry"
  claims: "1e1e28dea95970433c6a16ecca9f4782518129cd4be347c182a6c409e173e39d"
related: []
---

## What happens

This forwarder relays ECDSA-signed calls to an IdentityRegistry that trusts it; it has no owner, pause or upgrade, and its path is live. A signer whose account takes real code cannot sign here; a delegated signer still recovers, and the signer can call the registry directly.

## Evidence

- [The forwarder](https://etherscan.io/address/0x6cd956807d9e4ec85f184f03a136e5f80778871f#code) recovers the signer with ECDSA only and reverts unless it equals the request's from address.
- [A relayed request](https://etherscan.io/tx/0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5) of a registry wallets admin went through this forwarder to the IdentityRegistry.

## Reviewer notes

### Mechanism

execute (lines 142-155) and executeBatch call _execute, which runs _validate (lines 217-228): _recoverForwardRequestSigner hashes the EIP-712 request and recovers it with ECDSA.tryRecover (line 252); signerMatch needs no error and recovered == request.from (line 225); execute reverts with InvalidSigner otherwise (lines 289-291), and a non-atomic batch skips it. tryRecover reports an error when ecrecover gives the zero address (ECDSA.sol lines 190-192), which EIP-8151 returns for a signer with real code. There is no ERC-1271 branch. The target, IdentityRegistry 0xe5e6365237b0f04114f9afefc92d9c492126efbd, reads the appended sender only when msg.sender is its immutable trusted forwarder; any other caller is taken as msg.sender (its ERC2771Context lines 58-63), so a role holder keeps every act by calling the registry directly. Guards on the signed path: the target's trust (immutable, true at the block), the request's deadline and its per-signer nonce; the forwarder has no owner, pause or upgrade selector, so nothing can close or reopen the path. The recovered signer 0x267bf8718151b522c1f7fbb4a8330a110b4f8e9e holds the registry's wallets-admin role (4) and has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _validate and _recoverForwardRequestSigner have none (lines 217-255); only a 65-byte ECDSA signature passes.
- Ruled out: a closed or dormant path: no owner, pause or upgrade selector in the runtime code, the registry trusts this forwarder at the block, and transaction 0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5 relayed a request at block 26,437,636.
- Ruled out: a fixed gas amount for the recovery: ECDSA.sol line 190 uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the replay of 0x0f8c7417cba68b07a5577d8bf8ff9908669d2e3a69c0673ae452f93c6dd578d5 that fails under EIP-8151 alone at the relayer's gas limit: a separate rated finding, erc2771customforwarder-6cd95680-sender-gas-limits, not folded in here.
- Ruled out: funds held: 0 ETH at the block (getEthBalance), and Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to this address up to block 26,438,999 (a lead); the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
