---
id: holographer-740df024-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code, and approve still works for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x740df024ce73f589acd5e8756b377ef8c6558bab'
  name: Holographer
  code: verified
  code_url: https://etherscan.io/address/0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1#code
  proxy_of: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  copies: 1
  admin: '0xbb566182f35b9e5ae04db02a5450cc156d2f89c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve instead of permit once a holder's account takes real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: enforcer
  call: '0x740df024ce73f589acd5e8756b377ef8c6558bab'
  fn: getHolographEnforcer()(address)
  args: []
  is: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  says: the token runs the HolographERC20 code at 0x57ee…0ff1 at the block
  for:
  - evidence-2
  - proxy_of
  - what
- id: registry-pick
  source: '0x740df024ce73f589acd5e8756b377ef8c6558bab'
  file: contracts/enforcer/Holographer.sol
  line: 208
  has: return HolographRegistryInterface(holograph.getRegistry()).getReservedContractTypeAddress(contractType);
  says: the code the token runs is the address the registry reserves for its contract type
  for:
  - evidence-2
  - proxy_of
- id: delegate
  source: '0x740df024ce73f589acd5e8756b377ef8c6558bab'
  file: contracts/enforcer/Holographer.sol
  line: 241
  has: let result := delegatecall(gas(), holographEnforcer, 0, calldatasize(), 0, 0)
  says: every call the proxy does not answer itself runs that code in the token's own storage
  for:
  - evidence-2
  - proxy_of
  - what
- id: recover
  source: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  file: contracts/enforcer/HolographERC20.sol
  line: 586
  has: address signer = _recover(r, s, v, hash);
  says: permit recovers the signer of the EIP-712 Permit message
  for:
  - evidence-1
- id: compare
  source: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  file: contracts/enforcer/HolographERC20.sol
  line: 587
  has: 'require(signer == account, "ERC20: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  file: contracts/enforcer/HolographERC20.sol
  line: 845
  has: signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  file: contracts/enforcer/HolographERC20.sol
  line: 359
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  file: contracts/enforcer/HolographERC20.sol
  line: 574
  has: 'require(block.timestamp <= deadline, "ERC20: expired deadline");'
  says: the only time guard on permit is the signer's own deadline
  for:
  - what
- id: hook
  source: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  file: contracts/enforcer/HolographERC20.sol
  line: 588
  has: if (_isEventRegistered(HolographERC20Event.beforeApprove)) {
  says: permit calls the source contract before approving only when the event config enables it, as approve does
  for:
  - what
- id: eventcfg
  storage: '0x740df024ce73f589acd5e8756b377ef8c6558bab'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000006'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the token's event config (slot 6) has the approval hook bits 3 and 4 clear, so no other contract is asked
    on the permit path
  for:
  - what
- id: layout
  storage: '0x740df024ce73f589acd5e8756b377ef8c6558bab'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000740df024ce73f589acd5e8756b377ef8c6558bab'
  says: 'slot 2 holds the EIP-712 cached address, this token: the layout puts the event config at slot 6 and permit''s
    domain was set up here'
  for:
  - what
- id: supply
  call: '0x740df024ce73f589acd5e8756b377ef8c6558bab'
  fn: totalSupply()(uint256)
  args: []
  is: '9979982508303847690474888668'
  says: the token has a supply at this address, so it is in use here
  for:
  - what
- id: no1271
  bytecode: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271-shifted
  bytecode: '0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1'
  has: 0b135d3f
  absent: true
  says: nor its half (the selector shifted right one bit), the form some compilers emit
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
- who: r-740df024, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Holographer proxy runs HolographERC20
    0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1, whose permit uses plain ecrecover against the holder; approve stays
    open. Live: its approval hooks are off. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (HolographERC20.sol:565-595) requires plain ecrecover (845) == account (587), approve (353-364) is the direct twin; proxy delegatecalls it (Holographer.sol:241), node checks pass"
  claims: "465ea1f805e4fc19246a2f624da93ad0ae4f61c0227b58bb3816a8eac4e880c8"
related: []
---

## What happens

This token takes approvals by a direct approve call or by an ECDSA-signed permit that must recover the holder's address. Permit has no pause and is live at the block. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x57eea1eaaa6ae35039e43b9c15f3deafc89f0ff1#code) recovers the signer with ecrecover and requires the holder; approve sets the caller's allowance directly.
- The [token](https://etherscan.io/address/0x740df024ce73f589acd5e8756b377ef8c6558bab#code) runs that code by delegatecall to the address its registry names.

## Reviewer notes

### Mechanism

The address is a Holographer: its fallback (lines 237-251) delegatecalls the code getHolographEnforcer returns (lines 201-209), which the registry picks by contract type. That code is HolographERC20. permit (lines 565-595) checks the deadline, hashes the EIP-712 Permit with the holder's nonce (_useNonce), recovers with _recover (lines 824-847, plain ecrecover at line 845) and requires the result to equal the holder (line 587). If the before/afterApprove bits of the event config are set, the source contract is called around the approval (lines 588-594), as in approve. approve (lines 353-364) sets the allowance of msg.sender with no signature. No pause, phase or cap is on either path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and the code holds no isValidSignature selector in either form.
- Ruled out: another recovery: _recover is the only ecrecover in the code, and the proxy itself recovers nothing.
- Ruled out: a rated issue: no gas amount is fixed on the way to ecrecover, and no signature is checked again after another party relied on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
