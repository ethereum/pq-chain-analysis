---
id: lextoken-7a86615b-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit by moving its account to real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  name: LexToken
  code: verified
  code_url: https://etherscan.io/address/0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96#code
  copies: 2
  family: 8244f79638db6db9c5a87795fc465b9f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: init-open
  source: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  file: browser/Untitled1.sol
  lines:
  - 92
  - 95
  has: bool _transferable ) external { require(!initialized, "initialized"); manager = _manager;
  says: init is external with no caller check other than initialized, and names the manager
  for:
  - what
- id: permit
  source: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  file: browser/Untitled1.sol
  line: 155
  has: function permit(address owner, address spender, uint256 deadline, uint256 value, uint8 v, bytes32 r, bytes32
    s) external {
  says: permit takes the owner, spender, deadline, value and an ECDSA signature
  for:
  - what
- id: recover
  source: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  file: browser/Untitled1.sol
  line: 168
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  file: browser/Untitled1.sol
  lines:
  - 169
  - 170
  has: require(signer != address(0) && signer == owner, "!signer"); _approve(owner, spender, value);
  says: the recovered address must equal the owner named in the call, and then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  file: browser/Untitled1.sol
  lines:
  - 124
  - 125
  has: function approve(address spender, uint256 value) external returns (bool) { _approve(msg.sender, spender,
    value);
  says: approve sets an allowance for the caller by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  file: browser/Untitled1.sol
  lines:
  - 119
  - 120
  has: function _approve(address owner, address spender, uint256 value) internal { allowances[owner][spender] =
    value;
  says: permit and approve write the same allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-once
  source: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  file: browser/Untitled1.sol
  has: require(!initialized, "initialized");
  says: init refuses to run once initialized is set
  line: 94
  for:
  - what
- id: code
  code: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  is: contract
  says: the address holds the token's full code, not a minimal proxy
  for:
  - notes
- id: no1271
  bytecode: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  has: 2c4d74fc
  absent: true
  says: the code holds no ERC-1271 selector in its shifted compiled form either
  for:
  - evidence-1
  - what
- id: flags
  storage: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000008'
  is: '0x0'
  says: 'slot 8 packs forSale (byte 0), initialized (byte 1) and transferable (byte 2): all zero, init has never
    run here'
  for:
  - what
- id: manager
  call: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  fn: manager()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the manager is unset at the block
  for:
  - what
- id: supply
  call: '0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no token has been minted at this address
  for:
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
- who: r-7a86615b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-137, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): LexToken''s permit checks ECDSA only against
    the named owner; approve does the same directly. Dormant: never set up (no manager, no supply) and it can still
    be set up. The refuter agreed; the card check rejected an unbacked claim that no clone runs this code, which
    was removed from the card, and the second card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Untitled1.sol:155-171) requires ecrecover == owner with no ERC-1271 branch; approve (124-127) sets the same allowance; slot 8, manager() and totalSupply() read zero: dormant, init open"
  claims: "cae5e22ee34a6d173e0bd2c92a45600aebc54b5e3b6ab256dd41fe1c1744db28"
related: []
---

## What happens

Holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code fails the permit check; approve still works, as does permit under an EIP-7702 delegation. At the block nobody has set it up: no manager, no supply, and anyone can still call init.

## Evidence

- [permit](https://etherscan.io/address/0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96#code) requires the address ecrecover returns to equal the owner named in the call and never asks that owner's code.
- [approve](https://etherscan.io/address/0x7a86615be1b2692fd85100ee0c5e99bf49b7aa96#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

permit (lines 155-171) checks the deadline the signer chose, hashes the EIP-712 permit struct with the owner's nonce and the stored domain separator, recovers the signer with ecrecover and requires it to be non-zero and equal to the owner argument, then sets the allowance through _approve. There is no ERC-1271 branch and no flag on permit itself. approve (lines 124-127) sets the same allowance for msg.sender. Spending an allowance by transferFrom (lines 205-210) needs transferable; burnFrom (lines 139-142) does not. At the block init (lines 81-117) has never run: slot 8 (forSale, initialized, transferable) is zero, manager() is the zero address and totalSupply() is 0. init has no caller check, so the token can still be set up; until then the permit path is dormant, with no balances to approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (lines 155-171), and the ERC-1271 selector is absent from the bytecode in both compiled forms.
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly (line 168), which forwards the gas the compiler gives it.
- Ruled out: a stored signer key: the recovered address is compared with the owner named in the call only (line 169).
- Ruled out: a removal as an implementation not in use: this address can still be set up on its own (init is open here), so it is a dormant standalone token; any clone that runs this code is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
