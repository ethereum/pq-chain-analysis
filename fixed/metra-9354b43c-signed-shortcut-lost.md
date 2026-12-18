---
id: metra-9354b43c-signed-shortcut-lost
format: 2
title: 'Dormant Metra token: holders whose accounts take real code would lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  name: Metra
  code: verified
  code_url: https://etherscan.io/address/0x9354b43cd276c78aae3237f24797a889f0c19b84#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-body
  source: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  file: draft-ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 66
  has: function permit(
  says: permit builds the EIP-712 digest, recovers the signer with ECDSA and sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  file: draft-ERC20PermitUpgradeable.sol
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  file: draft-ERC20PermitUpgradeable.sol
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-permit
  source: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  file: draft-ERC20PermitUpgradeable.sol
  line: 65
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - notes
- id: ecrecover
  source: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  file: ECDSAUpgradeable.sol
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-fn
  selector: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  file: ERC20Upgradeable.sol
  lines:
  - 136
  - 139
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply is zero
  for:
  - evidence-3
  - what
- id: name
  call: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: name()(string)
  is: ''
  says: the token name is empty
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: symbol()(string)
  is: ''
  says: the token symbol is empty
  for:
  - evidence-3
  - what
- id: owner
  call: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address
  for:
  - evidence-3
  - what
- id: init-slot
  storage: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  slot: 0
  is: 0
  says: 'storage slot 0, the Initializable flags, is zero: the initializer has not run'
  for:
  - evidence-3
  - what
- id: init-decl
  source: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  file: Initializable.sol
  line: 21
  has: bool private _initialized;
  says: Initializable declares the initialized flag first, in storage slot 0
  for:
  - what
- id: init-open
  source: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  file: Metra.sol
  lines:
  - 21
  - 28
  has: public virtual override initializer {
  says: initialize is public and only guarded by the initializer modifier
  for:
  - evidence-3
  - what
- id: init-call
  call: '0x9354b43cd276c78aae3237f24797a889f0c19b84'
  fn: initialize(uint256,uint256,address,string,string,uint256)()
  args:
  - 0
  - 1000000000000000000
  - '0x0000000000000000000000000000000000000000'
  - Test
  - TST
  - 0
  from: '0x000000000000000000000000000000000000dEaD'
  is: []
  says: a call to initialize from an arbitrary address succeeds at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9354b43c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This Metra token is dormant at the block, not closed: it is uninitialized (zero supply, empty
    name and symbol, zero owner), a public initialize succeeds from any caller, and evolve can mint. Its permit
    recovers with ECDSA and requires the holder, with no ERC-1271 path, so a holder whose account takes real code
    loses permit while direct approve acts for msg.sender: migration notice, PQ-19, INFORMATIONAL (the study''s
    LOW is replaced). evolveWithPermit relays a PIKA permit whose recovery runs in PIKA''s contract 0x60F5672A271C7E39E787427A18353ba59A4A3578
    and is not this address''s check. Corrections to the author''s draft: none; the refuter agreed without objection.
    Ruled out: no proxy, clone or 7702 runner and no other deployment runs this code, the contract holds nothing.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder with no ERC-1271 path, approve acts for msg.sender, and the uninitialized token is dormant (public initialize succeeds, evolve can mint) rather than closed."
  claims: "80b25f294b2a0bc72d4205585ea797d7a9eb9f101360fa01c8640865d8a86fac"
related: []
---

## What happens

Metra is not initialized: supply is zero, name and symbol are empty, and owner is zero. Its permit takes an ECDSA holder signature instead of a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Anyone can call initialize to set it up.

## Evidence

- [permit](https://etherscan.io/address/0x9354b43cd276c78aae3237f24797a889f0c19b84#code) recovers the signer with ECDSA and requires it to equal the holder; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x9354b43cd276c78aae3237f24797a889f0c19b84#code) sets the caller's own allowance directly, with no signature.
- [initialize](https://etherscan.io/address/0x9354b43cd276c78aae3237f24797a889f0c19b84#code) is public and unused; the token has zero supply, an empty name and symbol, and the zero address as owner.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 47-66) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (line 62; ecrecover at ECDSAUpgradeable.sol line 107, which forwards all remaining gas) and requires signer == owner (line 63) before setting the allowance (line 65). There is no ERC-1271 or code-size branch. approve (ERC20Upgradeable.sol, lines 136-139) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. At block 26,438,999 the contract is not initialized: slot 0 flags are zero, totalSupply is 0, name and symbol are empty, owner is zero, and WETH, uniswapPair, beneficiary, staking, liquidity and fee flags are unset. initialize (Metra.sol, lines 21-61) is public and only guarded by the initializer modifier, so anyone can call it, set the token up and mint; the token is dormant, not closed. Metra's evolveWithPermit (Metra.sol, lines 67-85) forwards the caller's signature to PIKA's permit and then calls evolve; that recovery runs in PIKA's contract, not this one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 47-66).
- Ruled out: a fixed gas amount: the ecrecover builtin (ECDSAUpgradeable.sol line 107) forwards all remaining gas; no gas constant is set.
- Ruled out: a signature rechecked later: permit is consumed in the same call (nonce incremented, line 58) and no other function of this contract stores or later checks a signature.
- Ruled out: a direct path: approve exists (ERC20Upgradeable.sol, lines 136-139) and needs no signature.
- Ruled out: an unused implementation behind proxies or clones: no delegatecall and no proxy, clone or delegated account runs this code; it is the only deployment, and its initializer is not locked (slot 0 is 0, initialize succeeds).
- Ruled out: a closed path: initialize is public and unused, and evolve is permissionless and mints Metra to a caller who transfers PIKA (Metra.sol lines 87-108), so the token can still be set up and gain holders; the card states the dormancy.
- Ruled out: another signed path: evolveWithPermit (Metra.sol lines 67-85) forwards the caller's signature to the PIKA token's permit (0x60F5672A271C7E39E787427A18353ba59A4A3578), where the recovery runs; approving PIKA and calling evolve stays open.
- Ruled out: holdings: the tool read 0 ETH and 0 priced tokens; no unpriced-token transfer list was available, so the card claims no holdings.
- Ruled out: copies: the row lists copies 1, this address alone; the scan lists no other address running this code and no proxy pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
