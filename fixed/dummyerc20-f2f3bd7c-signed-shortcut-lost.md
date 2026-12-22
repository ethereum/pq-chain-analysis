---
id: dummyerc20-f2f3bd7c-signed-shortcut-lost
format: 2
title: DummyERC20 relayed calls stop for holders that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses the signed relay; its direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  name: DummyERC20
  code: verified
  code_url: https://etherscan.io/address/0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders who use relayed calls to send them directly once their accounts take real code.
evidence_level: source
checks:
- id: entry
  source: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  file: DummyERC20.sol
  line: 850
  has: ) public payable returns (bytes memory) {
  says: executeMetaTransaction is public and carries no modifier
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  file: DummyERC20.sol
  line: 858
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relay requires the signature to verify for the named user
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  file: DummyERC20.sol
  lines:
  - 909
  - 910
  has: ecrecover(
  says: verify compares the named user with the address ecrecover returns, with no other scheme
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  file: DummyERC20.sol
  line: 873
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call carries the signer's address at its end
  for:
  - evidence-1
  - what
- id: sender-tail
  source: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  file: DummyERC20.sol
  line: 943
  has: if (msg.sender == address(this)) {
  says: the appended address is used only for calls the contract makes to itself; otherwise msg.sender acts
  for:
  - evidence-2
  - what
- id: sender-override
  source: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  file: DummyERC20.sol
  line: 993
  has: return ContextMixin.msgSender();
  says: the token's _msgSender is the relay-aware sender
  for:
  - what
- id: twin-transfer
  source: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  file: DummyERC20.sol
  line: 532
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's tokens, so a direct call does the same act
  for:
  - action
  - evidence-2
  - justification
  - what
- id: twin-approve
  source: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  file: DummyERC20.sol
  line: 551
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance, so a direct call does the same act
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - what
- id: no-owner
  selector: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - what
- id: no-paused
  selector: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: domain
  call: '0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a'
  fn: getDomainSeperator()(bytes32)
  is: '0x05057b3acf7bd68e51a93cfe1544632e0ac53825c93e1e90efefe002e9d6f928'
  says: the EIP-712 domain separator is set (non-zero), so relayed signatures can verify here
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f2f3bd7c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): DummyERC20 relayed calls stop for holders
    that move to real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (DummyERC20.sol:844-878) needs verify's ecrecover (909-910) with no 1271 path; transfer/approve (532, 551) use msgSender, which is msg.sender for direct calls (943-954)"
  claims: "719ab00d787401cf6efeb0eb0bcb430373510126723b741a51d1930991eb6eef"
related: []
---

## What happens

Anyone can relay a holder's call to this token, such as a transfer or approval, when the holder signs it with ECDSA. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps it, and a direct call still works. The relay has no owner or pause and is live.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a#code) runs a call as the named user only if ecrecover returns that user.
- [transfer and approve](https://etherscan.io/address/0xf2f3bd7ca5746c5fac518f67d1be87805a2be82a#code) act for the direct caller, so the same acts stay open without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 844-878) builds the message from the user's nonce, address and call data, and requires verify (lines 900-916): the user is not zero and equals ecrecover of the EIP-712 hash. It raises the nonce (line 863) and calls this contract with the user's address appended (line 873). _msgSender (line 993) takes that tail when the sender is the contract itself (line 943), else msg.sender (line 954), so transfer, approve, transferFrom and the allowance functions act for the signer, or for a direct caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify has none (lines 900-916) and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: PQ-15: the signature is checked in the same call that uses it.
- Ruled out: PQ-16 and PQ-17: the recovered address is the user named in the call, and every relayed act has a direct twin.
- Ruled out: a fixed gas amount: the built-in ecrecover forwards the gas left; the scan found no constant.
- Ruled out: an unused implementation: the address is not a proxy target in the dossier; the constructor sets the domain separator here (line 980) and the initializer is internal.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
