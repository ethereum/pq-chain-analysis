---
id: testingtoken-921f8c10-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x921f8c1073ceb765b570470529dd425d26218274'
  name: TestingToken
  code: verified
  code_url: https://etherscan.io/address/0x921f8c1073ceb765b570470529dd425d26218274#code
  copies: 3
  family: c6e87c99c6761c720187f99d6c2e250f
  upgradeable: 'no'
  admin: '0x55062e1aaa0c2bbcc6c96dbdfcb3ebe0e0ee7f49'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that move their accounts to real code to use approve instead of permit.
evidence_level: source
checks:
- id: inherits
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: src/token/TestingToken.sol
  line: 15
  has: contract TestingToken is ERC20, ERC20Burnable, ERC20Permit, Ownable2Step {
  says: the token inherits ERC20 (approve) and ERC20Permit (permit)
  for:
  - what
- id: permit-fn
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 42
  has: function permit(
  says: permit is a public function of the token
  for:
  - what
- id: deadline
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 51
  has: if (block.timestamp > deadline) {
  says: permit rejects a signature past its own deadline, its first check
  for:
  - what
- id: recover
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance through _approve
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile that EIP-8151 changes
  for:
  - what
- id: approve-fn
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is the direct call for the same act
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 121
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance through the same _approve, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-store
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 280
  has: _allowances[owner][spender] = value;
  says: _approve stores the allowance after checking only non-zero holder and spender (lines 273-284)
  for:
  - action
  - what
- id: trade-gate
  source: '0x921f8c1073ceb765b570470529dd425d26218274'
  file: src/token/TestingToken.sol
  line: 117
  has: if (from != address(0) && to != address(0) && !tradingEnabled) {
  says: transfers, not approvals, are gated by the trading switch
  for:
  - notes
- id: r-code
  code: '0x921f8c1073ceb765b570470529dd425d26218274'
  is: contract
  says: the token's code is in place at the block, so permit can be called
  for:
  - what
- id: r-supply
  call: '0x921f8c1073ceb765b570470529dd425d26218274'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000
  says: the supply is 10^21 base units at the block, so the token has holders
  for:
  - what
- id: r-trading
  call: '0x921f8c1073ceb765b570470529dd425d26218274'
  fn: tradingEnabled()(bool)
  is: true
  says: trading is on at the block, so an approved spender can move tokens between ordinary holders
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-921f8c10, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): TestingToken''s permit checks ECDSA only
    against the holder; approve does the same directly. Live: nothing pauses permit, with tokens in supply and trading
    on. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover only and requires signer == owner (ERC20Permit.sol 59-60); approve (ERC20.sol 120-122) sets the same allowance via _approve; no owner function or flag gates permit"
  claims: "53f078281daf39264510ff565c04ef2f6ca48dfec5b09c116b03019f4794210c"
related: []
---

## What happens

Holders approve a spender by calling approve or by an ECDSA permit that must recover to the holder's address. A holder whose account takes real code loses permit but keeps approve; EIP-7702 delegations keep working. No pause or owner switch stops permit.

## Evidence

- [permit](https://etherscan.io/address/0x921f8c1073ceb765b570470529dd425d26218274#code) recovers the signer with ECDSA and requires the holder; approve sets the same allowance by a direct call.

## Reviewer notes

### Mechanism

TestingToken inherits ERC20 and ERC20Permit. permit (ERC20Permit.sol 42-65) rejects an expired deadline, hashes the permit with the holder's next nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol 190) and reverts unless it equals the holder, then calls _approve. approve (ERC20.sol 120-124) calls the same _approve for msg.sender. _approve (273-284) checks only that holder and spender are non-zero and stores the allowance; it does not pass through the token's _update, so the trading switch, fee exemptions, blocked recipients and the buy cap do not apply to permit or approve. They apply when the allowance is spent with transferFrom (TestingToken.sol 117); trading is on at the block, so spending an approval is open too.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (ERC20Permit.sol 59) and no source file asks isValidSignature.
- Ruled out: an owner function on this path: the owner's functions (enableTrading, setFeeExempt, disableBuyRestriction, registerProtocolAddresses, setBlockedRecipient, transferOwnership, renounceOwnership) touch no allowance and no part of permit.
- Ruled out: not in use here: this is a standalone token whose constructor mints the supply at this address (TestingToken.sol 65), so the card is about this address itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
