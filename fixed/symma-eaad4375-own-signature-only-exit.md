---
id: symma-eaad4375-own-signature-only-exit
format: 2
title: Symma holders' ETH withdrawals need their own signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code first; it can still transfer its balance to
  a key that signs.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  name: Symma
  code: verified
  code_url: https://etherscan.io/address/0xeaad4375703479fb97e1202a1e28ae1058050669#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
value:
  usd: 722
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to withdraw, or transfer their balance to an address that still signs, before their accounts
  take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  file: Symma.sol
  line: 263
  has: return (ecrecover(_hash, _v, _r, _s) == _address);
  says: the signature counts only if ecrecover returns the holder's address
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-sig
  source: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  file: Symma.sol
  lines:
  - 156
  - 171
  has: require(verifyAssignature(_address, _hash, _v, _r, _s), "Invalid signature");
  says: withdraw, called by an operator, requires the holder's signature, debits the holder and sends it the ETH
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  file: Symma.sol
  lines:
  - 198
  - 204
  has: symmaToken[msg.sender] = symmaToken[msg.sender].sub(ethValue);
  says: transfer moves the caller's own balance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-operator
  source: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  file: Symma.sol
  line: 86
  has: management.getGenealogy(msg.sender, address(this)) == 2
  says: operator functions ask the management contract who is an operator
  for:
  - evidence-2
  - what
- id: mgmt-slot
  storage: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  slot: 0
  is: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  says: the management address is 0xaf3b...7a87
  for:
  - evidence-2
  - what
- id: owner-slot
  storage: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  slot: 1
  is: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  says: the owner is the same account
  for:
  - admin
  - evidence-2
  - what
- id: mgmt-empty
  code: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  is: empty
  says: the management account has no code
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  is: 41
  says: the owner account has sent transactions
  for:
  - admin
  - what
- id: dormant
  call: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  fn: getPermission(address)(uint256)
  args:
  - '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  from: '0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87'
  reverts: true
  says: a function that asks the management contract reverts today
  for:
  - what
- id: change-mgmt
  source: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  file: Symma.sol
  lines:
  - 331
  - 332
  has: function changeManagement(address _address) public onlyOwner returns(bool success){
  says: the owner can point the contract at a new management contract
  for:
  - admin
  - evidence-2
  - what
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeaad4375703479fb97e1202a1e28ae1058050669'
  is: '400000000000000000'
  says: the contract holds 0.4 ETH
  for:
  - notes
- id: donation
  call: '0xeaad4375703479fb97e1202a1e28ae1058050669'
  fn: donation()(uint256)
  is: '400000000000000000'
  says: 0.4 ETH is recorded as donations
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eaad4375, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to the root issue own-signature-only-exit (PQ-16): Symma (verified) pays a holder''s balance
    out in ETH with withdraw, an operator function that requires verifyAssignature to recover the holder itself
    (lines 156-176, 261-264); no ERC-1271 path. The author filed it as a signed shortcut (PQ-19) beside transfer,
    and the refuter agreed; the reader moved it, because transfer only moves the token balance and does not pay
    ETH, so no direct call does the same act (''Choosing between patterns'', rule 3: the user named in the call,
    releasing its own funds, is PQ-16). A holder that takes real code first can still transfer its balance to a
    key that signs, so nothing is locked: INFORMATIONAL, impact liveness. Dormant: its management account has no
    code, which the live owner can replace.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs ecrecover == holder (Symma.sol:159,263); transfer (198-209) moves balance unsigned; management EOA has no code (dormant), live owner can changeManagement (331)"
  claims: "9df66303ff819f9621b5c4c0616921f2da281b2e5a45e289053b1526494a614c"
related: []
---

## What happens

An operator pays a holder's balance out in ETH with withdraw, only on the holder's own ECDSA signature. A holder whose account takes real code can no longer withdraw, but can transfer its balance to a key that still signs. It is dormant: its management account has no code; the owner can replace it.

## Evidence

- [withdraw](https://etherscan.io/address/0xeaad4375703479fb97e1202a1e28ae1058050669#code) requires the holder's ECDSA signature; transfer moves the caller's balance with none.
- The [management account](https://etherscan.io/address/0xaf3b01c073ae0e3cbc40d8f984b067deb0047a87) that operator checks call has no code; it is also the owner, which can replace it.

## Reviewer notes

### Mechanism

withdraw (Symma.sol, lines 156-176) is onlyOperator and requires verifyAssignature(_address, _hash, v, r, s), which (lines 261-264) compares ecrecover's result with the holder's address _address; it then debits the holder's balance and sends the ETH with transfer. Under EIP-8151 a holder whose account has real code recovers nothing, so withdraw for that holder reverts; an EIP-7702 delegation still recovers. transfer (lines 198-209) moves the caller's own balance with no signature, so such a holder can move its balance to an address that still signs, and an operator can move it with transferFromOperator (lines 178-195). onlyOperator (line 86) asks the management contract (slot 0); at block 26,438,999 slot 0 holds 0xaf3b01c0...7a87, an account with no code (nonce 41), so every operator, director and permitted function reverts today (getPermission from that account reverts with no data). The owner (slot 1, the same account) can point management at a new contract with changeManagement (lines 331-334) and restart the operator functions. The contract holds 0.4 ETH, all of it recorded as donations (donation() = 0.4 ETH); no function pays donations out except through a holder's withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: verifyAssignature (lines 261-264) compares ecrecover alone.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover call, and the scan found no constant gas for it.
- Ruled out: a signature another party relies on later: the operator checks it in the same withdraw call that uses it.
- Ruled out: a path closed for good: management is an account with no code today, but the owner account is live (nonce 41) and changeManagement can install a working management contract.
- Ruled out: own signature as the only way out: transfer moves a holder's balance with no signature, and operators can move it with transferFromOperator.
- Ruled out: other addresses running this code: the dossier lists no copies or dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
