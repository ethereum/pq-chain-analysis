---
id: accesscontrolledoffchainaggregator-06812a20-rotate-signer-before-migrating
format: 2
title: Report signers sit in a set that the owner function replaces
status: candidate
severity: INFORMATIONAL
justification: Signers are stored addresses checked after ecrecover; setConfig, an onlyOwner function, replaces
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06812a2035bda4707107539725902e065622cee7'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0x06812a2035bda4707107539725902e065622cee7#code
  copies: 44
  family: 7d8c3c68a82dee814db34bb98c564903
  upgradeable: 'no'
  admin: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: transmit-fn
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/OffchainAggregator.sol
  line: 535
  has: function transmit(
  says: transmit is declared at this line
  for:
  - evidence-1
  - what
- id: ecrecover-line
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/OffchainAggregator.sol
  line: 625
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: transmit recovers each signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role-line
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/OffchainAggregator.sol
  line: 627
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: lookup-line
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/OffchainAggregator.sol
  line: 626
  has: o = s_oracles[signer];
  says: the recovered address is looked up in the oracle mapping
  for:
  - what
- id: setconfig-fn
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/OffchainAggregator.sol
  line: 161
  has: function setConfig(
  says: setConfig is declared at this line
  for:
  - justification
  - what
- id: setconfig-owner
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/OffchainAggregator.sol
  line: 170
  has: onlyOwner()
  says: setConfig carries the onlyOwner modifier
  for:
  - justification
  - what
- id: setconfig-role
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/OffchainAggregator.sol
  line: 188
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig gives each new signer the signer role
  for:
  - what
- id: owner-guard
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/Owned.sol
  line: 58
  has: require(msg.sender == owner, "Only callable by owner");
  says: onlyOwner requires the caller to be owner
  for:
  - notes
- id: owner-read
  call: '0x06812a2035bda4707107539725902e065622cee7'
  fn: owner()(address)
  is: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  says: owner() reads this address
  for:
  - notes
- id: owner-code
  code: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  is: contract
  says: the owner account has code
  for:
  - notes
- id: logs
  logs: '0x06812a2035bda4707107539725902e065622cee7'
  topic: '0x25d719d88a4512dd76c7442b910a83360845505894eb444ef299409e180f8fb9'
  from: 17893169
  to: 17893169
  has: '0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004'
  says: the ConfigSet log of block 17,893,169 lists the addresses 1 to 4 one after the other as signers
  for:
  - what
- id: latest-config
  call: '0x06812a2035bda4707107539725902e065622cee7'
  fn: latestConfigDetails()(uint32,uint32,bytes16)
  is:
  - 5
  - 17893169
  - '0x777a203fb1f36f09dcfe8008120df915'
  says: the latest config was set in block 17,893,169
  for:
  - what
- id: transmitters
  call: '0x06812a2035bda4707107539725902e065622cee7'
  fn: transmitters()(address[])
  is:
  - '0x0000000000000000000000000000000000000005'
  - '0x0000000000000000000000000000000000000006'
  - '0x0000000000000000000000000000000000000007'
  - '0x0000000000000000000000000000000000000008'
  says: transmitters() reads the addresses 5 to 8
  for:
  - notes
- id: signer1-code
  code: '0x0000000000000000000000000000000000000001'
  is: empty
  says: address 1 has no code
  for:
  - what
- id: signer1-nonce
  nonce: '0x0000000000000000000000000000000000000001'
  is: 0
  says: address 1 has sent no transaction
  for:
  - what
- id: signer2-code
  code: '0x0000000000000000000000000000000000000002'
  is: empty
  says: address 2 has no code
  for:
  - what
- id: signer2-nonce
  nonce: '0x0000000000000000000000000000000000000002'
  is: 0
  says: address 2 has sent no transaction
  for:
  - what
- id: signer3-code
  code: '0x0000000000000000000000000000000000000003'
  is: empty
  says: address 3 has no code
  for:
  - what
- id: signer3-nonce
  nonce: '0x0000000000000000000000000000000000000003'
  is: 0
  says: address 3 has sent no transaction
  for:
  - what
- id: signer4-code
  code: '0x0000000000000000000000000000000000000004'
  is: empty
  says: address 4 has no code
  for:
  - what
- id: signer4-nonce
  nonce: '0x0000000000000000000000000000000000000004'
  is: 0
  says: address 4 has sent no transaction
  for:
  - what
- id: ts-fn
  source: '0x06812a2035bda4707107539725902e065622cee7'
  file: contracts/ocr/OffchainAggregator.sol
  line: 693
  has: function latestTimestamp(
  says: latestTimestamp is declared at this line
  for:
  - what
- id: ts
  call: '0x06812a2035bda4707107539725902e065622cee7'
  fn: latestTimestamp()(int256)
  is: 1691657915
  says: latestTimestamp() reads 1691657915
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x06812a20, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: remark (wording): the signers read as placeholder addresses 1-4 and the last report is from Aug
    2023; owner can setConfig; remark: action is empty'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signers are stored addresses checked after ecrecover; setConfig, an onlyOwner
    function, replaces them. (candidate); the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: remark (wording): the signers read as placeholder addresses 1-4 and the last report is from
    Aug 2023; owner can setConfig; remark: action is empty.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transmit (OffchainAggregator.sol:625-627) ecrecovers then requires the signer role; setConfig (161,170) is onlyOwner; signers read as addresses 1-4 with no code or nonce."
  claims: "536b2e9233c768e34c9d76425cc003e24c74de04eb87346a66d0c931a3d32b13"
related: []
---

## What happens

transmit recovers each signature with ecrecover and requires the signer role. The signers read as addresses 1 to 4 with no code and no transactions. latestTimestamp() reads 1691657915. setConfig replaces the signer set; it has onlyOwner.

## Evidence

- [transmit](https://etherscan.io/address/0x06812a2035bda4707107539725902e065622cee7#code) recovers each signature with ecrecover and requires the signer role.

## Reviewer notes

### Mechanism

ecrecover-line and lookup-line recover the address and look it up; role-line requires the signer role. setconfig-role gives that role to the signers passed to setConfig, guarded by setconfig-owner and owner-guard. logs and latest-config show the current signers; the signer checks show their code and nonce.

### Checks

- Header facts: this address alone, at block 26,438,999; 44 addresses run this code.
- Ruled out: owner-read and owner-code: the owner account has code; how it reaches setConfig is not read.

### Questions

- owner() is an account with code; the way it calls setConfig is not read here.
- The keys behind the addresses 1 to 4 are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
