---
id: diplomat-42b7f5d4-signed-shortcut-lost
format: 2
title: Relayed election calls stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the gasless relay is lost; the same calls stay open directly and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  name: Diplomat
  code: verified
  code_url: https://etherscan.io/address/0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Plan to call createElection and payElection directly once your account takes real code; an EIP-7702 delegation
  keeps the relay working.
evidence_level: source
checks:
- id: recover
  source: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  file: contracts/EIP712MetaTransaction.sol
  line: 68
  has: ecrecover(toTypedMessageHash(hashMetaTransaction(metaTx)), sigV, sigR, sigS)
  says: the relayed call is authorised by recovering the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: must-be-user
  source: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  file: contracts/EIP712MetaTransaction.sol
  lines:
  - 68
  - 70
  has: return signer == user;
  says: the recovered address must equal the user the relay names, so only the named user's own signature counts
  for:
  - evidence-1
  - justification
  - what
- id: revert0
  source: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  file: contracts/EIP712MetaTransaction.sol
  line: 69
  has: signer != address(0)
  says: a recovery that comes back empty fails the relay's check
  for:
  - what
- id: executes
  source: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  file: contracts/EIP712MetaTransaction.sol
  line: 47
  has: address(this).call(abi.encodePacked(functionSignature, userAddress))
  says: the relay performs the signed function call on this contract itself
  for:
  - what
- id: direct-create
  source: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  file: contracts/Diplomat.sol
  lines:
  - 67
  - 72
  has: function createElection(string memory electionId) public
  says: creating an election is a public function with no access check, callable directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-pay
  source: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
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
  storage: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  slot: '0x1'
  is: '0x9'
  says: 'the elections array holds nine entries at the block (its length at slot 1): the contract has been used'
  for:
  - what
- id: domain
  storage: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  slot: '0x2'
  is: '0xf6eec8972acc122e26e0d9de701876968e21ff8cf8c3606d98d38c6b9d4d0f04'
  says: 'the contract''s own signature-domain separator sits where its constructor left it, fixing the layout: slot
    1 is the elections length'
  for:
  - notes
- id: no-erc1271
  bytecode: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 signature-acceptance selector is absent from the runtime code, so the relay never asks a signer's
    account to accept a signature
  for:
  - notes
- id: selfadmin
  call: '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8'
  is: false
  says: the contract holds no admin role at the block, so the relay's inner call cannot perform the admin functions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42b7f5d4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Diplomat: the gasless relay (executeMetaTransaction) recovers each signer with ecrecover and
    requires it to be the user named in the call, so a user whose account takes real code loses only the relay;
    createElection and payElection stay open by direct call, an EIP-7702 delegation still relays, and nothing locks
    (withdrawal is admin-only by direct call). INFORMATIONAL PQ-19 notice, not LOW. The relay''s inner call runs
    as the contract itself, so token payments revert and admin functions are unreachable through it — narrower than
    the old note implied. whose is an open question (0.0038 ETH, unattributable), which keeps the card a candidate;
    whether any of the nine elections were created through the relay is only in event logs. Verified source; refuter
    agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the relay recovers the signer and requires it to be the named user with no ERC-1271 ask, both election functions are public by direct call, and the nine-election state with the paused-domain facts is stated"
  claims: "2f138659983daa78fef011bf777552374db1728e798caec4ef84d38a6fbebb36"
related: []
---

## What happens

Anyone can create an election or pay one out by direct call, or by a relayed call that carries the user's ECDSA signature. A user whose account takes real code loses the relayed call; the direct calls keep working, and an EIP-7702 delegation still relays. Nine elections exist on it.

## Evidence

- The relay [recovers the signer with ecrecover and requires it to be the user named in the call](https://etherscan.io/address/0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8#code).
- Creating and paying an election are [public functions with no access check, so both stay open by direct call](https://etherscan.io/address/0x42b7f5d4bae7da4c57bb0d7cf6ffa792d6e547a8#code).

## Reviewer notes

### Mechanism

executeMetaTransaction (EIP712MetaTransaction.sol, lines 35-52) takes the user's address, the function to run and a (v, r, s) signature. verify (lines 67-71) recovers the signer with ecrecover over the domain the constructor fixed for name Diplomat, version 1 (EIP712Base.sol, lines 17-25), and requires the recovered address to equal the userAddress argument, so only the named user's own key authorises the relay. The relay then calls this same contract with the signed function (line 47) and advances the user's nonce. Under EIP-8151 a userAddress whose account holds real code recovers as the zero address and line 69 reverts the relay; an account that holds an EIP-7702 delegation still recovers. The inner call runs with msg.sender equal to this contract, so the admin functions (onlyAdmin, Diplomat.sol lines 54-57) and token payments (Distributor.sol lines 104-118 refuse the contract as the spending account) are out of the relay's reach; what relays is createElection and a payElection paid in ether. Both are public with no access check (Diplomat.sol lines 67-72 and 78-85), so the same acts stay open by direct call. At the block the contract's own domain separator is where the constructor left it (storage slot 2) and the elections array holds nine entries (slot 1); no transaction called the contract in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: none. The relay only recovers with ecrecover and never calls the signer's account, and the ERC-1271 selector is absent from all 8,678 bytes of runtime code.
- Ruled out: A signed exit for the user's own funds (which would rate the row): none. A relayed token payment would run as the contract itself, and the token path refuses that spender (Distributor.sol lines 104-118); a relayed ether payment distributes the contract's balance, not the user's.
- Ruled out: A failure with nobody migrating: none. The recovery is a plain ecrecover with no fixed gas amount, and an ordinary key still recovers today; the study's trace window and recovery table show nothing for this code and the family has no replay.
- Ruled out: Implementation code behind a proxy: no. No proxy points here, and its own domain separator and nine elections sit in its storage at the block.
- Ruled out: The relay reaching the admin functions: it cannot. The inner call runs as the contract itself, and it holds no admin role at the block.

### Questions

- Whose the 0.0038 ETH held is could not be established from the code or the chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
