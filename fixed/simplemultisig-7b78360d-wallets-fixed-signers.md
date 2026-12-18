---
id: simplemultisig-7b78360d-wallets-fixed-signers
format: 2
title: SimpleMultiSig 2-of-3 wallet locks once two fixed owners take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless two owners move their accounts to real code; the owners are fixed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b78360df65b279d41b069f014828b747b51bc28'
  name: SimpleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28#code
  copies: 8
  family: 96531cc93dd2ae92116c69c87bc418f0
  upgradeable: 'no'
value:
  usd: 760
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the ETH out with a signed execute before a second owner moves its account to real code.
evidence_level: source
checks:
- id: ctor
  source: '0x7b78360df65b279d41b069f014828b747b51bc28'
  file: SimpleMultiSig.sol
  lines:
  - 31
  - 49
  has: ownersArr = owners_;
  says: the constructor writes the owners and the threshold
  for:
  - justification
  - what
- id: exec
  source: '0x7b78360df65b279d41b069f014828b747b51bc28'
  file: SimpleMultiSig.sol
  line: 52
  has: function execute(
  says: execute is the wallet's only spending function
  for:
  - action
  - evidence-1
- id: len
  source: '0x7b78360df65b279d41b069f014828b747b51bc28'
  file: SimpleMultiSig.sol
  line: 53
  has: require(sigR.length == threshold);
  says: execute requires exactly threshold signatures
  for:
  - what
- id: executor
  source: '0x7b78360df65b279d41b069f014828b747b51bc28'
  file: SimpleMultiSig.sol
  line: 55
  has: require(executor == msg.sender || executor == address(0));
  says: the executor only limits who submits; with zero anyone may
  for:
  - what
- id: recover
  source: '0x7b78360df65b279d41b069f014828b747b51bc28'
  file: SimpleMultiSig.sol
  lines:
  - 63
  - 64
  has: require(recovered > lastAdd && isOwner[recovered]);
  says: each signature is recovered with ecrecover and must be a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: call
  source: '0x7b78360df65b279d41b069f014828b747b51bc28'
  file: SimpleMultiSig.sol
  line: 73
  has: call(gasLimit, destination, value, add(data, 0x20), mload(data), 0, 0)
  says: after the signatures pass, execute sends the value and data the owners signed
  for:
  - action
- id: threshold
  call: '0x7b78360df65b279d41b069f014828b747b51bc28'
  fn: threshold()(uint256)
  is: '2'
  says: two signatures are required
  for:
  - action
  - justification
  - what
- id: owners-len
  storage: '0x7b78360df65b279d41b069f014828b747b51bc28'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the wallet stores three owners
  for:
  - notes
- id: owner0
  call: '0x7b78360df65b279d41b069f014828b747b51bc28'
  fn: ownersArr(uint256)(address)
  args:
  - '0'
  is: '0x5bcc3ca0ed389a70163410ed8fa6e66d06287f25'
  says: owner 1
  for:
  - what
  - whose
- id: owner1
  call: '0x7b78360df65b279d41b069f014828b747b51bc28'
  fn: ownersArr(uint256)(address)
  args:
  - '1'
  is: '0xae161677a4d56719d024b93ec374d6761d546974'
  says: owner 2
  for:
  - what
  - whose
- id: owner2
  call: '0x7b78360df65b279d41b069f014828b747b51bc28'
  fn: ownersArr(uint256)(address)
  args:
  - '2'
  is: '0xb7463f1847558a6bd5053231f16e55bc2e534f8c'
  says: owner 3
  for:
  - what
  - whose
- id: c0
  code: '0x5bcc3ca0ed389a70163410ed8fa6e66d06287f25'
  is: empty
  says: owner 1 holds no code
  for:
  - evidence-2
- id: c1
  code: '0xae161677a4d56719d024b93ec374d6761d546974'
  is: empty
  says: owner 2 holds no code
  for:
  - evidence-2
- id: c2
  code: '0xb7463f1847558a6bd5053231f16e55bc2e534f8c'
  is: empty
  says: owner 3 holds no code
  for:
  - evidence-2
- id: n0
  nonce: '0x5bcc3ca0ed389a70163410ed8fa6e66d06287f25'
  is: 0
  says: owner 1 has never sent a transaction
  for:
  - evidence-2
- id: n1
  nonce: '0xae161677a4d56719d024b93ec374d6761d546974'
  is: 0
  says: owner 2 has never sent a transaction
  for:
  - evidence-2
- id: n2
  nonce: '0xb7463f1847558a6bd5053231f16e55bc2e534f8c'
  is: 0
  says: owner 3 has never sent a transaction
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b78360df65b279d41b069f014828b747b51bc28'
  is: '421110000000000000'
  says: the wallet holds 0.42111 ETH
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7b78360d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SimpleMultiSig (0.421 ETH): 2 of 3 owners fixed at deployment, ECDSA only; the executor field
    only restricts the relayer; no setter. Locks once a second owner takes real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; anyone (or the executor they sign in) sends execute (SimpleMultiSig.sol:52, executor check :55), so a migrated owner sends it itself and its own wallet vouches for its signature first (recovery :63-64); funds leave by call(gasLimit, ...) to a destination the owners sign (:73), no 2,300-gas stipend."
related: []
---

## What happens

This wallet runs a transfer only when 2 of its 3 fixed owners sign it with ECDSA; anyone may submit it. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Two such owners lock the 0.42 ETH it holds for good.

## Evidence

- [execute](https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28#code) recovers each signature with ecrecover and requires a stored owner.
- [The wallet](https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28) holds 0.42111 ETH; none of its three owners holds code or has sent a transaction.

## Reviewer notes

### Mechanism

The constructor (lines 31-49) writes isOwner, ownersArr and threshold; the source marks them immutable state (lines 20-23) and no other function writes them. execute (line 52) requires exactly threshold signatures (line 53), recovers each with ecrecover over the EIP-712 hash (line 63) and requires every recovered address to be a stored owner in increasing order (line 64), then calls the destination (line 73). The executor argument only limits who may submit (line 55); it never replaces a signature. At the block threshold is 2, ownersArr holds three addresses (slot 3 length 3; index 3 reverts), all without code and with nonce 0, and nonce() is 0: the wallet has never executed. An owner with real code recovers to nothing under EIP-8151 and fails line 64.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: a direct path for an owner with code: execute checks no caller beyond the executor filter (line 55), and signatures are always required (lines 53, 62-66).
- Ruled out: an ERC-1271 path: execute only compares recovered addresses with isOwner (line 64).
- Ruled out: a function that replaces owners or threshold: only the constructor writes them (lines 31-49).
- Ruled out: breaks under the change alone: Solidity's ecrecover forwards all remaining gas.
- Ruled out: that this card speaks for every copy: the other addresses running this code have their own owners and balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
