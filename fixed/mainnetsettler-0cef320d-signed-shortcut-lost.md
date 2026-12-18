---
id: mainnetsettler-0cef320d-signed-shortcut-lost
format: 2
title: Takers whose accounts take real code lose the permit shortcut in swaps
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a taker moves its own account to real code; a direct approval keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  name: MainnetSettler
  code: verified
  code_url: https://etherscan.io/address/0x0cef320d0c5793ade37964e2661a033771e53cd5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 230856
impact: liveness
action: Tell takers whose accounts move to real code to approve AllowanceHolder directly instead of attaching a
  permit.
evidence_level: source
checks:
- id: entry
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10647
  has: function executeWithPermit(
  says: the external entry that takes a permit
  for:
  - evidence-1
  - what
- id: forwarded
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10653
  has: if (!_isForwarded()) {
  says: executeWithPermit runs only when AllowanceHolder forwards the call
  for:
  - what
- id: dispatch
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10675
  has: _dispatchPermit(_msgSender(), token, permitData);
  says: the permit is checked for the taker (_msgSender) as owner
  for:
  - what
- id: owner-is-taker
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 1308
  has: sender := shr(0x60, calldataload(add(data.offset, sub(data.length, 0x14))))
  says: 'when AllowanceHolder forwards, the sender is the address it appended: the account that called AllowanceHolder'
  for:
  - evidence-1
  - justification
  - what
- id: spender
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 4363
  has: IERC2612(token).safePermit(owner, address(ALLOWANCE_HOLDER), amount, deadline, vs, r);
  says: the permit's spender is AllowanceHolder
  for:
  - action
- id: token-first
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2202
  has: if (!token.fastPermit(owner, spender, amount, deadline, vs, r)) {
  says: the token's own permit is called first; the contract's check runs only if it fails
  for:
  - evidence-1
  - what
- id: effects
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2167
  has: if ((nonce == 0).or(token.fastAllowance(owner, spender) != amount)) {
  says: on that branch the allowance must already equal the amount
  for:
  - what
- id: recover
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2179
  has: let recovered := mload(staticcall(gas(), 0x01, 0x00, 0x80, 0x01, 0x20))
  says: the signature is recovered with the ecrecover precompile, with all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2180
  has: if iszero(gt(returndatasize(), shl(0x60, xor(owner, recovered)))) {
  says: it reverts unless the precompile returns data and the recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: direct-execute
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10633
  has: function execute(
  says: execute takes the same actions without a permit
  for:
  - action
  - justification
  - what
- id: direct-ah
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 9929
  has: _allowanceHolderTransferFrom(
  says: a forwarded transfer pulls the taker's tokens through AllowanceHolder, with no signature (sig must be empty,
    line 9914)
  for:
  - action
  - justification
  - what
- id: ah-const
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 96
  has: IAllowanceHolder constant ALLOWANCE_HOLDER = IAllowanceHolder(0x0000000000001fF3684f28c67538d4D072C22734);
  says: the AllowanceHolder address this code trusts
  for:
  - action
- id: token-id
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10538
  has: return 2;
  says: this settler's token id in the deployer registry is 2
  for:
  - evidence-2
- id: deployer-const
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 49
  has: address constant DEPLOYER = 0x00000000000004533Fe15556B1E086BB1A72cEae;
  says: the deployer registry's address
  for:
  - evidence-2
- id: deployer-assert
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 10409
  has: assert(IERC721Owner(DEPLOYER).ownerOf(_tokenId()) == address(this));
  says: the constructor requires the registry to name this address for its token id
  for:
  - evidence-2
- id: sel-ewp
  selector: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  fn: executeWithPermit((address,address,uint256),bytes[],bytes32,bytes)
  says: the deployed code has executeWithPermit
  for:
  - evidence-1
- id: no-owner
  selector: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  fn: owner()
  absent: true
  says: the deployed code has no owner()
  for:
  - what
- id: no-pause
  selector: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  fn: paused()
  absent: true
  says: the deployed code has no paused()
  for:
  - what
- id: no-deployer-ref
  bytecode: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  has: 4533fe15556b1e086bb1a72ceae
  absent: true
  says: the deployed code never references the deployer registry, so it cannot switch the path off
  for:
  - what
- id: no-1271
  bytecode: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the deployed code
  for:
  - evidence-1
- id: no-1271-shl
  bytecode: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  has: 2c4d74fc
  absent: true
  says: nor its one-bit-shifted form
  for:
  - evidence-1
- id: ah-in-code
  bytecode: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  has: 1ff3684f28c67538d4d072c22734
  says: the deployed code references AllowanceHolder
  for:
  - action
- id: ah-code
  code: '0x0000000000001ff3684f28c67538d4d072c22734'
  is: contract
  says: AllowanceHolder is a deployed contract at the block
  bytes: 1009
  for:
  - action
  - what
- id: ownerof
  call: '0x00000000000004533fe15556b1e086bb1a72ceae'
  fn: ownerOf(uint256)(address)
  args:
  - 2
  is: '0xaddc26a3854feabfd20d6bf658254088d83a425a'
  says: the deployer registry names another address, not this one, as the holder of token 2 at the block
  for:
  - evidence-2
- id: true-only
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2027
  has: success := and(success, and(iszero(xor(mload(0x00), 0x01)), gt(returndatasize(), 0x1f)))
  says: the token's permit counts as done only if it returns the 32-byte word 1
  for:
  - evidence-1
  - what
- id: no-return
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 342
  - 343
  has: external;
  says: the ERC-2612 permit this code calls is declared with no return value
  for:
  - evidence-1
- id: deadline
  source: '0x0cef320d0c5793ade37964e2661a033771e53cd5'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2204
  has: if (block.timestamp > deadline) {
  says: the own check first requires the permit's deadline not passed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0cef320d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Takers whose accounts take real code lose
    the permit shortcut in swaps. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safePermit (lines 2202-2228) falls back to _checkSignature's 0x01 ecrecover against the forwarded taker; execute (10633) via AllowanceHolder needs no signature; no owner, pause or 1271"
  claims: "2c1843b94a048129487eba2f7ad7fc1c76f2ce81fe3e925bbf20025898feb3f9"
related: []
---

## What happens

When a taker attaches a token permit, this contract calls it; unless the token returns true, it requires the allowance already set and checks the signature itself by ECDSA against the taker. It has no owner or pause. A taker whose account takes real code fails that check; approving directly works.

## Evidence

- [executeWithPermit](https://etherscan.io/address/0x0cef320d0c5793ade37964e2661a033771e53cd5#code) takes only a true return from permit (ERC-2612 returns none), then requires the caller by ecrecover.
- The [deployer registry](https://etherscan.io/address/0x00000000000004533fe15556b1e086bb1a72ceae#readProxyContract) names 0xaddc26a3854feabfd20d6bf658254088d83a425a, not this address, for token 2.

## Reviewer notes

### Mechanism

executeWithPermit (lines 10647-10677) runs only when forwarded by AllowanceHolder (line 10653); the owner is the address that called AllowanceHolder (line 1308). _dispatchPermit (line 10675) picks ERC-2612 or DAI permits; meta-transactions revert (line 4394). safePermit calls the token's permit with AllowanceHolder as spender (lines 2202, 4363); fastPermit counts it a success only if the token returns the word 1 (line 2027), and the ERC-2612 interface returns nothing (lines 342-343), so for standard tokens the contract's own branch always runs. That branch checks the deadline (line 2204), requires nonce > 0 and the allowance already equal to the amount (line 2167), so it only verifies a permit already applied, then recovers the signature with the 0x01 precompile and compares it with the owner (lines 2179-2180); empty output or a mismatch reverts. So a real-code taker fails here even when the token itself accepts its permit. Direct twin: approve AllowanceHolder and call execute (line 10633), whose forwarded TRANSFER_FROM pulls through AllowanceHolder with no signature (line 9929). State at the block: live. The runtime code has no owner() or paused(), never references the deployer registry, and AllowanceHolder has code. The registry's ownerOf(2) names 0xaddc26a3854feabfd20d6bf658254088d83a425a, not this address; this contract does not consult it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in this contract's own check: _checkSignature (lines 2172-2187) only calls the 0x01 precompile, and the runtime code holds neither 0x1626ba7e nor its one-bit shift 0x2c4d74fc.
- Ruled out: a dependency on the deployer registry at run time: the registry is read only in the constructor (line 10409), its address is absent from the runtime code, so its token 2 now naming another address does not stop this contract.
- Ruled out: a rated issue: the recovery forwards all gas (gas() at line 2179), so no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
