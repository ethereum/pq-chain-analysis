---
id: depositwallet-e4aec02d-rotate-signer-before-migrating
format: 2
title: DepositWallet owner must hand over before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can first hand the wallet to a new account.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  name: "DepositWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c#code
  proxy_of: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  copies: 26
  family: "0x233c4b01a490c9b9029b25fbb28bec1d84599bc37cf118f50d49f7b4cfffb396"
  upgradeable: "yes"
  admin: "0x623ac749858298ee338bdf705d2b0570d4551838"
value:
  usd: 58
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the owner sign a batch naming a new owner, and complete the handover, before its account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000058ca52ebe0dadfdf531cde7062e76746de4db1eb"
  says: the proxy runs the verified DepositWallet implementation
  for:
  - notes
- id: owner
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  fn: owner()(address)
  is: "0x623ac749858298ee338bdf705d2b0570d4551838"
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
  - admin
- id: owner-code
  code: "0x623ac749858298ee338bdf705d2b0570d4551838"
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: "0x623ac749858298ee338bdf705d2b0570d4551838"
  is: 1
  says: the owner has sent one transaction
  for:
  - notes
- id: execute-gate
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [187, 189]
  has: isValidSignature(batchDigest, _signature) == ERC1271_MAGIC_VALUE, InvalidSignature()
  says: every batch, the wallet's only entry point for an outside call, needs a valid signature
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-ecdsa-only
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [448, 450]
  has: 'return (signer != address(0)) && (ECDSA.tryRecoverCalldata(hash, signature) == signer);'
  says: the signature check is always plain ECDSA against the resolved signer, regardless of that signer's code
  for:
  - evidence-1
  - justification
  - what
- id: onlyself-mod
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [69, 72]
  has: require(msg.sender == address(this), OnlySelf());
  says: transferOwnership and the upgrade function run only from inside a signed batch, never by a direct call
  for:
  - evidence-2
  - justification
  - what
