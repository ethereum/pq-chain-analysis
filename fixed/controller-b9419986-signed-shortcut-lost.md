---
id: controller-b9419986-signed-shortcut-lost
format: 2
title: Vault holders whose accounts take real code lose the signed delegate shortcut
status: confirmed
severity: INFORMATIONAL
justification: The signed way to add a delegate stops for a holder whose account takes real code; the direct call
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb94199866fe06b535d019c11247d3f921460b91a'
  name: Controller
  code: verified
  code_url: https://etherscan.io/address/0xb94199866fe06b535d019c11247d3f921460b91a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell vault holders that addDelegateBySignature stops once their account takes real code, and that a direct
  addDelegate call still works.
evidence_level: source
checks:
- id: sig-fn
  selector: '0xb94199866fe06b535d019c11247d3f921460b91a'
  fn: addDelegateBySignature(address,address,uint256,uint8,bytes32,bytes32)
  says: the runtime code has addDelegateBySignature
  for:
  - what
- id: direct-fn
  selector: '0xb94199866fe06b535d019c11247d3f921460b91a'
  fn: addDelegate(address)
  says: the runtime code has the direct addDelegate
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xb94199866fe06b535d019c11247d3f921460b91a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no final ERC-1271 selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  selector: '0xb94199866fe06b535d019c11247d3f921460b91a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-2
  - what
