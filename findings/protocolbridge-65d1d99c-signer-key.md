---
id: protocolbridge-65d1d99c-signer-key
format: 2
title: ProtocolBridge pays out its token on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key pays out the bridge's token; no upgrade, so the owner must move funds and redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x65d1d99c75ae49a9d79532930c6412038b6ca88c"
  name: "ProtocolBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x65d1d99c75ae49a9d79532930c6412038b6ca88c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf37fc019a09183080ddd73236d5d8a7632b0a338"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the token out with the owner's failsafe and deploy a bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 286
  has: address src = verifySignature(messageHash, signature);
  says: claim recovers the signature with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 287
  has: 'require(signer == src, " claim: unauthorized");'
  says: the recovered address must be the stored signer
  for:
  - what
  - evidence-1
- id: pay
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 288
  has: tokenSafeTransfer(token,_user,amount);
  says: a signed claim pays the bridge's token to the user and amount signed
  for:
  - what
  - evidence-2
  - justification
- id: fund
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 264
  has: token.transferFrom(msg.sender,address(this),_amount);
  says: the owner funds the bridge with the token it pays out
  for:
  - whose
  - evidence-2
- id: setter
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 313
  has: function setSigner(address _signer)public onlyOwner{
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: failsafe
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 318
  has: function failsafe(address user,uint amount)public onlyOwner{
  says: the owner can move the token out without a signature
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 217
  has: contract ProtocolBridge is Ownable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: userdeposit
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 273
  has: tokenSafeTransferFrom(token,msg.sender,address(this),_amount);
  says: anyone deposits the bridge's token through deposit
  for:
  - whose
  - what
  - evidence-2
- id: held-wizz
  call: '0xf74cc26570a0ac2e251d80ad756f8e496d9c42ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  is: 0
  says: The bridge holds 0 WIZZ at the block
  for:
  - what
  - notes
- id: token-is
  call: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  fn: token()(address)
  is: '0xf74cc26570a0ac2e251d80ad756f8e496d9c42ec'
  says: The bridge's token is the WIZZ token at 0xf74cc265
  for:
  - what
  - notes
- id: unlocked
  call: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  fn: lockStatus()(bool)
  is: false
  says: lockStatus is false at the block, so claim and deposit are live
  for:
  - what
  - notes
- id: islock
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 250
  has: require(lockStatus == false
  says: claim (isLock) works only while lockStatus is false
  for:
  - notes
- id: lockset
  source: '0x65d1d99c75ae49a9d79532930c6412038b6ca88c'
  file: ProtocolBridge.sol
  line: 331
  has: function contractLock(bool _lockStatus) public onlyOwner
  says: the owner can lock and unlock the contract
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA, requires the stored signer and pays the bridge's token (ProtocolBridge.sol:286-288); deposit/addToken fund it; only Ownable, so setSigner stays ECDSA"
  claims: "bec9d816d23dd1681f0c9ac95e4f826ed81f1fb9f040d0dcbbe2ed7d94ca87db"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (ProtocolBridge.sol:279-291) recovers ECDSA (286), requires stored signer (287), pays token (288); lockStatus false and 0 WIZZ held read at block 26600000; no 1626/upgrade path."
  claims: "ad8b23897a3cb6d7c376633480064e39efe1f04b1f7eacea4bb1918d219b3d3f"
related: []
---

## What happens

This bridge pays its token (WIZZ) to a user when one stored signer signs the claim with ECDSA. The path is live (not locked) and the bridge holds 0 WIZZ at the block. A quantum attacker who derives the signer key could drain whatever it later holds.

## Evidence

- [claim](https://etherscan.io/address/0x65d1d99c75ae49a9d79532930c6412038b6ca88c#code) recovers the signature with ECDSA, requires the stored signer, and pays the signed amount.
- Users fund the [bridge](https://etherscan.io/address/0x65d1d99c75ae49a9d79532930c6412038b6ca88c#code) through deposit and the owner through addToken; the owner can take the token back with failsafe.
- The [bridge](https://etherscan.io/address/0x65d1d99c75ae49a9d79532930c6412038b6ca88c#code) has no upgrade; setSigner installs only another ECDSA key.

## Reviewer notes

### Mechanism

claim (ProtocolBridge.sol 279-291, any caller while lockStatus is false) hashes user, amount and time, refuses a hash used before, recovers the signature with ECDSA (286), requires signer (287) and transfers the bridge's token to the user (288). The token is set in the constructor (243) and token() reads WIZZ at the block; lockStatus reads false there, so the path is live; the owner can lock it with contractLock (331). Users fund it through deposit (271-277) and the owner through addToken (262-265); failsafe (318) and setSigner (313) are onlyOwner; the contract inherits only Ownable. At the block it holds 0 WIZZ; failsafe (onlyOwner) can move any amount of that token, deposits included, without a signature. ETH was not read here (the contract can receive it). The fix is a new deployment the owner and the signer move to. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is the owner moving the token out and a new contract.

### Checks

- eth_getCode at block 26,600,000: 4,643 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xf37fc019a09183080ddd73236d5d8a7632b0a338
- Sourcify/Blockscout for 0x65d1d99c75ae49a9d79532930c6412038b6ca88c: verified, name ProtocolBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): whose corrected to mixed (public deposit); MEDIUM kept, confirmed.
