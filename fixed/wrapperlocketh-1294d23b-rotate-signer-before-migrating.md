---
id: wrapperlocketh-1294d23b-rotate-signer-before-migrating
format: 2
title: ETH wrapper's early withdrawals stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; a signer can add a new key, and locks end with time.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  name: WrapperLockEth
  code: verified
  code_url: https://etherscan.io/address/0x1294d23b74c103d0e6d9c8f98abe9383c7900735#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14d06788090769f669427b6aea1c0240d2321f34'
value:
  usd: 22
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner before moving the signer account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  file: WrapperLockEth.sol
  line: 278
  has: return isSigner[ecrecover(
  says: a signature counts only when the ECDSA-recovered address is a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: early
  source: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  file: WrapperLockEth.sol
  line: 231
  has: require(isValidSignature(keccak256(msg.sender, address(this), signatureValidUntilBlock), v, r, s));
  says: a withdrawal before the lock ends needs a signer's signature
  for:
  - evidence-1
  - what
- id: unlocked
  source: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  file: WrapperLockEth.sol
  lines:
  - 226
  - 228
  has: if (now > depositLock[msg.sender]) {
  says: after the lock the depositor withdraws with no signature
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  file: WrapperLockEth.sol
  lines:
  - 209
  - 210
  has: depositLock[msg.sender] = now + _forTime * 1 hours;
  says: deposits are credited to the depositor and locked for the hours the depositor picks
  for:
  - what
  - whose
- id: ownertoken
  source: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  file: WrapperLockEth.sol
  lines:
  - 238
  - 243
  has: ERC20(_token).transfer(msg.sender, ERC20(_token).balanceOf(address(this)));
  says: the owner's rescue moves only ERC-20 tokens, not the deposited ETH
  for:
  - whose
- id: addsigner
  source: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  file: WrapperLockEth.sol
  lines:
  - 286
  - 289
  has: require(isSigner[msg.sender]);
  says: any current signer adds a new signer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  slot: '0x0ed6c0f36cf8880ea707d2bb72d28c146a3ae0c8b6ad7e67d6d9abb8b000d373'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: isSigner[0x14d06788090769f669427b6aea1c0240d2321f34] is true at the block
  for:
  - action
  - evidence-2
- id: owner
  call: '0x1294d23b74c103d0e6d9c8f98abe9383c7900735'
  fn: owner()(address)
  is: '0x14d06788090769f669427b6aea1c0240d2321f34'
  says: the owner is the same account as the stored signer
  for:
  - notes
- id: deleg
  code: '0x14d06788090769f669427b6aea1c0240d2321f34'
  is: delegation
  target: '0x7515a27fcdc852039a1a1d7a512ae2e0e406b698'
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1294d23b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrapperLockEth: withdrawals before a deposit''s lock ends need an ECDSA signature from a stored
    signer, no ERC-1271; after the lock none is needed; a current signer can add a key with addSigner by a direct
    call. LOW to INFORMATIONAL migration notice (PQ-17). Refuter agrees; verify_card accepted. Signers added later
    cannot be listed (addSigner emits no event).'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: early withdraw needs a stored signer recovered by ECDSA, unlocked withdraws need none (ecdsa, early, unlocked); a signer can addSigner (addsigner)"
  claims: "a85e77142a2879c1550d3b7462f79b93faaa1886e562eca944479e1103c3924d"
related: []
---

## What happens

This wrapper holds ETH deposits locked for a time the depositor picks; to withdraw before then, a stored signer must sign, checked with ECDSA. If the signer's account takes real code, early withdrawals stop until a signer adds a new key. Withdrawals after the lock still work.

## Evidence

- [withdraw](https://etherscan.io/address/0x1294d23b74c103d0e6d9c8f98abe9383c7900735#code) needs a signer's signature only while the deposit is locked; isValidSignature recovers it with ECDSA.
- [addSigner](https://etherscan.io/address/0x1294d23b74c103d0e6d9c8f98abe9383c7900735#code) lets a current signer add a key. The signer read at the block has an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

withdraw (lines 214-236): if now > depositLock[msg.sender] the caller withdraws with no signature (line 226-228); otherwise it needs block.number < signatureValidUntilBlock and isValidSignature over keccak256(msg.sender, this, validUntil) (line 231). isValidSignature (lines 269-284) returns isSigner[ecrecover(prefixed hash, v, r, s)]: ECDSA only. isSigner is set for the deployer in the constructor (line 203) and by addSigner (lines 286-289), which any current signer calls directly (a msg.sender check, not a signature), so a signer that has already moved to real code can still add a new key. No function removes a signer. At the block isSigner[owner 0x14d06788…] is 1 (slot 4 mapping) and that account holds an EIP-7702 delegation to 0x7515a27f…, which EIP-8151 still recovers. isSigner[0] is 0, so a failed recovery is refused. Other signers added by addSigner cannot be listed without traces (no event).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature has only ecrecover (lines 278-283).
- Ruled out: a direct path for the signer to release a locked deposit: none; the depositor's own alternative is waiting for the lock to end (line 226).
- Ruled out: a signature another party already acted on (PQ-15): the signature is checked in the same call that pays the depositor, and the deposit stays withdrawable after its lock.
- Ruled out: a fixed gas amount: the scanner found no gas constant for the recovery (ec_gas_const null), and Solidity 0.4.24 forwards the available gas.
- Ruled out: users whose own accounts take real code: withdraw pays with transfer (2,300 gas, line 228); that is a depositor's own concern, not the signer's, and not this card.
- Ruled out: a project slug: the source names Ethfinex only in a 2017 copyright comment (line 180), which does not show who runs this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