- id: transferownership-src
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [243, 245]
  has: function transferOwnership(address _newOwner) external onlySelf {
  says: transferOwnership is the owner's own replacement path, reachable only through a signed batch
  for:
  - action
  - evidence-2
  - what
- id: handover-ecdsa
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/libraries/Ownable.sol
  line: 151
  has: require(ECDSA.recoverCalldata(digest, _signature) == pending, InvalidSignature());
  says: completing the handover needs the new owner's own ECDSA signature, not the old owner's
  for:
  - action
  - evidence-2
  - what
- id: exec-nofactory
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  data: "0xe8c8bf64000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x623ac749858298ee338bdf705d2b0570d4551838"
  reverts: true
  says: not even the owner can call execute directly; only the factory may
  for:
  - evidence-2
  - what
- id: initialize-again
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  fn: initialize(address)
  args:
  - "0x000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: initialize cannot set another owner
  for:
  - notes
- id: pause-src
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  line: 282
  has: function pause() external onlyOwner {
  says: the owner pauses the wallet by a direct call, without a signature
  for:
  - evidence-2
  - what
- id: timelock-guard
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [76, 80]
  has: block.timestamp > paused() + DepositWalletFactory(factory()).timelockDelay(),
  says: paused-only functions open once the factory's timelock delay has passed since the pause
  for:
  - evidence-2
  - what
- id: withdraw20-src
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [307, 312]
  has: _token.safeTransfer(_to, _amount);
  says: withdrawERC20 is a direct owner call, open once paused past the timelock
  for:
  - evidence-2
  - what
  - whose
- id: withdraw1155-src
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWallet.sol
  lines: [323, 329]
  has: ERC1155(_token).safeBatchTransferFrom(address(this), _to, _ids, _amounts, "");
  says: withdrawERC1155 is a direct owner call, open once paused past the timelock
  for:
  - evidence-2
  - what
- id: delay-bounds
  source: "0x58ca52ebe0dadfdf531cde7062e76746de4db1eb"
  file: src/DepositWalletFactory.sol
  line: 307
  has: require(_timelockDelay > 0 && _timelockDelay <= MAX_TIMELOCK_DELAY, InvalidTimelockDelay());
  says: the factory admin can set the delay, but never above its maximum
  for:
  - notes
- id: factory
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  fn: factory()(address)
  is: "0x00000000000fb5c9adea0298d729a0cb3823cc07"
  says: the wallet's factory
  for:
  - notes
- id: timelock
  call: "0x00000000000fb5c9adea0298d729a0cb3823cc07"
  fn: timelockDelay()(uint256)
  is: "3600"
  says: the timelock delay is one hour at the block
  for:
  - what
- id: max-delay
  call: "0x00000000000fb5c9adea0298d729a0cb3823cc07"
  fn: MAX_TIMELOCK_DELAY()(uint256)
  is: "604800"
  says: the delay can never exceed seven days
  for:
  - notes
- id: not-paused
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  fn: paused()(uint256)
  is: "0"
  says: the wallet is not paused at the block
  for:
  - notes
- id: pause-by-owner
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  data: "0x8456cb59"
  from: "0x623ac749858298ee338bdf705d2b0570d4551838"
  is: "0x"
  says: the owner's direct call to pause succeeds at the block
  for:
  - evidence-2
  - what
- id: pause-by-other
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  data: "0x8456cb59"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: anyone else's call to pause reverts with Unauthorized
  for:
  - notes
- id: withdraw-needs-pause
  call: "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  fn: withdrawERC20(address,address,uint256)()
  args:
  - "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  - "0x623ac749858298ee338bdf705d2b0570d4551838"
  - "1"
  from: "0x623ac749858298ee338bdf705d2b0570d4551838"
  reverts_with: "0x6cd60201"
  says: the owner's withdrawal reverts with NotPaused until it pauses first
  for:
  - what
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  is: "0"
  says: the wallet holds no ETH, which only a batch could move
  for:
  - notes
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c"
  is: "58059606"
  says: the wallet holds 58.06 USDC
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-17
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute is the only entry and its signer check is always ECDSA (lines 442-451, comment line 449); transferOwnership is self-only; checks ok."
  claims: "c70011ce1d5d5d0ac64fbbc1eb19333ec85a37323ba084a20d75eeda7bbceb87"
- who: "skylenet:T-01a263fd-8d1d-7571-83c0-fad0e57a0519, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Batches always ECDSA (DepositWallet.sol 448-450), handover onlySelf (243); pause (282) and withdrawERC20/1155 (307-329) stay direct owner calls after the 3600 s timelock, read at block"
  claims: "46ee06c878427ae2891f0505bce0841887fc4e0efdae7cbdb663e7bdc55383d1"
related: []
---

## What happens

This DepositWallet runs a batch only if its owner, or a session signer it named, signs with ECDSA, whatever code the owner has. If the owner takes real code, its batches fail and it cannot name a new owner; it can still pause, then withdraw tokens directly after an hour.

## Evidence

- [execute](https://sourcify.dev/server/repo-ui/1/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb) is the wallet's only outside entry point, and its signature check always does plain ECDSA, never ERC-1271, against the resolved signer.
- [transferOwnership](https://sourcify.dev/server/repo-ui/1/0x58ca52ebe0dadfdf531cde7062e76746de4db1eb) runs only inside a signed batch; pause and the ERC20 and ERC1155 withdrawals are direct owner calls.
- The [wallet](https://etherscan.io/address/0xe4aec02dbf2e09d4b58581d4267d02b20d6c332c) holds 58.06 USDC.

## Reviewer notes

### Mechanism

The address is a minimal proxy (LibClone, with factory and id args) of DepositWallet 0x58ca52eb, initialized. Its only outside entry, execute (lines 172-215), is onlyFactory and requires isValidSignature == the ERC-1271 magic value (line 188). isValidSignature (401-423) resolves the signer (owner, or an authorized session signer); the override _erc1271IsValidSignatureNowCalldata (442-451) is "always ECDSA, regardless of signer.code.length" (line 449). transferOwnership, the session-signer setters and upgrade are onlySelf (69-72), reachable only from a signed batch. transferOwnership (243-245) sets a pending owner; the handover completes on the new owner's own ECDSA signature (Ownable.sol line 151). Once the owner's address has real code, no owner batch runs and the owner cannot be replaced. Direct owner calls remain, checked by msg.sender alone (Ownable.sol line 98): pause (line 282), then after the factory's timelockDelay (onlyPaused, 74-81; 3,600 s at the block, admin-settable up to 7 days) withdrawERC20 (307-315), withdrawERC1155 (323-332) and the revoke functions. At the block the wallet is not paused, the owner's pause call succeeds, and a withdrawal before it reverts NotPaused. ETH leaves only through a batch; the wallet holds none.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 26 addresses running this proxy code; this is the family's richest by stablecoin holdings.
- Ruled out: a lost signed shortcut (PQ-19): the owner calling execute directly reverts, and the direct owner calls cover a pause and token withdrawals, not batches or a new owner, so the act lost is not open by a direct call.
- Ruled out: funds-locked: the USDC it holds leaves by pause and withdrawERC20 after the timelock, with no signature; it holds no ETH.
- Ruled out: an ERC-1271 route for a migrated owner: the override always does ECDSA (line 449).
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset owner: owner() returns a non-zero address and initialize reverts as already initialized.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
- 2026-12-11: corrected: impact was funds-locked, now liveness; rating stays INFORMATIONAL (migration notice: breaks only if the owner migrates). Decided at step 1, the impact: an owner with real code can still pause, then withdraw ERC20 and ERC1155 tokens directly after the factory's one-hour timelock.
