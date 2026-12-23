---
id: tiktokownerregistry-80f7c2c8-fixed-signer
format: 2
title: New TikTok owner bindings stop if the fixed verifier's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Bindings fail once the fixed verifier's account has real code; submitters cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  name: TikTokOwnerRegistry
  code: verified
  code_url: https://etherscan.io/address/0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the verifier's account free of real code, or deploy a registry with a new verifier before it migrates.
evidence_level: source
checks:
- id: purpose
  source: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  file: contracts/src/TikTokOwnerRegistry.sol
  line: 7
  has: Binds a stable TikTok identity to a payout wallet after off-chain verification.
  says: the contract binds a TikTok identity to a payout wallet
  for:
  - what
- id: bind-sig
  source: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  file: contracts/src/TikTokOwnerRegistry.sol
  lines:
  - 29
  - 31
  has: function bindOwner(bytes32 accountKey, address wallet, uint256 nonce, uint256 deadline, bytes calldata signature)
  says: 'bindOwner is external and has no caller check: anyone submits the signature'
  for:
  - what
- id: recover
  source: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  file: contracts/src/TikTokOwnerRegistry.sol
  line: 37
  has: if (ECDSA.recover(digest, signature) != verifier) revert InvalidBinding();
  says: a binding passes only when the recovered address equals verifier
  for:
  - evidence-1
  - justification
  - what
- id: bind-store
  source: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  file: contracts/src/TikTokOwnerRegistry.sol
  lines:
  - 38
  - 39
  has: ownerWallet[accountKey] = wallet;
  says: a passing binding stores the wallet for the account key
  for:
  - evidence-1
- id: immutable
  source: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  file: contracts/src/TikTokOwnerRegistry.sol
  line: 13
  has: address public immutable verifier;
  says: the verifier is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  file: contracts/src/TikTokOwnerRegistry.sol
  lines:
  - 24
  - 27
  has: verifier = verifier_;
  says: the verifier is set once, in the constructor
  for:
  - action
  - justification
  - what
- id: only-fns
  source: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  file: contracts/src/TikTokOwnerRegistry.sol
  lines:
  - 43
  - 58
  has: function acceptWallet(bytes32 accountKey) external {
  says: 'after bindOwner the contract has only proposeWallet and acceptWallet: no setter for the verifier'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  file: contracts/src/TikTokOwnerRegistry.sol
  lines:
  - 43
  - 53
  has: if (ownerWallet[accountKey] != msg.sender) revert NotAccountOwner();
  says: a bound wallet hands its binding on by direct calls, without the verifier
  for:
  - what
- id: verifier
  call: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  fn: verifier()(address)
  is: '0xaa56add868063bc2ea32d53113fcc981a951243b'
  says: the fixed verifier at the block
  for:
  - evidence-2
- id: code-has-verifier
  bytecode: '0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f'
  has: aa56add868063bc2ea32d53113fcc981a951243b
  says: the verifier address is embedded in the runtime code
  for:
  - evidence-2
- id: verifier-code
  code: '0xaa56add868063bc2ea32d53113fcc981a951243b'
  is: empty
  says: the verifier has no code at the block, so it signs today
  for:
  - evidence-2
- id: verifier-nonce
  nonce: '0xaa56add868063bc2ea32d53113fcc981a951243b'
  is: 0
  says: the verifier has never sent a transaction; it signs off chain and is presumed live
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80f7c2c8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TikTokOwnerRegistry bindOwner, callable by anyone, binds only when the recovered address equals the
    immutable verifier; nothing replaces it; bound wallets rotate without it. PQ-17 INFORMATIONAL liveness notice,
    unfixed third-party per the 2026-12-19 ruling. Candidate on its open questions (use, key holder). Refuter agreed;
    no corrections.'
- who: "reader-195"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: immutable verifier set in the constructor, ECDSA-only bindOwner open to anyone, direct-call rotation, no setter."
  claims: "ca0a498dcb9f9e4dc452fd9bd5785c5eee6183297141101ed40f5f67451c235b"
related: []
---

## What happens

This registry binds a TikTok account key to a payout wallet when anyone submits a binding signed by one verifier key fixed at deployment. If that key's account takes real code, new bindings fail and submitters cannot make it vouch; bound wallets still rotate by direct call.

## Evidence

- [bindOwner](https://etherscan.io/address/0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f#code) binds a wallet only when the recovered address equals the immutable verifier.
- [The contract](https://etherscan.io/address/0x80f7c2c8b1c9e241e20ad26d09b79d9e896acc6f#code) has no function to replace the verifier, whose account has no code at the block.

## Reviewer notes

### Mechanism

bindOwner(accountKey, wallet, nonce, deadline, signature) (lines 29-41) requires a nonzero key and wallet, an unexpired deadline, the account's current nonce and no wallet bound yet, builds an EIP-712 digest of those fields, and reverts unless ECDSA.recover(digest, signature) equals verifier (line 37). On a match it raises the nonce and stores the wallet. verifier is immutable (line 13), set once in the constructor (lines 24-27); its value 0xaa56...243b is embedded in the runtime code. Anyone can call bindOwner: there is no caller check. The only other functions are proposeWallet and acceptWallet (lines 43-57), by which a bound wallet hands its binding to another wallet by direct calls, without a signature. No owner, no setter and no proxy exist, so nothing replaces the verifier. At the block the verifier has no code and nonce 0 (it signs off chain); the registry holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: bindOwner only compares ECDSA.recover with verifier (line 37).
- Ruled out: a way to replace the verifier: the contract has no setter, owner or upgrade path (lines 10-58); the tool found no proxy and no owner().
- Ruled out: a key already unusable: the verifier is not zero and has no code at the block.
- Ruled out: a signature re-checked after another party acted on it (a rated issue): the binding is checked in the same call that uses it, so this is the fixed-key notice, with unfixed third-party per the owner's rulings on service-signed attestations that users submit.
- Ruled out: anything failing with nobody migrating: ECDSA.recover forwards all gas to the precompile (no fixed gas amount).
- Ruled out: funds at stake: the registry holds no ETH and no priced tokens, and has no payable or transfer code; what is lost is the ability to register new bindings.

### Questions

- Whether the registry is in use: only its OwnerBound and WalletRotated logs show bindings or recent calls; they were not read.
- Who holds the verifier key and which team runs the registry: the source names the EIP-712 domain TokmintOwnerRegistry, but no check ties it to a team.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
