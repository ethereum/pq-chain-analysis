---
id: goatoft-5d7909f9-dvn-mint
format: 2
title: "Forged bridge messages mint GOATED without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5d7909f951436d4e6974d841316057df3a622962"
  name: "GoatOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d7909f951436d4e6974d841316057df3a622962#code
  proxy_of: "0x6227907d94ebe5e9710218ddd07d303c9195a919"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0b9a9ac2f546aa2c328f7ccdc8fd7518945d2f5d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x6227907d94ebe5e9710218ddd07d303c9195a919"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x5d7909f951436d4e6974d841316057df3a622962"
  fn: "symbol()(string)"
  is: "GOATED"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x5d7909f951436d4e6974d841316057df3a622962"
  fn: "totalSupply()(uint256)"
  is: 13991275823375000000000000
  says: "the supply here is 13,991,275 GOATED"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x5d7909f951436d4e6974d841316057df3a622962"
  fn: "peers(uint32)(bytes32)"
  args: [30361]
  is: "0x0000000000000000000000005d7909f951436d4e6974d841316057df3a622962"
  says: "a sender is set for Goat, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5d7909f951436d4e6974d841316057df3a622962", 30361]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Goat counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005d7909f951436d4e6974d841316057df3a6229620000000000000000000000000000000000000000000000000000000000007699"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000002c4679e3c6aa4fa64b07b50aab635508f9298e2d000000000000000000000000812ed64482f9080a6174b86042214c211cfc7c410000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Goat counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x5d7909f951436d4e6974d841316057df3a622962"]
  is: "0x01663c7f4bd52da2c00ea6fbb55a004b2aa3a43d"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005d7909f951436d4e6974d841316057df3a622962000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076990000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000002c4679e3c6aa4fa64b07b50aab635508f9298e2d000000000000000000000000812ed64482f9080a6174b86042214c211cfc7c410000000000000000000000000000000000000000000000000000000000000000"
  from: "0x01663c7f4bd52da2c00ea6fbb55a004b2aa3a43d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005d7909f951436d4e6974d841316057df3a622962000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076990000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000002c4679e3c6aa4fa64b07b50aab635508f9298e2d000000000000000000000000812ed64482f9080a6174b86042214c211cfc7c410000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x01663c7f4bd52da2c00ea6fbb55a004b2aa3a43d"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x01663c7f4bd52da2c00ea6fbb55a004b2aa3a43d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [notes]
- id: "owner"
  call: "0x5d7909f951436d4e6974d841316057df3a622962"
  fn: "owner()(address)"
  is: "0x01663c7f4bd52da2c00ea6fbb55a004b2aa3a43d"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "dvn-rule"
  source: "0x2c4679e3c6aa4fa64b07b50aab635508f9298e2d"
  file: "OpenDVN.sol"
  line: 113
  has: "if (!verifiers[msg.sender]) revert WorkerErrors.UnauthorizedVerifier(msg.sender);"
  says: "an OpenDVN takes a verification from any account its owner allowed, by a plain transaction"
  for: [what, evidence-2, notes]
- id: "dvn-2c4679e3-allowed"
  call: "0x2c4679e3c6aa4fa64b07b50aab635508f9298e2d"
  fn: "verifiers(address)(bool)"
  args: ["0xabee8d6b729b60ae0a639456b9cd2e3e28975c63"]
  is: true
  says: "the first verifier takes a verification from this account"
  for: [what, evidence-2, notes]
- id: "dvn-812ed644-allowed"
  call: "0x812ed64482f9080a6174b86042214c211cfc7c41"
  fn: "verifiers(address)(bool)"
  args: ["0x4987a03d2663f6d49244ff19db31a7b690f2107f"]
  is: true
  says: "the second verifier takes a verification from this account"
  for: [what, evidence-2, notes]
- id: "verifier-key-1"
  code: "0xabee8d6b729b60ae0a639456b9cd2e3e28975c63"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "verifier-sent-1"
  nonce: "0xabee8d6b729b60ae0a639456b9cd2e3e28975c63"
  min: 11
  says: "it has sent transactions, so its public key is on chain"
  for: [notes]
- id: "verifier-key-2"
  code: "0x4987a03d2663f6d49244ff19db31a7b690f2107f"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "verifier-sent-2"
  nonce: "0x4987a03d2663f6d49244ff19db31a7b690f2107f"
  min: 10
  says: "it has sent transactions, so its public key is on chain"
  for: [notes]
- id: "dvn-owner-1"
  call: "0x2c4679e3c6aa4fa64b07b50aab635508f9298e2d"
  fn: "owner()(address)"
  is: "0x01663c7f4bd52da2c00ea6fbb55a004b2aa3a43d"
  says: "the first verifier's owner is the token's own Safe"
  for: [notes]
- id: "dvn-owner-2"
  call: "0x812ed64482f9080a6174b86042214c211cfc7c41"
  fn: "owner()(address)"
  is: "0x01663c7f4bd52da2c00ea6fbb55a004b2aa3a43d"
  says: "so is the second's"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f6487c7d7d29ed779818a080bcee8cf7670aeefb/message-minters-below-10/run-goated.txt"
  says: "the run on a fork: minted acting as the two allowed accounts, and refused with one of them, or a stranger"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f6487c7d7d29ed779818a080bcee8cf7670aeefb/message-minters-below-10/MintersBelow7.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of GOATED: it mints GOATED when a message from Goat says so. The message counts once two verifiers accept it, and each takes that from one allowed account with an ECDSA key. A quantum attacker who recovers those two keys mints GOATED at will.

## Evidence

- [Its code](https://etherscan.io/address/0x6227907d94ebe5e9710218ddd07d303c9195a919#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Goat through once two verifiers accept it; [each](https://etherscan.io/address/0x2c4679e3c6aa4fa64b07b50aab635508f9298e2d#code) takes that from one allowed account.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/f6487c7d7d29ed779818a080bcee8cf7670aeefb/message-minters-below-10/run-goated.txt), acting as the two allowed accounts mints 13,991,275 GOATED, the whole supply here again; with one of them, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. The route's two verifiers are OpenDVN contracts, not LayerZero's signer-set DVNs: each calls the library for any account its owner allowed (OpenDVN.sol line 113). One account is allowed on each, 0xabee8d6b and 0x4987a03d, both plain keys that have sent transactions.

A sender is set for one chain, Goat. Who can change it: 0x01663c7f, a Safe that needs 3 of 5 owners, sets the verifiers, and it also owns both OpenDVN contracts, so it can replace the allowed accounts.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 1,663 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x6227907d94ebe5e9710218ddd07d303c9195a919
- EIP-1967 admin slot at block 26,740,000: 0x0b9a9ac2f546aa2c328f7ccdc8fd7518945d2f5d
- Sourcify for 0x5d7909f951436d4e6974d841316057df3a622962: verified, name UpgradeableProxy
- Sourcify for 0x6227907d94ebe5e9710218ddd07d303c9195a919: verified, name GoatOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
