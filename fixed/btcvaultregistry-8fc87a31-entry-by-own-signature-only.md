---
id: btcvaultregistry-8fc87a31-entry-by-own-signature-only
format: 2
title: Vault providers cannot register an operation key whose account has real code
status: confirmed
severity: INFORMATIONAL
justification: Under the change, a new key whose account has moved to real code is refused; nothing the registry
  holds is affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541'
  name: BTCVaultRegistry
  code: verified
  code_url: https://etherscan.io/address/0x7e261717b734e2568f2571d262773a7f51adca87#code
  proxy_of: '0x7e261717b734e2568f2571d262773a7f51adca87'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell vault providers to set each new operation key before its account takes real code; an EIP-7702 delegation
  still works.
evidence_level: source
checks:
- id: src-set
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/BTCVaultRegistry.sol
  line: 380
  has: function setOperationEthKey(address newOpEthKey, bytes calldata ethPopSignature) external whenNotFrozen {
  says: setOperationEthKey takes a new operation key and carries the whenNotFrozen guard
  for:
  - action
  - evidence-1
  - what
- id: src-call
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/BTCVaultRegistry.sol
  line: 381
  has: VPKeyRegistryLogic.appendOperationEthKey(
  says: the registry passes the caller and the new key to the key-registry library
  for:
  - what
- id: src-lib
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/VPKeyRegistryLogic.sol
  lines:
  - 243
  - 245
  has: revert Errors.VaultProviderNotRegistered();
  says: a caller with no provider record reverts VaultProviderNotRegistered
  for:
  - what
- id: src-pop
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/VPKeyRegistryLogic.sol
  line: 249
  has: if (!EthProofOfPossession.verify(newOpEthKey, caller, "", ethPopSignature)) {
  says: the new key must give a proof-of-possession signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-recover
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/EthProofOfPossession.sol
  line: 41
  has: return ECDSA.recover(ethSignedHash, signature) == newOpEthKey;
  says: the proof is an ECDSA recovery compared with the new key itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-write
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/VPKeyRegistryLogic.sol
  line: 258
  has: 'opEthKeyVersions[caller][newVersion] = BTCVaultRegistryTypes.OpEthKeyVersion({key: newOpEthKey, epoch: epoch});'
  says: the key is stored only after the proof, at the end of the function
  for:
  - evidence-1
  - justification
  - what
- id: src-bootstrap
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/VPKeyRegistryLogic.sol
  lines:
  - 154
  - 158
  has: if (!EthProofOfPossession.verify(opEthKey, msg.sender, "", params.ethPopSignature)) {
  says: the optional key set at registration needs the same proof before it is stored
  for:
  - notes
- id: src-bump
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/BTCVaultRegistry.sol
  line: 388
  has: ++vpKeyEpoch
  says: a successful key append bumps the registry key epoch
  for:
  - notes
- id: src-reg-bump
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/BTCVaultRegistry.sol
  line: 285
  has: params.epoch = ++vpKeyEpoch;
  says: a successful registration bumps the same epoch
  for:
  - notes
- id: src-unfreeze
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/utility/TBVTemplateUpg.sol
  lines:
  - 39
  - 45
  has: hasRole(_ADMIN_ROLE(), msg.sender) || hasRole(_PAUSE_GUARDIAN_ROLE(), msg.sender)
  says: unfreeze is allowed for the protocol admin or a pause guardian
  for:
  - evidence-2
  - what
- id: src-unfreeze-body
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/utility/TBVPausableUpg.sol
  lines:
  - 63
  - 69
  has: pauseState = PauseState.None;
  says: unfreeze clears the frozen state when the registry is frozen
  for:
  - evidence-2
  - what
- id: src-upgrade
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/utility/TBVTemplateUpg.sol
  line: 48
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: an upgrade needs the protocol admin, so the code can change later
  for:
  - notes
- id: pause
  call: '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541'
  fn: pauseState()(uint8)
  is: 1
  says: the registry is frozen at the block
  for:
  - evidence-2
  - what
- id: epoch
  call: '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541'
  fn: vpKeyEpochCurrent()(uint64)
  is: 0
  says: 'the key epoch is zero: no registration or key append has gone through'
  for:
  - what
- id: frozen-call
  call: '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541'
  fn: setOperationEthKey(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  reverts_with: '0xc9327d7f'
  says: setOperationEthKey reverts TBV_Frozen at the block
  for:
  - what
- id: admin-role
  call: '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x1ed62fc876d64f57d676f69de3c912671b23b0ea264a0d39c39294757f190268'
  - '0xdec656861922d11a3f08e8ba3631ccdea877d9d3'
  is: true
  says: the protocol admin role is held at the block
  for:
  - evidence-2
  - what
- id: pguard1
  call: '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6839acc9a49511579c32abd67326f80d9d304424c76c1028836ceae0a1fa325a'
  - '0xbd8aefa24bd875c6a36c4dc3be818059372df2b0'
  is: true
  says: a pause guardian holds its role at the block
  for:
  - evidence-2
  - what
- id: pguard2
  call: '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6839acc9a49511579c32abd67326f80d9d304424c76c1028836ceae0a1fa325a'
  - '0xcd9e54aca1b7fb9bce10208201b01559a6b01949'
  is: true
  says: a second pause guardian holds the role at the block
  for:
  - evidence-2
  - what
- id: bip322
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/BTCProofOfPossession.sol
  line: 339
  has: Secp256k1.recover(uint256(msgHash), recoveryId, uint256(r), uint256(s));
  says: the BTC proof at registration uses pure curve arithmetic, not the precompile
  for:
  - notes
- id: bip340
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/helpers/BIP340Utils.sol
  lines:
  - 40
  - 41
  has: address rvh = ecrecover(sp, 27, bytes32(px), ep);
  says: the BIP-340 check uses ecrecover as curve arithmetic against a derived address
  for:
  - notes
- id: v0-default
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/VPKeyRegistryLogic.sol
  lines:
  - 356
  - 357
  has: if (latest == 0) return provider;
  says: until a key is appended, a provider's operation key is its admin address
  for:
  - notes
- id: gas-all
  bytecode: '0x0054f2ec75889bba6ee7ed784d883290ee9cb173'
  has: 82805260015afa
  says: the library's recovery is a STATICCALL to address 1 given all gas
  for:
  - notes
- id: link
  bytecode: '0x7e261717b734e2568f2571d262773a7f51adca87'
  has: 730054f2ec75889bba6ee7ed784d883290ee9cb173
  says: the implementation calls the key-registry library at that address
  for:
  - notes
- id: ack-other
  source: '0x7e261717b734e2568f2571d262773a7f51adca87'
  file: src/protocol/lib/PeginLogic.sol
  line: 733
  has: address actualSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: the ACK signature check on the same contract is a separate path
  for:
  - notes
- id: unfrozen-call
  call: '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541'
  fn: setOperationEthKey(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xcd408fe8'
  override:
    '0x8fc87a314b34371761a4f9f08cf8a0b4cb051541':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the freeze lifted, a caller with no provider record is refused VaultProviderNotRegistered
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8fc87a31, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card states the freeze but not that the registry has never been used: vpKeyEpochCurrent()
    is 0, so no vault provider exists and setOperationEthKey reverts VaultProviderNotRegistered for every caller
    even after an unfreeze; it should say a provider must register first (a gated, fee-paying path) and that the
    signed path has no caller at the block. (the card was edited after this answer)'
- who: reader-82, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The BTCVaultRegistry proxy runs 0x7e261717 and delegates key logic to the library 0x0054f2ec.
    setOperationEthKey (whenNotFrozen) calls VPKeyRegistryLogic.appendOperationEthKey, which requires a provider
    record and then EthProofOfPossession.verify: an EIP-191 hash bound to the action, the new key, the caller, this
    address and the chain id must recover to the new key itself (ECDSA.recover == newOpEthKey). The key is stored
    only after that, and the operation key bootstrapped at registration takes the same proof. So a new operation
    key whose account has real code cannot be registered: PQ-21 entry-by-own-signature-only, INFORMATIONAL, impact
    liveness, re-rated from LOW. At the block pauseState is 1 (Frozen) and vpKeyEpochCurrent is 0, so nothing has
    registered and the path is dormant; unfreeze is open to the admin 0xdec656861922d11a3f08e8ba3631ccdea877d9d3
    and two pause guardians, so it is not closed for good. Correction after the refuter''s objection: the third
    sentence now says the registry is frozen and no provider has registered, and a new unfrozen-call check shows
    setOperationEthKey still reverts VaultProviderNotRegistered (0xcd408fe8) with the freeze lifted by a state override
    on the pauseState slot. The refuter''s other points were notes-level and sit in ruled_out.'
- who: "reader-82"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setOperationEthKey reaches EthProofOfPossession, whose ECDSA.recover is compared with the new key itself; the registry is frozen (pauseState 1) and unfreeze is open to the admin and two pause guardians"
  claims: "6539161d4f43f90ed1d43b66cc193068b407fa0b399d5a089528b9ffb069ee9e"
related: []
---

## What happens

A vault provider's admin sets a new operation key, and the key must sign for itself with ECDSA. Under the change, a key whose account has real code cannot be set; an EIP-7702 delegation still can. The registry is frozen and no provider has registered; an admin can unfreeze it.

## Evidence

- [setOperationEthKey](https://etherscan.io/address/0x7e261717b734e2568f2571d262773a7f51adca87#code) appends a new operation key after an ECDSA signature recovers to that key.
- [unfreeze](https://etherscan.io/address/0x7e261717b734e2568f2571d262773a7f51adca87#code) lets the protocol admin or a pause guardian lift the freeze; the registry is frozen at the block.

## Reviewer notes

### Mechanism

The proxy runs BTCVaultRegistry 0x7e261717 and delegates key logic to the library 0x0054f2ec. setOperationEthKey (BTCVaultRegistry.sol, line 380) carries whenNotFrozen and calls VPKeyRegistryLogic.appendOperationEthKey (line 381) with msg.sender as the provider admin. That function reverts VaultProviderNotRegistered unless the caller has a provider record (lines 243-245), then requires EthProofOfPossession.verify(newOpEthKey, caller, "", sig) (line 249): an EIP-191 hash bound to the action, the new key, the caller, this address and the chain id must recover to the new key itself (EthProofOfPossession.sol, line 41). The key is stored only after that (line 258). Registration's optional operation key takes the same proof (lines 155, 158); those are the only two writes to the mapping. A provider's operation key defaults to its admin address until one is appended (line 357). Every successful registration or append bumps vpKeyEpoch (BTCVaultRegistry.sol, lines 285, 388); it is 0 at the block. The registry is frozen at the block and the call reverts TBV_Frozen; unfreeze is open to ADMIN or PAUSE_GUARDIAN (TBVTemplateUpg.sol lines 39-45; TBVPausableUpg.sol lines 63-69), both roles held, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call that sets an operation key without its signature: setOperationEthKey is the only registry function calling appendOperationEthKey (line 381), and both writes to the mapping (lines 158, 258) follow EthProofOfPossession.verify.
- Ruled out: the caller's own account code: the recovery is compared with the new key, not the caller (line 41), so an admin whose account has real code can still append a key without it.
- Ruled out: the BTC proof at registration: the P2WPKH path recovers with pure Solidity (BTCProofOfPossession.sol line 339) and the BIP-340 path uses ecrecover as curve arithmetic against a derived address (BIP340Utils.sol lines 40-41), so no account's code is involved.
- Ruled out: a fixed gas amount on the recovery: the library gives the precompile all gas (gas-all), so only an account with real code is refused, not the append itself.
- Ruled out: a path closed for good: it reverts TBV_Frozen at the block, but unfreeze is open to the admin and two pause guardians (src-unfreeze, admin-role, pguard1, pguard2) and the admin can upgrade (src-upgrade).
- Ruled out: a provider already registered or a key already set: the epoch is 0 and every registration or append bumps it (epoch, src-bump, src-reg-bump), so nothing has gone through this code; an earlier implementation's state cannot show in the epoch.
- Ruled out: the ACK check at PeginLogic.sol line 733: this contract also re-checks ACK signatures on chain, a different issue, not folded into this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
