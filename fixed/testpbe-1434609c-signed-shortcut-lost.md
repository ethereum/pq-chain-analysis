---
id: testpbe-1434609c-signed-shortcut-lost
format: 2
title: EORB holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls stop for a holder whose account takes real code; direct transfers and approvals still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  name: TestPbE
  code: verified
  code_url: https://etherscan.io/address/0x1434609c480d57aa54e61002e4b33c30af9aab10#code
  copies: 2
  family: 5e25a9764da35d0e61ff93dde6d05fbd
  upgradeable: 'no'
  admin: '0xb79e8e8f3dad5452e3a4c89570127727f9791562'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call transfer and approve directly, not through relayed calls, once their accounts take
  real code.
evidence_level: source
checks:
- id: exec
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/utils/NativeMetaTransaction.sol
  line: 24
  has: function executeMetaTransaction(
  says: executeMetaTransaction is a public relay entry point for signed calls
  for:
  - action
  - evidence-1
  - what
- id: exec-free
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/utils/NativeMetaTransaction.sol
  lines:
  - 24
  - 30
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction is public payable and has no caller or pause guard
  for:
  - notes
- id: verify-req
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/utils/NativeMetaTransaction.sol
  line: 37
  has: require(verify(userAddress, metaTx, sigR, sigS, sigV), "Signer and signature do not match");
  says: the relay reverts unless verify accepts the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/utils/NativeMetaTransaction.sol
  line: 70
  has: return signer == ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS);
  says: the named user must equal the address ecrecover returns (ECDSA only)
  for:
  - evidence-1
  - justification
  - what
- id: signer-nonzero
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/utils/NativeMetaTransaction.sol
  line: 69
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER");'
  says: a zero signer is rejected, so an empty recovery cannot match a nonzero user
  for:
  - notes
- id: nonce-bump
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/utils/NativeMetaTransaction.sol
  line: 40
  has: ++nonces[userAddress];
  says: the user's nonce rises in the same call
  for:
  - notes
- id: selfcall
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/utils/NativeMetaTransaction.sol
  line: 45
  has: address(this).call(abi.encodePacked(functionSignature, userAddress))
  says: after the check the token calls itself with the user address appended
  for:
  - what