- id: sig-decl
  source: '0xb94199866fe06b535d019c11247d3f921460b91a'
  file: Controller.sol
  line: 574
  has: function addDelegateBySignature(address user, address delegate, uint deadline, uint8 v, bytes32 r, bytes32
    s) public override {
  says: the signed function is declared with no modifier and no gate
  for:
  - notes
- id: recover
  source: '0xb94199866fe06b535d019c11247d3f921460b91a'
  file: Controller.sol
  line: 594
  has: address signer = ecrecover(digest, v, r, s);
  says: addDelegateBySignature recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb94199866fe06b535d019c11247d3f921460b91a'
  file: Controller.sol
  line: 596
  has: signer != address(0) && signer == user,
  says: the recovered address must be the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: direct-body
  source: '0xb94199866fe06b535d019c11247d3f921460b91a'
  file: Controller.sol
  line: 565
  has: _addDelegate(msg.sender, delegate);
  says: addDelegate adds the delegate for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-body
  source: '0xb94199866fe06b535d019c11247d3f921460b91a'
  file: Controller.sol
  line: 606
  has: delegated[user][delegate] = true;
  says: the same delegate mapping is written by both paths
  for:
  - evidence-2
- id: delegate-rights
  source: '0xb94199866fe06b535d019c11247d3f921460b91a'
  file: Controller.sol
  lines:
  - 555
  - 558
  has: msg.sender == holder || delegated[holder][msg.sender]
  says: a delegate may act for the holder
  for:
  - evidence-3
  - what
- id: withdraw-rule
  source: '0xb94199866fe06b535d019c11247d3f921460b91a'
  file: Controller.sol
  lines:
  - 1092
  - 1096
  has: onlyHolderOrDelegate(from,
  says: withdraw lets a delegate of the vault owner take the collateral out
  for:
  - evidence-3
  - what
- id: withdraw-pay
  source: '0xb94199866fe06b535d019c11247d3f921460b91a'
  file: Controller.sol
  lines:
  - 1105
  - 1113
  has: treasury.pullWeth(to, amount);
  says: withdraw pays the collateral out to the address the caller names
  for:
  - evidence-3
  - what
- id: live
  call: '0xb94199866fe06b535d019c11247d3f921460b91a'
  fn: live()(bool)
  is: true
  says: the Controller is live at the block, so the delegate's powers are in force
  for:
  - notes
- id: series
  call: '0xb94199866fe06b535d019c11247d3f921460b91a'
  fn: totalSeries()(uint256)
  is: 6
  says: 'six fyDai series are registered: the contract is set up and in use'
  for:
  - notes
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
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is a Yield controller whose addDelegateBySignature recovers the signer with ecrecover
    and requires it to equal the user named in the call, with neither ERC-1271 selector in the code, while addDelegate
    grants the same delegate for the caller. A delegate passes the holder-or-delegate check and can name the address
    withdraw pays, so the lost path matters, but a holder whose account takes real code loses only the signed way
    and an EIP-7702 delegation keeps it: a migration notice, INFORMATIONAL under PQ-19. The contract is live at
    the block (six series, not shut down) and holds nothing; project stays empty because the source names no team.
    The refuter agreed on every part, including a simulated delegate withdrawal, and the filing check accepted the
    card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Controller.sol 564-606, 555-1113: addDelegateBySignature requires signer == user, addDelegate writes the same delegated entry, withdraw pays a caller-chosen `to`, and live() is true with six series."
  claims: "c336f27d47743fd38a53d4ada62f585eaea8ab18ba4db49000748f560d200a6e"
related: []
---

## What happens

The Controller lets a vault holder name a delegate by ECDSA signature or by a direct call; the delegate may then act on the holder's vault, even withdraw its collateral. A holder whose account takes real code can no longer use the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [addDelegateBySignature](https://etherscan.io/address/0xb94199866fe06b535d019c11247d3f921460b91a#code) recovers the signer with ECDSA and requires it to equal the user named in the call.
- [addDelegate](https://etherscan.io/address/0xb94199866fe06b535d019c11247d3f921460b91a#code) adds a delegate for the caller with no signature, and the code has no ERC-1271 check.
- The [delegate](https://etherscan.io/address/0xb94199866fe06b535d019c11247d3f921460b91a#code) then passes the vault's holder-or-delegate check, and withdraw pays the collateral out to an address it names.

## Reviewer notes

### Mechanism

addDelegateBySignature (Controller.sol, lines 574-601) hashes SIGNATURE_TYPEHASH, the user, the delegate, signatureCount[user]++ and the deadline, recovers the signer with ecrecover (line 594) and requires signer != address(0) && signer == user (line 596); on success _addDelegate sets delegated[user][delegate] = true (line 606). addDelegate (lines 564-566) calls the same _addDelegate with msg.sender as the user, so the caller grants itself the same right without a signature. onlyHolderOrDelegate (lines 555-558) then lets that delegate post, withdraw, borrow and repay for the holder (used at lines 1067, 1095, 1135, 1170 and 1201); withdraw pays the vault's collateral out to the caller's `to` (line 1110 for WETH, line 1112 for CHAI). Neither isValidSignature selector is in the runtime code, so nothing asks a holder's account. Under EIP-8151 ecrecover returns no address for an account with real code, so addDelegateBySignature reverts with 'Delegable: Invalid signature' for that holder, while a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a holder with real code: neither isValidSignature selector is in the runtime code (both selector checks are absent), and addDelegateBySignature asks no account.
- Ruled out: another signed function left out of this card: the verified source has one ecrecover, in addDelegateBySignature (line 594); no other function recovers a signature.
- Ruled out: a dormant or closed path: live() is true at the block, and the declaration of addDelegateBySignature (line 574) carries no live or pause modifier, so the shortcut works now.
- Ruled out: an implementation-only or unused address: the tool reads no proxy for this address, and the Controller is in use here - live() is true and six fyDai series are registered (totalSeries).
- Ruled out: a fixed gas amount for the recovery: the source passes no gas to ecrecover and the study's scan found no constant (scan.codes.ec_gas_const is null), so this is not a fixed-gas finding.
- Ruled out: another copy of this code: the dossier's scan lists one address for this code, so no other copy's state is in play.
- Ruled out: a replay: the dossier holds no replay of this address's transactions (scan.families.*.replays is empty), so no real transaction of this contract is cited and the finding rests on source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
