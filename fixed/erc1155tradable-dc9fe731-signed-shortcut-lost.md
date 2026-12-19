---
id: erc1155tradable-dc9fe731-signed-shortcut-lost
format: 2
title: ERC-1155 users moving to real code lose relayed calls, keep direct ones
status: confirmed
severity: INFORMATIONAL
justification: Only an account that moves to real code loses the relayed call; it can still call each function directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  name: ERC1155Tradable
  code: verified
  code_url: https://etherscan.io/address/0xdc9fe731ce957c14a7b055a34270b2400b0905ec#code
  copies: 1
  admin: '0x1c2dc515419c0d704163b05bc9db2226b6e02e79'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders, creators and the owner to call functions directly once their accounts take real code.
evidence_level: source
checks:
- id: entry
  source: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  file: ERC1155Tradable.sol
  line: 1333
  has: function executeMetaTransaction(
  says: the public entry of the relayed call
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  file: ERC1155Tradable.sol
  lines:
  - 1396
  - 1399
  has: ecrecover(
  says: verify requires a non-zero user and that ecrecover of the signed message returns that user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  file: ERC1155Tradable.sol
  lines:
  - 1361
  - 1362
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  file: ERC1155Tradable.sol
  line: 1352
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: each relayed call uses up the user's nonce
  for:
  - what
- id: direct
  source: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  file: ERC1155Tradable.sol
  lines:
  - 1198
  - 1209
  has: sender = payable(msg.sender);
  says: any call not made by the contract itself acts for msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: route
  source: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  file: ERC1155Tradable.sol
  line: 1656
  has: return ContextMixin.msgSender();
  says: every _msgSender check uses the relayed user or the direct caller
  for:
  - what
- id: transfer
  source: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  file: ERC1155Tradable.sol
  line: 637
  has: from == _msgSender() || isApprovedForAll(from, _msgSender()),
  says: a holder's own call moves its tokens
  for:
  - action
  - evidence-2
- id: ctor
  source: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  file: ERC1155Tradable.sol
  line: 1458
  has: _initializeEIP712(name);
  says: the domain separator is set in the constructor
  for:
  - notes
- id: code
  code: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  is: contract
  bytes: 11569
  says: the contract's code is in place at the block
  for:
  - what
- id: sel
  selector: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed entry is in the deployed code
  for:
  - what
- id: no1271
  bytecode: '0xdc9fe731ce957c14a7b055a34270b2400b0905ec'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc9fe731, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): ERC-1155 users moving to real code lose
    relayed calls, keep direct ones. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (1333-1367) needs ecrecover of the user (1396-1404); msgSender returns msg.sender for direct calls (1198-1209), routed by _msgSender (1656); no pause or 1271"
  claims: "28847c6fa0865ce2e7ece72942baaaeb78e5410b9490ac3eddd14608588b71d6"
related: []
---

## What happens

This ERC-1155 token runs any function as a relayed call the named user signs with ECDSA, or by that user's direct call. A user whose account takes real code loses only the relayed path; an EIP-7702 delegation keeps working. The relayed path is live: it checks only the signature and the nonce.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xdc9fe731ce957c14a7b055a34270b2400b0905ec#code) needs ecrecover to return the named user, then calls the contract as that user.
- [Direct calls](https://etherscan.io/address/0xdc9fe731ce957c14a7b055a34270b2400b0905ec#code) act for msg.sender, so a holder still transfers its own tokens without signing.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1333-1367) builds a MetaTransaction from the user's stored nonce, requires verify (lines 1389-1405: user not zero, ecrecover of the EIP-712 hash equals the user), bumps the nonce, then calls the contract itself with the user's address appended (lines 1361-1362). ContextMixin.msgSender (lines 1193-1212) reads that address when the caller is the contract itself, else returns msg.sender; ERC1155Tradable routes _msgSender to it (line 1656), so every function, the owner's included, takes either path. The domain separator is set once, in the constructor (line 1458).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with real code: verify has only ecrecover (lines 1396-1404), and the code lacks the 0x1626ba7e selector.
- Ruled out: a guard that could stop the relayed path: there is no pause, window or cap; the only state is the per-user nonce, which only the user's own signature advances.
- Ruled out: an implementation used through proxies: this address is set up by its own constructor, which sets the signing domain (line 1458).
- Ruled out: an outside initializer: _initializeEIP712 is internal and called only from the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
