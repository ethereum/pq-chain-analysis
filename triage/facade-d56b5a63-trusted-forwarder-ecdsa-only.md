---
id: facade-d56b5a63-trusted-forwarder-ecdsa-only
format: 2
title: A forged relayed request can spend an option buyer's approved tokens
status: candidate
severity: HIGH
justification: Its forwarder is fixed and accepts ECDSA only, and the contract cannot change, so approvals stay exposed.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  name: "Facade"
  project: hegic
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd56b5a63dac64990e7eccd046ec7119e38e422dc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf15968a096fc8f47650001585d23bee819b5affb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Ask users to revoke their token approvals to this contract; its forwarder cannot be changed and accepts only ECDSA.
evidence_level: source
primitive: ecrecover
checks:
- id: project
  source: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  file: contracts/Facade/Facade.sol
  line: 27
  has: "Hegic Protocol V8888 Facade Contract"
  says: the verified source names the team
  for: [project]
- id: forwarder-set
  call: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  fn: _trustedForwarder()(address)
  is: "0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca"
  says: the trusted forwarder at the block is the GSN forwarder
  for: [what, evidence-1, notes]
- id: forwarder-constructor
  source: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  file: contracts/Facade/Facade.sol
  line: 50
  has: "_trustedForwarder = trustedForwarder;"
  says: the forwarder is written in the constructor, the only place the verified source writes it
  for: [what, justification, action, notes]
- id: no-setter
  selector: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  fn: setTrustedForwarder(address)
  absent: true
  says: the code has no forwarder setter
  for: [justification, action]
- id: no-upgrade
  selector: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [justification, evidence-3]
- id: no-proxy
  storage: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, evidence-3]
- id: msgsender
  source: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  file: contracts/Facade/Facade.sol
  lines: [226, 228]
  has: "isTrustedForwarder(signer)"
  says: a call from the forwarder is treated as coming from the address in its last 20 bytes
  for: [what, evidence-1, notes]
- id: buyer
  source: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  file: contracts/Facade/Facade.sol
  line: 148
  has: "address buyer = _msgSender();"
  says: createOption takes the relayed sender as the buyer
  for: [what, evidence-2, notes]
- id: pull
  source: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  file: contracts/Facade/Facade.sol
  line: 156
  has: "paymentToken.safeTransferFrom(buyer, address(this), optionPrice);"
  says: the premium is pulled from the buyer's approval
  for: [what, evidence-2, notes]
- id: pool-param
  source: "0xd56b5a63dac64990e7eccd046ec7119e38e422dc"
  file: contracts/Facade/Facade.sol
  lines: [140, 146]
  has: "uint256 acceptablePrice"
  says: the pool, size, strike, payment path and price limit are all parameters of the call
  for: [what, notes]
- id: forwarder-code
  code: "0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca"
  is: contract
  says: the forwarder has code at the block
  for: [notes]
- id: fwd-recover
  source: "0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca"
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 139
  has: 'require(digest.recover(sig) == req.from, "FWD: signature mismatch");'
  says: the forwarder accepts a request only when the ECDSA signer is req.from, with no ERC-1271 or code check
  for: [what, evidence-1, justification]
- id: fwd-append
  source: "0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca"
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 67
  has: "abi.encodePacked(req.data, req.from)"
  says: the forwarder appends the signer as the sender
  for: [notes]
sources:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related:
- forwarder-aa3e82b4-signed-shortcut-lost
- dssvestmintable-fc0465c1-trusted-forwarder-ecdsa-only
---

## What happens

This Hegic options contract buys an option for whoever sends the call, and treats requests from its fixed relay forwarder as sent by the signer. The forwarder accepts ECDSA only. A forged signature makes a user buy an option the forger picks, paid from that user's token approval.

## Evidence

- [The forwarder](https://etherscan.io/address/0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca#code) accepts a request only when the ECDSA signer is the named sender, and the Facade trusts it as that sender.
- [createOption](https://etherscan.io/address/0xd56b5a63dac64990e7eccd046ec7119e38e422dc#code) takes the relayed sender as buyer and pulls the premium from the buyer's approval.
- The [contract](https://etherscan.io/address/0xd56b5a63dac64990e7eccd046ec7119e38e422dc) is not a proxy and has no upgrade function.

## Reviewer notes

### Mechanism

A relayer calls execute on the GSN forwarder, which requires the ECDSA signer to equal req.from (Forwarder.sol line 139) and appends req.from to the call (line 67). The Facade's _msgSender (lines 224-231) returns those last 20 bytes when the caller is _trustedForwarder. createOption (lines 140-175) sets buyer to _msgSender (line 148), computes the premium from the pool and swap path given in the call, requires it to be at most acceptablePrice, also given in the call (line 152), and pulls it from the buyer with safeTransferFrom (line 156) before calling pool.sellOption. A forged request therefore spends a user's approved tokens, up to the approval, on an option whose pool, size, strike and price limit the forger chooses. The forwarder has no code check, so a user who migrates the account keeps the old key valid here.

### Checks

- Block 26,650,000: code 7,044 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector; owner() 0xf159…affb. Ownable is inherited but no function uses onlyOwner, so the owner can change nothing.
- _trustedForwarder() is the GSN forwarder 0xaa3e…50ca, which has 4,471 bytes of code. The verified source writes _trustedForwarder only in the constructor (line 50); no setter selector.
- Guards on the path: the forwarder's per-sender nonce, validUntil, and registered domain and type hash, which anyone can register (Forwarder.sol lines 88-99). The Facade has no pause, cap or allowlist on createOption. The path is live at the block for any user who still holds an approval to the Facade.
- Value: $0 held at the block. What a forged request spends is users' approvals to the Facade, not read here.
- The verified file is identical to hegic/Hegic-v8888 at 29438dbe350ffd506ff23c73ee14110239b3ca1c, contracts/Facade/Facade.sol.
- Rating: users' own funds stay forgeable after they migrate, and nobody can change the verification (fixed forwarder with no admin, no proxy, no owner function): HIGH, step 3.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: filed for #3368, HIGH (exposure rubric, step 3).

### Questions

- Which users still hold token approvals to the Facade, and how much? This needs Approval logs naming the Facade as spender; it decides value.basis escrow and whether anyone is exposed today.
