---
id: wrappedvault-e64212e1-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses the permit signature; a direct approve call still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  name: WrappedVault
  code: verified
  code_url: https://etherscan.io/address/0xe64212e1d72fe477487a4fb151de15a173e36ba6#code
  copies: 5
  family: ca0f24af08cd4e0dbf959b583fe0a4b2
  upgradeable: 'no'
  admin: '0x35518d5e1fd8105fc325c5c171c329c3b10b254c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call once your account takes real code; permit signatures stop counting
  then.
evidence_level: source
checks:
- id: permit
  source: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: the share token has an EIP-2612 permit
  for:
  - what
- id: recover
  source: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the owner named in the call, with no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: approve
  source: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the same allowance from the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: burn-src
  source: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  file: src/WrappedVault.sol
  line: 140
  has: _mint(address(0), 10_000);
  says: the constructor mints 10,000 shares to the zero address
  for:
  - what
- id: supply
  call: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  fn: totalSupply()(uint256)
  is: '10004'
  says: the share supply at the block is 10,004
  for:
  - what
- id: burnt
  call: '0xe64212e1d72fe477487a4fb151de15a173e36ba6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '10000'
  says: the zero address holds 10,000 shares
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
- who: r-e64212e1-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrappedVault inherits solmate''s ERC20 and does not override permit or approve. permit (ERC20.sol,
    lines 116-160) builds the EIP-712 Permit digest with the owner''s nonce, calls ecrecover with all remaining
    gas, requires the recovered address to be non-zero and equal to owner (line 154), then sets allowance[owner][spender]
    (line 156). approve (line 68-74) sets allowance[msg.sender][spender] with no signature. Under EIP-8151 ecrecover
    returns nothing for an owner whose account has real code, so permit reverts for that owner, while approve from
    the account itself still works. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solmate permit recovers via ecrecover and requires recovered==owner with no ERC-1271 path, while approve sets the same allowance directly; all checks pass, PQ-19 fits, INFORMATIONAL/liveness is correct, field limits met."
  claims: "61afdfd4e147003da224df92401711b55cf44da0e0738ca8c9217df60f8a6a1a"
related: []
---

## What happens

The vault's share token lets a holder approve a spender by an ECDSA permit or by calling approve itself. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works. Of its 10,004 shares, 10,000 were burnt at creation.

## Evidence

- [permit](https://etherscan.io/address/0xe64212e1d72fe477487a4fb151de15a173e36ba6#code) recovers the owner's signature with ecrecover and sets the allowance; approve sets it from the caller.

## Reviewer notes

### Mechanism

WrappedVault inherits solmate's ERC20 and does not override permit or approve. permit (ERC20.sol, lines 116-160) builds the EIP-712 Permit digest with the owner's nonce, calls ecrecover with all remaining gas, requires the recovered address to be non-zero and equal to owner (line 154), then sets allowance[owner][spender] (line 156). approve (line 68-74) sets allowance[msg.sender][spender] with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner, while approve from the account itself still works. The allowance is what withdraw and redeem spend when a third party acts for the owner (WrappedVault.sol, lines 544 and 562). The constructor mints 10,000 shares to the zero address (line 140); at the block totalSupply is 10,004 and the zero address holds 10,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20.sol, lines 116-160).
- Ruled out: a fixed gas amount: permit uses Solidity's ecrecover, which forwards all gas (line 130); no constant gas is given.
- Ruled out: a proxy or upgrade path: the address is not a proxy and has no upgrade function; runs.tsv lists no proxy, delegate or EIP-7702 account running this code.
- Ruled out: copies: runs.tsv lists 4 other addresses with this code from the same deployer; each is its own row, with its own holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
