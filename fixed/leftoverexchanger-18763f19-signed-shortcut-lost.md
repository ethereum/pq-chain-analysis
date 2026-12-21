---
id: leftoverexchanger-18763f19-signed-shortcut-lost
format: 2
title: Signatures for this exchanger stop counting once its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost if the owner moves to real code; the owner still runs the contract by
  direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  name: LeftoverExchanger
  code: verified
  code_url: https://etherscan.io/address/0x18763f195f35078cc662b2c26b97bb1a015fc778#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner's account takes real code, stop relying on signatures this contract approves and act by
  direct calls.
evidence_level: source
checks:
- id: sig
  source: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  file: contracts/LeftoverExchanger.sol
  lines:
  - 109
  - 111
  has: if (ECDSA.recover(hash, signature) == _OWNER) magicValue = this.isValidSignature.selector;
  says: isValidSignature approves a signature only when ECDSA recovers the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  file: contracts/LeftoverExchanger.sol
  lines:
  - 29
  - 33
  has: address private immutable _OWNER;
  says: the owner is an immutable set once in the constructor
  for:
  - evidence-1
  - what
- id: owner-value
  call: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  fn: transfer(address,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - 1
  reverts_with: '0x0a86c02a000000000000000000000000a3bf91a131fccfecc43999c9ff4612a25a572859'
  says: the OnlyOwner revert names the owner 0xa3bf91a131fccfecc43999c9ff4612a25a572859
  for:
  - what
- id: owner-code
  code: '0xa3bf91a131fccfecc43999c9ff4612a25a572859'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xa3bf91a131fccfecc43999c9ff4612a25a572859'
  min: 14887
  says: the owner account has sent transactions
  for:
  - notes
- id: recover
  source: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  file: '@1inch/solidity-utils/contracts/libraries/ECDSA.sol'
  line: 98
  has: pop(staticcall(gas(), 0x1, ptr, 0x80, 0, 0x20))
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: onlyowner
  source: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  file: contracts/LeftoverExchanger.sol
  lines:
  - 35
  - 38
  has: if(msg.sender != _OWNER) revert OnlyOwner(_OWNER);
  says: the other functions check only that the caller is the owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: makecalls
  source: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  file: contracts/LeftoverExchanger.sol
  lines:
  - 63
  - 70
  has: 'calls[i].to.call{value : calls[i].value}(calls[i].data);'
  says: makeCalls lets the owner run any call with value from the contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  file: contracts/LeftoverExchanger.sol
  lines:
  - 82
  - 84
  has: function transfer(IERC20 token, address to, uint256 amount) external onlyOwner {
  says: only the owner can move the contract's tokens
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: no-upgrade
  selector: '0x18763f195f35078cc662b2c26b97bb1a015fc778'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-18763f19, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, INFORMATIONAL: only the ERC-1271 path needs the fixed owner''s ECDSA
    signature; the owner still acts by direct call.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers only the immutable owner; owner-only makeCalls and transfer check msg.sender, so the direct path the card names remains"
  claims: "b5165731796987fe8950bdcf7aa33940a8ec6beab80cc2c94e5042a7f8af56e7"
related: []
---

## What happens

LeftoverExchanger approves signatures for itself (ERC-1271) only when ECDSA recovers its owner, a key fixed in its code. If the owner's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The owner still acts by calling it directly. It holds no ETH.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x18763f195f35078cc662b2c26b97bb1a015fc778#code) returns the magic value only when ECDSA recovers the owner set at deployment.
- [makeCalls and transfer](https://etherscan.io/address/0x18763f195f35078cc662b2c26b97bb1a015fc778#code) let the owner run any call or token transfer directly, with no signature.

## Reviewer notes

### Mechanism

isValidSignature (LeftoverExchanger.sol line 110) returns the ERC-1271 magic value when ECDSA.recover(hash, signature) equals _OWNER, an immutable set in the constructor (lines 29-33). ECDSA.recover (ECDSA.sol lines 70-101) staticcalls the precompile at 0x1 with all remaining gas, so under EIP-8151 it returns zero for an owner whose account has real code, and the magic value is not returned. Every other function (makeCalls, makeCallsNoThrow, estimateMakeCalls, approve, transfer, batchApprove, batchTransfer) is gated by onlyOwner (lines 35-38), a msg.sender comparison that keeps working for an owner with real code; makeCalls runs arbitrary calls with value (lines 63-70). The owner, read from the OnlyOwner revert at the block, is 0xa3bf91a131fccfecc43999c9ff4612a25a572859, an account with no code and nonce 14,887.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards gas() to the precompile (ECDSA.sol line 98), so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: line 110 compares only the ECDSA result.
- Ruled out: a setter or upgrade for the owner: _OWNER is immutable, the code has no upgradeTo selector and the tool found no proxy slot or DELEGATECALL; the key cannot be replaced, but nothing is locked because the owner's direct calls keep working, so this is a lost signed shortcut, not a fixed-signer notice.
- Ruled out: owner already has real code: the owner account has no code at the block and has sent 14,887 transactions.
- Ruled out: what the ERC-1271 signatures are used for (orders, Permit2 transfers) was not read; it needs logs and does not change the notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
