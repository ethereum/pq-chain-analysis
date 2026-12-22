---
id: oraclefeedistributor-2b0e3fd7-signed-shortcut-lost
format: 2
title: Client loses its signed withdraw path once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed ERC-4337 path stops for a client with real code; the direct withdraw call stays open to
  anyone.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b0e3fd77e061769904b71dce0ee336bf3eb1543'
  name: OracleFeeDistributor
  code: verified
  code_url: https://etherscan.io/address/0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f#code
  proxy_of: '0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f'
  copies: 377
  family: b6d60def0c789fbda4f9ef01a9978793
  upgradeable: 'no'
  admin: '0x588ede4403df0082c5ab245b35f0f79eb2d8033a'
value:
  usd: 1567
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: no-vouch
action: Tell the client to call withdraw directly, not through a user operation, once its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f'
  file: contracts/feeDistributor/Erc4337Account.sol
  line: 77
  has: address signer = hash.recover(_userOp.signature);
  says: _validateSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f'
  file: contracts/feeDistributor/Erc4337Account.sol
  line: 80
  has: signer == operator() || signer == client()
  says: the recovered address must be the operator or the client
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: withdraw-sel
  source: '0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f'
  file: contracts/feeDistributor/OracleFeeDistributor.sol
  line: 303
  has: return OracleFeeDistributor.withdraw.selector;
  says: the only call the signed user operation may make is withdraw
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-open
  source: '0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f'
  file: contracts/feeDistributor/OracleFeeDistributor.sol
  lines:
  - 105
  - 108
  has: ) external nonReentrant {
  says: withdraw is external with no caller restriction in its declaration
  for:
  - whose
  - action
  - evidence-2
  - justification
  - what
- id: client
  call: '0x2b0e3fd77e061769904b71dce0ee336bf3eb1543'
  fn: client()(address)
  is: '0xA989ba0a445f7FaCfd7BB37FBaA6A64718223034'
  says: the client is the account named in the card
  for:
  - action
  - evidence-3
  - what
- id: client-code
  code: '0xa989ba0a445f7facfd7bb37fbaa6a64718223034'
  is: empty
  says: the client account has no code
  for:
  - evidence-3
- id: operator
  call: '0x2b0e3fd77e061769904b71dce0ee336bf3eb1543'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no operator is set
  for:
  - evidence-3
- id: idle-25m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b0e3fd77e061769904b71dce0ee336bf3eb1543'
  at: 25000000
  is: '868376265889371784'
  says: the balance at block 25,000,000
  for:
  - what
- id: idle-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b0e3fd77e061769904b71dce0ee336bf3eb1543'
  is: '868376265889371784'
  says: 'the same balance at the pinned block 26,438,999: nothing moved in 1.4 million blocks'
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b0e3fd7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state-dormancy: the balance of 0.8683 ETH has not moved since at least block 25,000,000 and 0
    transactions in 90 days; the card does not say the contract is dormant in its text or notes and has no check
    showing it. Add the sentence and the two balance reads (idle-25m, idle-now). (the card was edited after this
    answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Oracle fee distributor clone: the client starts a withdraw with an ECDSA-signed ERC-4337 operation,
    but anyone can still call withdraw directly: PQ-19, not the row''s PQ-17. The refuter objected to the missing
    idleness: I added a sentence with its two balance checks (0.868 ETH at block 25,000,000 and the block). whose
    unestablished. INFORMATIONAL PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature recovers with ECDSA (Erc4337Account 77-80), no 1271 selectors, withdraw external unrestricted, client has no code, balances idle"
  claims: "5b82628adad9b0b487169d63e6198d38a0ad09041dad152819fe457a6eced9f2"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "c131222c3c09e0f5d5d5480cf2617ea18f88bd5a91a655429a580946234f6866"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the client takes the held fees back by a direct withdraw, so whose is users; the recovery runs before any code of the client, so unfixed no-vouch holds"
  claims: "1cbcee094b04e7a100ba1ae66ad5d6780c3e68195ab14a67f062bf05e80f816a"
related: []
---

## What happens

This fee distributor lets its client start a withdraw with an ECDSA-signed ERC-4337 user operation. A client whose account takes real code is refused there: the recovery runs before any code of the the client. withdraw still works by direct call.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f#code) recovers the signature with ECDSA and accepts only the client or operator; it never asks that account.
- [withdraw](https://etherscan.io/address/0x7109deeb07aa9eed1e2613f88b2f3e1e6c05163f#code) has no caller restriction: anyone can call it with the oracle's proof.
- The client is [an account without code](https://etherscan.io/address/0xa989ba0a445f7facfd7bb37fbaa6a64718223034) and the operator is unset.

## Reviewer notes

### Mechanism

validateUserOp (Erc4337Account.sol, lines 36-53) calls _validateSignature, which recovers the signer from the user-op signature on line 77 and accepts it only if it equals operator() or client() (line 80). It requires the call data to be withdraw(bytes32[],uint256) (OracleFeeDistributor.withdrawSelector, line 303). Neither isValidSignature selector is in the code, so a signer with code is never asked. At the block operator() is zero and client() is an account with no code (nonce 139). The client is written once, in initialize (BaseFeeDistributor.sol, lines 85-86 refuse a second set); the owner's changeOperator changes only the operator. OracleFeeDistributor.withdraw (lines 105-108) has no caller check, so the same act is open to the client by a direct call. Under EIP-8151 the recovery returns no address for an account with real code, so only the gasless user-operation route is lost. The address holds 0.868 ETH at the block; no call to it in the 90 days before.

### Checks

- Header facts: this address alone, at block 26,438,999; 377 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code, and _validateSignature has no such branch (lines 71-86).
- Ruled out: a rotate-signer notice (PQ-17): the client cannot be replaced, but nothing is locked because withdraw is open to any caller, so the loss is only the signed path (PQ-19).
- Ruled out: a fixed-gas recovery: the recovery is a library call with no constant gas.
- Ruled out: an implementation never used alone: this address is a minimal-proxy clone in use with its own state (client set, 0.868 ETH); the 376 other copies are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
