---
id: thugasset-555c9fc4-signed-shortcut-lost
format: 2
title: Holders with real code lose relayed THUGASSET transfers and approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the relayed path; its direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  name: THUGASSET
  code: verified
  code_url: https://etherscan.io/address/0x555c9fc463e75d8bc4adc1437d4816635490df6f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2bea0a638bd13f7cd80c25fb2a418d891f2b5ee2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to send transfers and approvals directly once their accounts take real code; relayed calls
  stop for them.
evidence_level: source
checks:
- id: recover
  source: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  file: thugasset_flat.sol
  lines:
  - 524
  - 531
  has: ecrecover(
  says: verify compares the address ecrecover returns with the signer it is given, with no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: named
  source: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  file: thugasset_flat.sol
  line: 474
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the signer must be the user named in the relayed call
  for:
  - evidence-1
  - what
- id: relay
  source: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  file: thugasset_flat.sol
  lines:
  - 488
  - 490
  has: address(this).call(
  says: the signed call is run against the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  file: thugasset_flat.sol
  line: 1887
  has: return ContextMixin.msgSender();
  says: the token's sender lookup is the meta-transaction mixin
  for:
  - evidence-1
  - what
- id: mixin
  source: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  file: thugasset_flat.sol
  line: 121
  has: sender = payable(msg.sender);
  says: a call that does not come from the contract itself acts for its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  file: thugasset_flat.sol
  line: 1164
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: an approval is set for the sender, direct or relayed
  for:
  - action
  - evidence-2
- id: transfer
  source: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  file: thugasset_flat.sol
  line: 1916
  has: from == _msgSender() || isApprovedForAll(from, _msgSender()),
  says: a holder moves its own tokens as the sender, direct or relayed
  for:
  - action
  - evidence-2
- id: code
  code: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  is: contract
  says: the token's code is deployed at this address
  bytes: 23772
  for:
  - what
- id: domain
  call: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0xda8c22fbd3e9c2b2065c4b5ce2dc903dc9d40529c1dc416e97e9bf940a28c97e'
  says: the signing domain is set for THUGASSET at this address on chain 1, so signed calls can be checked here
  for:
  - what
- id: no1271a
  bytecode: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: no1271b
  bytecode: '0x555c9fc463e75d8bc4adc1437d4816635490df6f'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted compiled form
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
- who: r-555c9fc4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): THUGASSET, an ERC-1155 token, runs a holder''s
    relayed call (transfer or approval) when an ECDSA signature recovers the holder; the same calls stay open directly.
    Live: the domain is set and no pause or expiry guards it. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (thugasset_flat.sol:460-494) needs ecrecover == userAddress (verify, 516-532), no ERC-1271; setApprovalForAll/safeTransferFrom (1164, 1916) act for msg.sender directly (121)"
  claims: "b4666cd459abd6dcefc5d9753399b4d03c50db78f19a9b963350382059f43239"
related: []
---

## What happens

THUGASSET is an ERC-1155 token that runs a holder's call relayed by anyone, such as a transfer or an approval, when the holder signed it with ECDSA. The path is live. A holder whose account takes real code loses it and keeps the direct call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x555c9fc463e75d8bc4adc1437d4816635490df6f#code) checks an ECDSA signature of the user named in the call, then runs the call as that user.
- [Transfers and approvals](https://etherscan.io/address/0x555c9fc463e75d8bc4adc1437d4816635490df6f#code) act for the direct caller too, so each relayed act can also be sent directly.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 460-494) builds the typed hash of (nonce, userAddress, functionSignature), and verify (lines 516-532) requires ecrecover to return userAddress. It then raises the user's nonce and calls the contract itself with functionSignature plus userAddress appended (lines 488-490). _msgSender (lines 1881-1888) returns that appended address when the caller is the contract itself and msg.sender otherwise (lines 110-122), so every relayed function (setApprovalForAll, safeTransferFrom, safeBatchTransferFrom, setCreator, owner functions) is the same function a user can call directly. The domain separator is set once in the constructor (line 1718).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 516-532) and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a guard on the signed path: the source has no pause, deadline or expiry; the only state the path reads is the per-user nonce and the domain separator, which is set.
- Ruled out: an implementation not in use: the address has its own constructor-set state (domain separator), it is not a proxy implementation.
- Ruled out: a rated issue: the call to ecrecover forwards all gas (Solidity built-in), so no gas amount is fixed in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
