---
id: atomicmevexecutor-c9fa8a71-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code can no longer register a delegation here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves its account to real code before registering; an EIP-7702 delegation
  keeps working.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  name: AtomicMEVExecutor
  code: verified
  code_url: https://etherscan.io/address/0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73b3b1de0f489c5279e555121d2b84b0d3c9d801'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register with authorizeDelegation, or set a P-256 key with enableP256, before moving the account to real
  code.
evidence_level: source
checks:
- id: reg-cmp
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  lines:
  - 391
  - 392
  has: if (signer != msg.sender) revert InvalidSignature();
  says: authorizeDelegation recovers the signature with ECDSA and requires it to recover to the caller
  for:
  - evidence-1
  - justification
  - what
- id: reg-store
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  line: 395
  has: 'delegations[msg.sender] = DelegationInfo({ expiry: expiry, authorized: true });'
  says: on a valid signature the caller's delegation is stored with its expiry
  for:
  - action
  - evidence-1
  - what
- id: gate
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  lines:
  - 196
  - 198
  has: if (!isDelegationValid(sender)) revert Unauthorized();
  says: executeDelegated's modifier admits only a caller with a valid delegation
  for:
  - what
- id: deleg-7702
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  line: 408
  has: if (LibEIP7702.delegationOf(user) == address(this)) {
  says: an EIP-7702 delegation to this contract counts as a valid delegation
  for:
  - evidence-2
  - justification
  - what
- id: deleg-stored
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  line: 414
  has: return info.authorized && block.timestamp <= info.expiry;
  says: otherwise only a stored delegation that has not expired counts
  for:
  - evidence-2
  - justification
- id: profit-user
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  lines:
  - 488
  - 489
  has: SafeTransferLib.safeTransferETH(delegator, profit);
  says: executeDelegated pays all profit to the delegating user
  for:
  - notes
- id: p256-set
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  line: 637
  has: p256Config[msg.sender] = P256Config(x, y, true);
  says: enableP256 sets a P-256 key for the caller by a direct call, with no signature
  for:
  - action
  - what
- id: p256-branch
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  line: 336
  has: if (config.enabled && signature.length != 65) {
  says: relayed requests of a user with a P-256 key are checked by the P-256 branch instead of ECDSA
  for:
  - action
  - what
- id: meta-cmp
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  lines:
  - 368
  - 369
  has: if (signer != params.user) revert InvalidSignature();
  says: the relayed path compares the recovered address with the user named in the request
  for:
  - notes
- id: relayers
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  lines:
  - 435
  - 443
  has: authorizedRelayers[relayer] = false;
  says: the relayer list is only written by the owner's setters
  for:
  - notes
- id: forwarder
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  line: 262
  has: require(isTrustedForwarder(msg.sender), "Not trusted forwarder");
  says: relayed requests come only through the trusted forwarder
  for:
  - notes
- id: gasall
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/solady/utils/ECDSA.sol
  line: 76
  has: staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20)
  says: the recovery gives the precompile all remaining gas
  for:
  - notes
- id: owner
  call: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  fn: owner()(address)
  is: '0x73b3b1de0f489c5279e555121d2b84b0d3c9d801'
  says: the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0x73b3b1de0f489c5279e555121d2b84b0d3c9d801'
  is: 53
  says: the owner account has sent 53 transactions
  for:
  - notes
- id: owner-eoa
  code: '0x73b3b1de0f489c5279e555121d2b84b0d3c9d801'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: sweep
  source: '0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f'
  file: contracts/AtomicMEVExecutor.sol
  lines:
  - 453
  - 458
  has: token.safeTransfer(owner(), balance);
  says: what the contract holds can leave only to the owner, through emergencyWithdraw
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c9fa8a71, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds nothing for users; what it holds (the relayer''s 30% share, any ETH
    or tokens at rest) leaves only by the owner''s emergencyWithdraw to owner(), so value.whose should be operator,
    not users (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-21: no stored signer is checked, and a user can register a delegation only by its own
    signature. The refuter''s objection is fixed: what the contract holds is the operator''s'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registering a delegation needs the caller's own ECDSA signature; a stored delegation or a P-256 key set before keeps working: PQ-21, INFORMATIONAL."
  claims: "099ad288592d641a8e25a6446ff99a6c40699291dc3814b56add9f85d4b06724"
related: []
---

## What happens

Users let this arbitrage executor act for them by registering a delegation signed with their own ECDSA key. An account that takes real code can no longer register; an EIP-7702 delegation keeps working, and relayed requests also take a P-256 key the user sets by a direct call.

## Evidence

- [authorizeDelegation](https://etherscan.io/address/0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f#code) recovers the signature with ECDSA and stores the delegation only when it recovers to the caller.
- [isDelegationValid](https://etherscan.io/address/0xc9fa8a713fea38638ed53b493f34ffdc4b059c8f#code) accepts an EIP-7702 delegation to this contract, or a stored delegation that has not expired.

## Reviewer notes

### Mechanism

authorizeDelegation (lines 379-401) hashes a Delegation struct for msg.sender, recovers the signature with Solady ECDSA (staticcall to the precompile with all gas) and reverts unless the recovered address equals msg.sender (line 392); it then stores delegations[msg.sender] with the chosen expiry (line 395). executeDelegated (lines 465-492) is gated by onlyAtomicDelegate, which calls isDelegationValid: true when the caller holds an EIP-7702 delegation to this contract (line 408) or a stored, unexpired delegation (lines 413-414); all profit goes to the caller (line 489). No function registers the caller without a signature. The relayed path executeMetaTransaction (only from the trusted forwarder, line 262) recovers the user's ECDSA signature against params.user (lines 368-369), but a user who set a P-256 key with enableP256 (line 637, a direct call) is checked by the P-256 branch instead (line 336). A user whose account takes real code therefore loses ECDSA registration and ECDSA relayed requests, keeps a stored delegation until it expires, and can still use a P-256 key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's claim that relayers are trusted signer keys: authorizedRelayers is only written by addRelayer and removeRelayer (lines 435-443) and is read by no check; no recovered address is compared with a stored or fixed key.
- Ruled out: a fixed gas amount: Solady's recover calls the precompile with all remaining gas (ECDSA.sol line 76).
- Ruled out: an ERC-1271 path for signers with code: neither authorizeDelegation nor _verifyMetaTxSignature asks the account (lines 323-401).
- Ruled out: a signature another party holds and acts on later: every signature is checked in the same call that uses it.
- Ruled out: the owner is a live externally owned account (owner() and its nonce of 53 at the block); it can add flash-loan providers. Which providers are set cannot be listed (addProvider emits no event), and the dossier shows no call to this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
