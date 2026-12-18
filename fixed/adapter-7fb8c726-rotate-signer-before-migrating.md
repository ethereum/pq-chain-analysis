---
id: adapter-7fb8c726-rotate-signer-before-migrating
format: 2
title: Adapter signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; the configurator can register a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  name: Adapter
  project: circle
  code: verified
  code_url: https://etherscan.io/address/0x232628c79982337ad0e576759d218640b382f230#code
  proxy_of: '0x232628c79982337ad0e576759d218640b382f230'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb07796fe75f32d7057ade0701e4a817268076da7'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace a signer with removeSigner then addSigner, or raise the signer cap first, before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: exec
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  lines:
  - 205
  - 212
  has: whenNotPaused nonReentrant { _verifySignature(params, signature);
  says: execute needs the contract unpaused and verifies the signer's signature before anything else
  for:
  - what
- id: wrap
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  line: 418
  has: _verifyStructHash(_hashExecutionParams(params), signature);
  says: execute's check is _verifyStructHash over the hash of the execution parameters
  for:
  - what
- id: sponsored
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  lines:
  - 241
  - 248
  has: _verifyStructHash(bundleCommitment, signature);
  says: executeSponsored runs the same signer check on its bundle hash before any token moves
  for:
  - what
- id: recover
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  lines:
  - 427
  - 431
  has: (address recoveredSigner, ECDSA.RecoverError error,) = ECDSA.tryRecover(digest, signature); if (error !=
    ECDSA.RecoverError.NoError || !isSigner(recoveredSigner)) { revert InvalidSignature();
  says: the signature is recovered with ECDSA and the call reverts unless the address is a registered signer
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile directly, with no gas amount set
  for:
  - what
- id: libzero
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 151
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns nothing is reported as an invalid signature
  for:
  - what
- id: libver
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.1.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin's, last updated in version 5.1.0
  for:
  - notes
- id: issigner
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/SignerUpgradeable.sol
  lines:
  - 73
  - 75
  has: return SignerStorage.layout().signers[addr];
  says: isSigner reads a stored mapping of registered signers
  for:
  - evidence-1
- id: add
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/SignerUpgradeable.sol
  line: 92
  has: function addSigner(address addr) external virtual onlyConfigurator {
  says: addSigner registers a signer and is open to the configurator only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/SignerUpgradeable.sol
  line: 99
  has: function removeSigner(address addr) external virtual onlyConfigurator {
  says: removeSigner removes a signer and is open to the configurator only
  for:
  - action
  - evidence-2
- id: lastone
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/SignerUpgradeable.sol
  lines:
  - 103
  - 106
  has: if (newCount == 0) { revert AtLeastOneSignerRequired();
  says: removeSigner refuses to remove the last signer
  for:
  - notes
- id: capnote
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/SignerUpgradeable.sol
  lines:
  - 115
  - 116
  has: This is NOT a multi-sig threshold (required signatures), but a cap on the total
  says: the signer threshold is a cap on how many signers exist, not a number of signatures required
  for:
  - notes
- id: capcheck
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/SignerUpgradeable.sol
  lines:
  - 132
  - 134
  has: if ($.threshold != 0 && $.signerCount + 1 > $.threshold) {
  says: adding a signer reverts when the set is already at its cap
  for:
  - action
- id: setcap
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/SignerUpgradeable.sol
  line: 119
  has: function setSignerThreshold(uint256 newThreshold) external virtual onlyConfigurator {
  says: the configurator can raise the cap on the number of signers
  for:
  - action
- id: onlyconf
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/ConfigurableUpgradeable.sol
  lines:
  - 44
  - 49
  has: if (_msgSender() != ConfigurableStorage.layout().configurator) { revert NotConfigurator(_msgSender());
  says: onlyConfigurator reverts for any caller but the stored configurator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: confset
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/ConfigurableUpgradeable.sol
  line: 67
  has: function updateConfigurator(address newConfigurator) external virtual onlyOwner {
  says: the owner can name a new configurator
  for:
  - evidence-2
- id: pausedguard
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/PausableUpgradeable.sol
  lines:
  - 135
  - 137
  has: if (paused()) revert EnforcedPause();
  says: whenNotPaused reverts while the stored pause flag is set
  for:
  - what
- id: unpause
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/PausableUpgradeable.sol
  line: 106
  has: function unpause() external virtual onlyPauser whenPaused {
  says: the pauser lifts a pause
  for:
  - notes
- id: deadline
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  line: 341
  has: if (block.timestamp > params.deadline) revert DeadlineExpired();
  says: a signed bundle expires at its deadline
  for:
  - notes
- id: execid
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  lines:
  - 403
  - 406
  has: if ($.execIdUsed[execId]) revert ExecIdUsed(); $.execIdUsed[execId] = true;
  says: each signed bundle runs once, by its execution id
  for:
  - notes
- id: limit
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  lines:
  - 348
  - 350
  has: if (instructionsLen > $.maxInstructions) revert TooManyInstructions();
  says: a bundle is limited in its number of instructions and token inputs
  for:
  - notes
- id: limitset
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  line: 310
  has: if (newMaxInstructions == 0) revert InvalidLimit();
  says: the instruction limit cannot be set to zero, so it cannot close the path
  for:
  - notes
- id: pull
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/PermitHandler.sol
  line: 95
  has: IERC20(input.token).safeTransferFrom(msg.sender, address(this), input.amount);
  says: the tokens a bundle spends are pulled from the caller
  for:
  - whose
- id: sweep
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  lines:
  - 658
  - 663
  has: IERC20(tokens[i].token).safeTransfer(residualRecipient, amount);
  says: what a bundle leaves over goes to the beneficiary named in the signed parameters
  for:
  - whose
- id: rescue
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/utils/role/RescuableUpgradeable.sol
  line: 110
  has: function rescueERC20(address token, address to, uint256 value) external virtual onlyRescuer {
  says: the rescuer can move any token out without a signature
  for:
  - notes
- id: noinit
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  lines:
  - 163
  - 165
  has: _disableInitializers();
  says: the implementation's constructor disables its own initializer
  for:
  - notes
- id: name
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  lines:
  - 45
  - 56
  has: contract Adapter is
  says: the code behind the proxy is the contract named Adapter
  for:
  - name
- id: team
  source: '0x232628c79982337ad0e576759d218640b382f230'
  file: src/adapter/Adapter.sol
  line: 2
  has: Copyright 2025 Circle Internet Group, Inc. All rights reserved.
  says: the verified Adapter source names Circle Internet Group as its author
  for:
  - project
- id: proxyadmin
  source: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/proxy/transparent/TransparentUpgradeableProxy.sol
  line: 80
  has: _admin = address(new ProxyAdmin(initialOwner));
  says: the proxy's admin is a ProxyAdmin contract it creates at deployment
  for:
  - notes
- id: upgrade
  source: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/proxy/transparent/ProxyAdmin.sol
  lines:
  - 38
  - 44
  has: function upgradeAndCall( ITransparentUpgradeableProxy proxy, address implementation, bytes memory data )
    public payable virtual onlyOwner {
  says: the ProxyAdmin's owner can replace the proxy's code
  for:
  - notes
- id: impl
  storage: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x232628c79982337ad0e576759d218640b382f230'
  says: the proxy's EIP-1967 implementation slot names the Adapter code whose source is cited
  for:
  - what
- id: paused
  call: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: count
  call: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  fn: signerCount()(uint256)
  is: 2
  says: two signers are registered at the block
  for:
  - action
  - what
- id: cap
  call: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  fn: signerThreshold()(uint256)
  is: 2
  says: the cap on the number of signers is two, so the set is full
  for:
  - action
- id: signer-a
  call: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  fn: isSigner(address)(bool)
  args:
  - '0x8f7a21f146dee516563f717d5e2fcd20b3e5005c'
  is: true
  says: 0x8f7a21f1… is a registered signer at the block
  for:
  - what
- id: signer-b
  call: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  fn: isSigner(address)(bool)
  args:
  - '0xf9b05e2e6971919cef6d87e1a55bc79a24466f26'
  is: true
  says: 0xf9b05e2e… is a registered signer at the block
  for:
  - what
- id: signer-a-code
  code: '0x8f7a21f146dee516563f717d5e2fcd20b3e5005c'
  is: empty
  says: signer 0x8f7a21f1… is an account without code
  for:
  - what
- id: signer-b-code
  code: '0xf9b05e2e6971919cef6d87e1a55bc79a24466f26'
  is: empty
  says: signer 0xf9b05e2e… is an account without code
  for:
  - what
- id: configurator
  call: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  fn: configurator()(address)
  is: '0xe41e290c76e6c8bc57e1909891516f368d554d8f'
  says: the configurator that adds and removes signers is set, not zero, at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  fn: owner()(address)
  is: '0xea731bc0c57e62407fc6ec903de1fafb16641382'
  says: the owner that can replace the configurator
  for:
  - evidence-2
- id: no1271
  bytecode: '0x232628c79982337ad0e576759d218640b382f230'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the Adapter's code
  for:
  - notes
- id: no1271-shifted
  bytecode: '0x232628c79982337ad0e576759d218640b382f230'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is not in the Adapter's code
  for:
  - notes
- id: usetx
  tx: '0xd5a23b5239c220b848ccdc84e74f79fb26735bc8aec0d242deec5f379d45a913'
  to: '0x7fb8c7260b63934d8da38af902f87ae6e284a845'
  ok: true
  says: a transaction sent to this proxy succeeded
  for:
  - evidence-3
- id: admin-owner
  call: '0xb07796fe75f32d7057ade0701e4a817268076da7'
  fn: owner()(address)
  is: '0x1403a95b6311b156434d1204a32d50037c53e0cd'
  says: the owner of the proxy's admin contract, which can replace the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7fb8c726, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Adapter proxy: execute and executeSponsored run a batch of calls only with an ECDSA signature
    from one of two registered signers (tryRecover, no ERC-1271 path); the configurator adds and removes signers
    and the owner replaces the configurator. Not paused, both signers without code, so the path is live at the block;
    the signer cap equals the signer count, so a replacement removes first. PQ-17 INFORMATIONAL: a signer is replaced
    before its account takes real code. The team name rests on the verified source''s copyright line. No correction
    by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute and executeSponsored verify one registered signer by tryRecover before running; the configurator adds and removes signers; stated live: not paused, two signers without code"
  claims: "cd059ad9581ea727b9b321f885fb6db532a369a6c28696c32c5efebd2f9a2bd5"
related: []
---

## What happens

This Adapter runs a batch of calls only with an ECDSA signature from one of its two registered signers. A signer whose account takes real code is refused until the configurator registers a new key; an EIP-7702 delegation keeps working. It is not paused, and both signers are accounts without code.

## Evidence

- [_verifyStructHash](https://etherscan.io/address/0x232628c79982337ad0e576759d218640b382f230#code) recovers the signature with ECDSA and reverts unless the address is a registered signer.
- [addSigner and removeSigner](https://etherscan.io/address/0x232628c79982337ad0e576759d218640b382f230#code) are open to the configurator, which the owner can replace.
- [This transaction](https://etherscan.io/tx/0xd5a23b5239c220b848ccdc84e74f79fb26735bc8aec0d242deec5f379d45a913) called the proxy and succeeded, so the address is in use.

## Reviewer notes

### Mechanism

Proxy 0x7fb8c726 (OpenZeppelin TransparentUpgradeableProxy 5.2.0) runs Adapter 0x232628c7. execute (Adapter.sol lines 205-225) and executeSponsored (237-262) are whenNotPaused and nonReentrant, and both reach _verifyStructHash (426-432): it builds the EIP-712 digest, calls ECDSA.tryRecover (OpenZeppelin 5.1.0, ecrecover at ECDSA.sol line 148) and reverts InvalidSignature on a recovery error or when isSigner(recovered) is false. One signature of one registered signer is enough: signerThreshold caps the number of signers and is not a quorum (SignerUpgradeable.sol lines 115-116, 132-134). Other guards: a deadline (341), size limits that cannot be zero (310, 349), a one-time execId (403-406) and, for executeSponsored, the token's own receiveWithAuthorization (857). The caller is not compared with anything. addSigner, removeSigner (never the last signer, 103-106) and setSignerThreshold are configurator-only (92, 99, 119); the owner replaces the configurator (ConfigurableUpgradeable.sol line 67). At the block: not paused; two signers, 0x8f7a21f1 and 0xf9b05e2e, both without code, at the cap of two, so addSigner alone reverts; configurator 0xe41e290c; owner 0xea731bc0. The proxy's admin 0xb07796fe is the ProxyAdmin made in its constructor (line 80); its owner 0x1403a95b can replace the code (ProxyAdmin.sol lines 38-44).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verifyStructHash calls ECDSA.tryRecover only (Adapter.sol lines 426-432); the source has no isValidSignature, and the code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a way to run instructions without a signer's signature: execute and executeSponsored are the two functions that run them and both verify first (lines 212, 248); the rescuer's rescueNative and rescueERC20 move funds out and run nothing else.
- Ruled out: a signature another party relies on later: the signature is checked in the call that uses it, with a deadline and a one-time execId.
- Ruled out: the signer acting by a direct call instead: no function names the signer as caller.
- Ruled out: a user's own signature checked here: permits and ERC-3009 authorisations are checked by the token (PermitHandler.sol lines 106, 126; Adapter.sol line 857), and pre-approved tokens need none (PermitHandler.sol line 95).
- Ruled out: a failure from the gas cost alone: ecrecover is called with no gas amount set (ECDSA.sol line 148). No replay is listed for this address, so a sender's gas limit was not tested.
- Ruled out: the implementation 0x232628c7 on its own: its constructor disables initializers (Adapter.sol line 164) and its row was removed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
