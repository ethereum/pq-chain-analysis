---
id: signederc20charge-98f1ef52-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code can no longer sign charges here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the executor sends and its side is paid, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  name: SignedERC20Charge
  code: verified
  code_url: https://etherscan.io/address/0x98f1ef5233023b69c390776c1268f1f66b7912e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e954cb1baa6a4ebf22b6257a19a70461e388713'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users their accounts cannot sign charges once they take real code, or deploy a version that asks them
  through ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  file: contracts/SignedERC20Charge.sol
  lines:
  - 223
  - 225
  has: if (recovered != req.owner) revert InvalidSignature();
  says: the signature is recovered with ECDSA and must recover to the user charged
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
- id: gate
  source: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  file: contracts/SignedERC20Charge.sol
  line: 194
  has: if (msg.sender != executor) revert NotExecutor();
  says: only the stored executor can send a charge
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  file: contracts/SignedERC20Charge.sol
  line: 234
  has: IERC20(req.token).safeTransferFrom(req.owner, finalRecipient, req.amount);
  says: a charge pulls the tokens from the user's own wallet to the recipient; the contract keeps none
  for:
  - justification
  - what
  - whose
- id: usdt
  call: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  fn: allowedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is allowlisted for charges at the block
  for:
  - what
- id: executor
  call: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  fn: executor()(address)
  is: '0x1e954cb1baa6a4ebf22b6257a19a70461e388713'
  says: the executor that sends charges
  for:
  - evidence-2
- id: owner
  call: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  fn: owner()(address)
  is: '0x1e954cb1baa6a4ebf22b6257a19a70461e388713'
  says: the owner is the same address as the executor
  for:
  - evidence-2
- id: exec-eoa
  code: '0x1e954cb1baa6a4ebf22b6257a19a70461e388713'
  is: empty
  says: the owner and executor account has no code
  for:
  - evidence-2
- id: setexec
  source: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  file: contracts/SignedERC20Charge.sol
  lines:
  - 132
  - 137
  has: function setExecutor(address newExecutor) external onlyOwner {
  says: the owner can replace the executor
  for:
  - notes
- id: no1271
  bytecode: '0x98f1ef5233023b69c390776c1268f1f66b7912e5'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector, so it never asks a signer's code
  for:
  - action
  - evidence-1
- id: "pays"
  source: "0x98f1ef5233023b69c390776c1268f1f66b7912e5"
  file: "contracts/SignedERC20Charge.sol"
  line: 234
  has: "IERC20(req.token).safeTransferFrom(req.owner, finalRecipient, req.amount);"
  says: "the charge is paid to the recipient, or to the treasury when none is named"
  for:
  - what
  - justification
- id: "treasury"
  call: "0x98f1ef5233023b69c390776c1268f1f66b7912e5"
  fn: "treasury()(address)"
  is: "0x3ed317d946d94adbd41cff989a4331924ae4ed5b"
  says: "the treasury is set at the block"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-98f1ef52, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SignedERC20Charge (verified, not a proxy): executeFixed is sent only by the stored executor (also
    the owner, no code) and pulls an allowlisted stablecoin from a user only when the EIP-712 charge recovers to
    that user with ECDSA; nonce and deadline are checked, no ERC-1271 path. PQ-21, INFORMATIONAL, impact liveness,
    whose users. Kept as not covered, with unfixed: no-vouch under the lead''s ruling of 2026-12-21 (#4194, details
    on #209): only the executor sends the checking call (check gate), so the user''s wallet code cannot run first.
    Corrections by the reader: the author left unfixed out and the refuter agreed (the executor could batch a vouch);
    I applied the ruling, rewrote What happens to name the sender, dropped the unbacked direct-call sentence, and
    added whose users (check transfer).'
- who: "reader-185"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: executeFixed reverts unless the caller is the stored executor (line 194), recovers the EIP-712 charge with ECDSA and requires the user charged (line 225), and pulls the tokens from the user's own wallet; the executor is also the owner, an account with no code, and the code holds no ERC-1271 selector. Only the executor sends, so the user's wallet code never runs first, and unfixed: no-vouch holds (the lead's ruling of 2026-12-21 on #4194)."
  claims: "d0a05b6550c64cfc0d78d4e08398040601c4b75da0f7b1d19585dbcdce7296b6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the executor sends the call and its side is paid, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The executor sends the call and its side is paid, so by the sender ruling it can call the user's wallet first: covered."
  claims: "25871c202da4da57b39e0eb18b85e0f4ce74772c3bbb290b763544fce22705f5"
related: []
---

## What happens

The backend charges a user in an allowed stablecoin (USDT at the block) when the user signs the charge with ECDSA. The executor's side is paid the charge, so it loses if the signature fails and can call the user's wallet first, which vouches.

## Evidence

- [executeFixed](https://etherscan.io/address/0x98f1ef5233023b69c390776c1268f1f66b7912e5#code) recovers the signer with ECDSA and requires it to be the user charged; it has no ERC-1271 path.
- Only the [executor](https://etherscan.io/address/0x1e954cb1baa6a4ebf22b6257a19a70461e388713) sends a charge; it is also the owner, an account with no code.

## Reviewer notes

### Mechanism

executeFixed (lines 189-244) is the only function that moves tokens. It reverts unless the caller is the stored executor (line 194) and the token is allowlisted (line 201), checks the user's nonce and deadline, builds the EIP-712 digest of the charge and recovers it with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 148). The recovered address must equal req.owner, the user charged (line 225); the contract then pulls req.amount of the token from that user to the signed recipient or the treasury with safeTransferFrom (line 234). Under EIP-8151 the recovery returns nothing once the user's account has real code, so the charge reverts; an EIP-7702 delegation still recovers. The user's only direct function is invalidateNonces, which places no charge. Nothing is held in escrow: tokens stay in the user's wallet until a charge pulls them. At block 26,438,999 the owner and the executor are the same address, an account with no code, and USDT is allowlisted. The executor sends the call and its side is paid, so it loses by a failure and can call the user's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: executeFixed has none, and the runtime code does not hold the ERC-1271 selector 0x1626ba7e.
- Ruled out: a direct call that places the same charge: executeFixed is gated to the executor (line 194), and the user's only own function, invalidateNonces, moves no tokens. Paying the payee by a plain token transfer happens outside this contract and records no charge here.
- Ruled out: a rated finding: nothing breaks with nobody migrating; the recovery takes all forwarded gas (no fixed gas amount), and no signature is checked again after another party acted on it (the charge is checked in the call that uses it).
- Ruled out: dormancy: the executor is set and USDT is allowlisted at the block, so the path is open; activity was not measured (no charge in blocks 26,437,000 to 26,438,999).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