- id: msgsender-self
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/tokens/TestPbE.sol
  line: 49
  has: if (msg.sender == address(this)) {
  says: a call from the token itself enters the appended-address branch
  for:
  - evidence-2
- id: msgsender-read
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/tokens/TestPbE.sol
  line: 54
  has: sender := and(mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff)
  says: the branch reads the last 20 bytes of the call data as the sender
  for:
  - evidence-2
- id: msgsender-direct
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/tokens/TestPbE.sol
  line: 57
  has: sender = payable(msg.sender);
  says: any other caller is the direct sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender-override
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: contracts/tokens/TestPbE.sol
  lines:
  - 62
  - 64
  has: return msgSender();
  says: _msgSender returns msgSender()
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 113
  - 115
  has: address owner = _msgSender();
  says: transfer acts for _msgSender()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: address owner = _msgSender();
  says: approve acts for _msgSender()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: signed-ok
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  - '0xee36070e728e792b1d94abd50a552a31462ed289b33181f2ba9b31defffe3d9b'
  - '0x028decf2d06d4eb7c23d556d3c1fe4c435bffcaae3a863232e41b1a80e3d2839'
  - 27
  from: '0x000000000000000000000000000000000000dead'
  is: '0000000000000000000000000000000000000000000000000000000000000001'
  says: a fresh account's signed relayed approve is accepted and returns true
  for:
  - what
- id: signed-bad
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  - '0xee36070e728e792b1d94abd50a552a31462ed289b33181f2ba9b31defffe3d00'
  - '0x028decf2d06d4eb7c23d556d3c1fe4c435bffcaae3a863232e41b1a80e3d2839'
  - 27
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Signer and signature do not match
  says: a wrong signature reverts with Signer and signature do not match
  for:
  - evidence-1
- id: direct-transfer
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0xb79e8e8f3dad5452e3a4c89570127727f9791562'
  is: true
  says: the owner's direct transfer call returns true at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a fresh account's direct approve call returns true at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip-8151-spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the address only for empty code or a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
- id: token-name
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: name()(string)
  is: EORB
  says: the token's name is EORB
  for:
  - what
- id: paused
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: total-supply
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: total supply at the block is 10,000 EORB
  for:
  - notes
- id: owner
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: owner()(address)
  is: '0xb79e8e8f3dad5452e3a4c89570127727f9791562'
  says: the owner at the block
  for:
  - notes
- id: balance-owner
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb79e8e8f3dad5452e3a4c89570127727f9791562'
  is: '10000000000000000000000'
  says: the owner holds the whole supply at the block
  for:
  - notes
- id: owner-code
  code: '0xb79e8e8f3dad5452e3a4c89570127727f9791562'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: meta-nonce-owner
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: getNonce(address)(uint256)
  args:
  - '0xb79e8e8f3dad5452e3a4c89570127727f9791562'
  is: 0
  says: the owner has used no meta-transaction by the block
  for:
  - notes
- id: domain
  call: '0x1434609c480d57aa54e61002e4b33c30af9aab10'
  fn: getDomainSeperator()(bytes32)
  is: '0x1ec6ff8474173f40282a46606c35beac9cb52ef531899895ca5010d4e7278a7e'
  says: the EIP-712 domain separator is set for this token and chain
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
- who: r-1434609c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: EORB token executeMetaTransaction compares the named user to ecrecover
    only with no ERC-1271 path; direct transfer and approve stay open; totalSupply 10,000 EORB held by the owner,
    nonce 0, unpaused'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: executeMetaTransaction recovers the named user with ecrecover and has no ERC-1271 path, _msgSender falls back to the direct caller so transfer and approve stay open, and the token is unpaused with 10,000 EORB supply. All 27 re-runnable checks pass; the EIP-8151 ref is a written record."
  claims: "f0164a6ee843de5b8b9eb79bec5dab7cdcd50d5e4a214c554cd7ac7e0bb4a5fd"
related: []
---

## What happens

This EORB token is unpaused and lets a relayer run a call for a user whose ECDSA signature executeMetaTransaction checks against that user. A holder whose account takes real code loses this signed path; an EIP-7702 delegation still works. Transfers and approvals stay open by a direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x1434609c480d57aa54e61002e4b33c30af9aab10#code) recovers the named user with ECDSA and reverts when the signature does not match.
- [_msgSender](https://etherscan.io/address/0x1434609c480d57aa54e61002e4b33c30af9aab10#code) falls back to the direct caller, so transfers and approvals work without a signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns no address from ecrecover for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 24-49) builds an EIP-712 MetaTransaction from the user's nonce, the named user and the function calldata, and requires verify() (lines 62-71), which compares the named user with ecrecover of the typed hash (line 70) and rejects a zero signer (line 69). On success it bumps the user's nonce (line 40) and calls address(this) with the function calldata and the user address appended (line 45). TestPbE.msgSender (TestPbE.sol, lines 48-60) reads the appended 20 bytes when msg.sender is the contract itself (line 49, line 54) and returns msg.sender otherwise (line 57); _msgSender returns msgSender() (lines 62-64). ERC20 transfer (ERC20.sol, lines 113-115) and approve (lines 136-138) use _msgSender(), so each also works by a direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for such a user; an EIP-7702 delegation still recovers. The token is not paused; totalSupply is 10,000 EORB, all held by the owner, an account without code; the owner's meta-transaction nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for accounts with real code: the verified source has no isValidSignature, and neither the final nor the legacy selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: ecrecover is called directly in Solidity with no gas argument (NativeMetaTransaction.sol line 70), so nothing fails on activation day with nobody migrating; the dossier lists no replays.
- Ruled out: a signature another party relied on and the contract checks again later: the relay checks the signature and runs the call in the same transaction and consumes the user's nonce (line 40), so nothing is rechecked.
- Ruled out: an act only the signed path allows: every relayed token act uses _msgSender(), which returns msg.sender on a direct call; direct transfer from the owner and direct approve from a fresh account both return true at the block.
- Ruled out: a closed path: executeMetaTransaction is public payable with no caller or pause guard, and the token is not paused; the owner has executed no meta-transaction (getNonce 0), but the path stays open to any holder.
- Ruled out: copies: the row records 2 addresses running this code and the dossier lists none; this address is the token itself, in use with its whole 10,000 EORB supply held by its owner, so the card is about this address alone.
- Ruled out: whose money: the tool reads value $0 at the block (0 ETH and no priced tokens), so whose is left empty; the token's supply belongs to its holder, the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
