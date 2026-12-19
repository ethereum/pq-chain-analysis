---
id: contract-03739464-rotate-signer-before-migrating
format: 2
title: Game's oracle key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop when the oracle account takes real code; its owner can set a new oracle key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  code: bytecode
  code_url: https://etherscan.io/address/0x03739464d3ce877b2ba39b2bdc6797098c4eef04#code
  copies: 3
  family: 4f8064c3e17fb45fdcb3249c6ad3db65
  upgradeable: 'no'
  admin: '0x644e5f99124aff4fd7cd6dfb0ff48baea9f24f72'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new oracle key with setOracle before the oracle's account moves to real code.
evidence_level: bytecode
checks:
- id: claim
  selector: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  fn: claim(uint256,uint8,bytes)
  says: the contract has a claim function taking a round, a choice and a signature
  for:
  - what
- id: verify
  bytecode: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  has: 50508361185c90919063ffffffff16565b73ffffffffffffffffffffffffffffffffffffffff16149150509493505050
  says: the internal check recovers the signer with ECDSA and returns whether it equals the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: oracle-slot
  bytecode: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  has: 5b5f5f6116b06116ab878761065d565b611829565b905060025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff16
  says: the check hashes the result digest as a signed message and loads the oracle from storage slot 2
  for:
  - evidence-1
  - what
- id: badsig
  bytecode: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  has: 7f47616d653a20626164206f7261636c65207369676e6174757265000000000000
  says: 'a signature from another address reverts with ''Game: bad oracle signature'''
  for:
  - what
- id: setoracle
  bytecode: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  has: 5b6106e6611554565b5f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1603610754576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161074b906122ed565b60405180910390fd5b8060025f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setOracle runs the owner check, rejects zero and writes the new oracle into slot 2
  for:
  - action
  - justification
- id: onlyowner
  bytecode: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  has: 5b61155c611822565b73ffffffffffffffffffffffffffffffffffffffff1661157a610875565b73ffffffffffffffffffffffffffffffffffffffff16146115d957
  says: the owner check compares the caller with owner()
  for:
  - action
  - justification
- id: owner
  call: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  fn: owner()(address)
  is: '0x644e5F99124Aff4Fd7Cd6DFB0ff48BAeA9f24F72'
  says: the owner is 0x644e…4f72
  for:
  - action
  - justification
- id: oracle
  call: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  fn: oracle()(address)
  is: '0x644e5F99124Aff4Fd7Cd6DFB0ff48BAeA9f24F72'
  says: the oracle is the same account as the owner
  for:
  - notes
- id: owner-eoa
  code: '0x644e5f99124aff4fd7cd6dfb0ff48baea9f24f72'
  is: empty
  says: the owner and oracle account has no code
  for:
  - action
- id: rounds
  call: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  fn: nextRoundId()(uint256)
  is: '1'
  says: no round has been created
  for:
  - what
- id: locked
  call: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  fn: totalLocked()(uint256)
  is: '0'
  says: nobody has locked an entry fee
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: no1271
  selector: '0x03739464d3ce877b2ba39b2bdc6797098c4eef04'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an oracle with code through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-03739464, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified game contract that pays claims only on a result signed by one stored oracle key
    (slot 2), ECDSA with no ERC-1271 path; the owner (the same EOA) can replace it with setOracle before the key''s
    account moves to real code: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Unused at the
    block but open (anyone can lock() to start a round). Bytecode evidence, a candidate; the refuter agreed. Reader:
    no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show claim compares the ECDSA signer with oracle slot 2; owner()==oracle, a live EOA, and onlyOwner setOracle writes slot 2; nextRoundId 1, totalLocked 0, no ETH"
  claims: "0d8a524f317464e7d8ffad7fba8ec4e1c8920ae716ae7458093136f2830e80da"
related: []
---

## What happens

This game pays a player's claim only with a result signed by one stored oracle key, checked with ECDSA. If that key's account moves to real code, claims fail; an EIP-7702 delegation keeps working. No round has started and it holds no ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0x03739464d3ce877b2ba39b2bdc6797098c4eef04#code) is not verified; its bytecode compares the recovered signer with the stored oracle.

## Reviewer notes

### Mechanism

Bytecode, no verified source. claim(uint256,uint8,bytes) (selector 0x09406344) requires the caller to be the round's player and the claim not taken, then calls an internal check (0x169c) that hashes resultDigest with the Ethereum signed-message prefix, recovers the signer with the standard ECDSA library (STATICCALL to the precompile with all gas), and compares it with storage slot 2, the oracle; a mismatch reverts with 'Game: bad oracle signature'. The batch function 0x8fd4f1d4 loops over claims, and 0x9eb16d5b is a view of the same check. setOracle(address) (0x7adbf973) is onlyOwner (compares the caller with owner()), rejects the zero address and writes slot 2. owner() and oracle() are the same account, 0x644e5f99124aff4fd7cd6dfb0ff48baea9f24f72, which has no code and has sent 25 transactions. Because the owner check is msg.sender, the owner can still call setOracle after its account takes code; only the oracle signatures stop. nextRoundId is 1 and totalLocked 0, so nobody has played yet.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an oracle with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (all remaining gas), so nothing breaks under the change by itself.
- Ruled out: an unset key: slot 2 holds 0x644e5f99124aff4fd7cd6dfb0ff48baea9f24f72, an account without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
