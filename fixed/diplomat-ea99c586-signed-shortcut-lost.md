---
id: diplomat-ea99c586-signed-shortcut-lost
format: 2
title: Relayed election calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless relay is lost; the same calls stay open directly and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  name: Diplomat
  code: verified
  code_url: https://etherscan.io/address/0xea99c58645f897ac8bf530538e36e6d651ff8bf7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Plan to call createElection and payElection directly once your account takes real code; an EIP-7702 delegation
  keeps the relay working.
evidence_level: source
checks:
- id: exec
  source: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  file: contracts/EIP712MetaTransaction.sol
  lines:
  - 35
  - 47
  has: function executeMetaTransaction(address userAddress,
  says: the relay runs a function on behalf of the user named in the call
  for:
  - what
- id: recover
  source: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  file: contracts/EIP712MetaTransaction.sol
  line: 68
  has: ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS)
  says: the relayed call is authorised by recovering the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: must-be-user
  source: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  file: contracts/EIP712MetaTransaction.sol
  line: 70
  has: return signer == user;
  says: the recovered address must equal the user the relay names, so only the named user's own signature counts
  for:
  - evidence-1
  - what
- id: revert0
  source: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  file: contracts/EIP712MetaTransaction.sol
  line: 69
  has: signer != address(0)
  says: a recovery that comes back empty fails the relay's check
  for:
  - what
- id: direct-create
  source: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  file: contracts/Diplomat.sol
  lines:
  - 66
  - 72
  has: function createElection(
  says: creating an election is a public function with no access check, callable directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-pay
  source: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  file: contracts/Diplomat.sol
  lines:
  - 78
  - 85
  has: function payElection(
  says: paying an election out is also a public function with no access check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: elections
  call: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  fn: getElections()(string[])
  is: []
  says: no election exists on it at the block
  for:
  - notes
- id: no-erc1271
  bytecode: '0xea99c58645f897ac8bf530538e36e6d651ff8bf7'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 signature-acceptance selector is absent from the runtime code, so the relay never asks a signer's
    account to accept a signature
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-ea99c586, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: Diplomat: the relay executeMetaTransaction recovers the signer with ecrecover and requires
    it to be the named user (EIP712MetaTransaction.sol 68-70), so a user whose account takes real code loses only
    the relay; createElection (Diplomat.sol 66) and payElection (81) are public direct calls, and nothing locks.
    No election exists on it at the block (getElections empty) and it holds no ETH; an idle deployed contract is
    filed like any other. INFORMATIONAL PQ-19 notice, not LOW. Same shape as the reviewed card diplomat-42b7f5d4.
    Draft written by the reader; the refuter agreed with no objection.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay recovers the named user with ecrecover (EIP712MetaTransaction.sol 68-70) and createElection and payElection are public direct calls (Diplomat.sol 66, 81); no ERC-1271 selector"
  claims: "db9ddac7669e7104adedccf2fb675ca470db4b1183deaf196424de083c30da5b"
related: []
---

## What happens

Anyone can create an election or pay one out by direct call, or by a relayed call that carries the user's ECDSA signature. A user whose account takes real code loses the relayed call; the direct calls keep working, and an EIP-7702 delegation still relays.

## Evidence

- The relay [recovers the signer with ecrecover and requires it to be the user named in the call](https://etherscan.io/address/0xea99c58645f897ac8bf530538e36e6d651ff8bf7#code).
- Creating and paying an election are [public functions with no access check, so both stay open by direct call](https://etherscan.io/address/0xea99c58645f897ac8bf530538e36e6d651ff8bf7#code).

## Reviewer notes

### Mechanism

executeMetaTransaction (EIP712MetaTransaction.sol, lines 35-52) takes the user's address, the function to run and a (v, r, s) signature. verify (lines 67-71) recovers the signer with ecrecover over the domain the constructor fixed for name Diplomat, version 1 (EIP712Base.sol, lines 17-25), and requires the recovered address to equal the userAddress argument, so only the named user's own key authorises the relay. The relay then calls this same contract with the signed function (line 47) and advances the user's nonce. Under EIP-8151 a userAddress whose account holds real code recovers as the zero address and line 69 reverts the relay; an account that holds an EIP-7702 delegation still recovers. The inner call runs with msg.sender equal to this contract, so the admin functions (onlyAdmin, Diplomat.sol lines 54-57) and token payments (Distributor.sol lines 104-118 refuse the contract as the spending account) are out of the relay's reach; what relays is createElection and a payElection paid in ether. Both are public with no access check (Diplomat.sol lines 67-72 and 78-85), so the same acts stay open by direct call. At the block the elections array is empty (getElections returns none).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: none. The relay only recovers with ecrecover and never calls the signer's account, and the ERC-1271 selector is absent from the runtime code.
- Ruled out: A signed exit for the user's own funds: none. A relayed token payment would run as the contract itself, and the token path refuses that spender (Distributor.sol lines 104-118).
- Ruled out: A failure with nobody migrating: none. The recovery is a plain ecrecover with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
