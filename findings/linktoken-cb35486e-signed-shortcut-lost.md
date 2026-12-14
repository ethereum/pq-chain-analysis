---
id: linktoken-cb35486e-signed-shortcut-lost
format: 2
title: LinkToken holders who move to real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  name: LinkToken
  code: verified
  code_url: https://etherscan.io/address/0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5#code
  copies: 5
  family: a92e86584244fa25c52f04f3776f6fc5
  upgradeable: 'no'
  admin: '0x5c08594e0bd0e7bc45aa0547ee5653934f08ff33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly, since permit then stops working
  for them.
evidence_level: source
checks:
- id: code
  code: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  is: contract
  bytes: 9038
  says: the address holds 9,038 bytes of the LinkToken code
  for:
  - notes
- id: contract-src
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: SLINK.sol
  line: 11
  has: contract LinkToken is ERC20, ERC20Burnable, ERC20Capped, ERC20Pausable, ERC20Permit, Ownable
  says: the token is an ERC-20 with the permit extension
  for:
  - what
- id: name
  call: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  fn: name()(string)
  is: $Link$
  says: the token is set up and named
  for:
  - notes
- id: symbol
  call: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  fn: symbol()(string)
  is: $LINK$
  says: the token is set up with its own symbol
  for:
  - notes
- id: supply
  call: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: a supply exists at this address
  for:
  - evidence-3
  - what
- id: owner
  call: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  fn: owner()(address)
  is: '0x5c08594e0bd0e7bc45aa0547ee5653934f08ff33'
  says: the owner that can mint and pause
  for:
  - what
- id: owner-balance
  call: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5c08594e0bd0e7bc45aa0547ee5653934f08ff33'
  is: 1000000000000000000000000000
  says: the owner holds the whole supply
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x5c08594e0bd0e7bc45aa0547ee5653934f08ff33'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the holder's account is an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - what
- id: not-paused
  call: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
- id: permit-src
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer's address with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-owner
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 63
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
- id: permit-approve
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: permit writes the same allowance that approve writes
  for:
  - what
- id: ecrecover-src
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover reaches the ecrecover precompile
  for:
  - evidence-1
  - what
- id: revert-zero
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 145
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that returns no address is an error, so permit reverts for that holder
  for:
  - what
- id: approve-src
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-src
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: contracts/token/ERC20/extensions/ERC20Pausable.sol
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause gates transfers and mints, not approvals
  for:
  - evidence-2
  - what
- id: no-1271-final
  selector: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: impl-slot
  storage: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'no EIP-1967 implementation is set at this address: it is not a proxy'
  for:
  - notes
- id: revert-throw
  source: '0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when the recovery returns no address, so permit fails for a holder with real code
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LinkToken is a verified ERC-20 whose permit recovers the signer with ECDSA and requires it to equal
    the holder, reverting on a zero recovery, with neither ERC-1271 selector in the code, while approve sets the
    caller''s allowance with no signature even while the pause flag is on. A holder whose account takes real code
    loses the signed approval and an EIP-7702 delegation keeps it: a migration notice, INFORMATIONAL under PQ-19.
    The whole supply sits at an owner that is a 7702 delegation, so nothing breaks for the only current holder until
    an account with real code holds tokens. One correction: the Reviewer notes said the other four deployments of
    the code family each have a row, which is not shown, so the sentence now says they are separate accounts with
    their own state; the card was checked again after the correction and the check accepted it.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The corrected card holds at block 26,438,999: LinkToken's permit recovers the signer with ECDSA and requires it to equal the holder, a zero recovery reverts, neither ERC-1271 selector is in the code, and approve sets the caller's allowance with no signature even while the pause flag is on."
  claims: "76e94ff8852cbeee7784abddc6cf3e370c3ff596b3c09a8c32ef2bf4b23be955"
related: []
---

## What happens

LinkToken is a live ERC-20 whose whole supply sits at one EIP-7702 account. A holder approves a spender by an ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; a delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5#code) recovers the signer with ECDSA and requires it to be the holder named in the call.
- [approve](https://etherscan.io/address/0xcb35486e1d52b0bf2a51c16651bcbaf9989ab1a5#code) writes the caller's own allowance with no signature; the pause stops transfers, not approvals.
- The whole supply sits at [the owner](https://etherscan.io/address/0x5c08594e0bd0e7bc45aa0547ee5653934f08ff33), a 23-byte EIP-7702 delegation, which the change still recovers.

## Reviewer notes

### Mechanism

LinkToken is a plain OpenZeppelin 5.0.2 ERC-20 (burnable, capped at 1e28, pausable, Ownable) that adds ERC20Permit. permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest, calls ECDSA.recover(hash, v, r, s) (ERC20Permit.sol line 61) and reverts unless the recovered address is the owner named in the call (lines 62-63), then _approve(owner, spender, value) (line 66). ECDSA.recover reaches the ecrecover precompile (ECDSA.sol line 142) and reverts with ECDSAInvalidSignature when it returns the zero address (lines 143-145, 167). Under EIP-8151 that is what happens once the holder's account has real code, so permit fails for that holder. Nothing asks the account itself: neither ERC-1271 selector is in the code, and no other function in the 23 verified files recovers a signature. approve (ERC20.sol lines 132-136) writes the same allowance from _msgSender() with no signature, and ERC20Pausable gates only _update (line 31), so the direct path works even while the token is paused; it is not paused at the block. State at block 26,438,999: name "$Link$", symbol "$LINK$", 18 decimals, totalSupply 1e27, cap 1e28, owner 0x5c08594e0bd0e7bc45aa0547ee5653934f08ff33, which holds the whole supply and is an EIP-7702 account (23-byte code delegating to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b). An EIP-7702 delegation still recovers under the change, so the only current holder keeps permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the code (checks no-1271-final and no-1271-legacy), and permit calls ECDSA.recover directly.
- Ruled out: a second signed path: the 23 verified files hold recover( only in ERC20Permit.permit and the ECDSA library it calls, so permit is the only signature entry point.
- Ruled out: the pause: ERC20Pausable gates only _update (check pause-src), so approve and permit are not paused; the token is not paused at the block (check not-paused).
- Ruled out: the owner's delegation: 0x5c08594e0bd0e7bc45aa0547ee5653934f08ff33 holds a 23-byte EIP-7702 delegation, not real code, so the change still recovers it and the only current holder is not affected yet.
- Ruled out: a proxy at this address: its own code is the 9,038-byte token code, the EIP-1967 implementation slot is zero, and it is not upgradeable; the card is this address's own.
- Ruled out: the four other direct deployments of this code family (the study's table): each is a separate account with its own state, not this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
