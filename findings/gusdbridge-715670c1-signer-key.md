---
id: gusdbridge-715670c1-signer-key
format: 2
title: "GUSD bridge pays claims on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key claims the tokens held; the owner can send them out first or replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  name: "GusdBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x715670c10af646e841b32bff5f87978f0ab24e65#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x493de36c0a35fb03f039d7535db539302fd03bd5"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the tokens to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  file: "GusdBridge.sol"
  line: 196
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the signature is recovered with plain ecrecover"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  file: "GusdBridge.sol"
  lines: [273, 274]
  has: "require(signer == src, \" claim: unauthorized\");"
  says: "claim requires the recovered address to be the stored signer"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  file: "GusdBridge.sol"
  lines: [301, 302]
  has: "signer = _signer;"
  says: "setSigner, owner only, replaces the stored signer"
  for:
  - evidence-2
- id: "owner"
  call: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  fn: "owner()(address)"
  is: "0x493de36c0a35fb03f039d7535db539302fd03bd5"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "pay"
  source: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  file: "GusdBridge.sol"
  line: 275
  has: "token.transfer(_user,amount);"
  says: "a valid claim transfers the token to the user"
  for:
  - what
- id: "unlocked"
  call: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  fn: "lockStatus()(bool)"
  is: false
  says: "claims are not locked at the block"
  for:
  - what
- id: "failsafe"
  source: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  file: "GusdBridge.sol"
  lines: [306, 308]
  has: "token.transfer(user,amount);"
  says: "failsafe, owner only, transfers tokens without a signature"
  for:
  - justification
  - action
- id: "gusd-held"
  call: "0x056fd409e1d7a124bd7017459dfea2f387b6d5cd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x715670c10af646e841b32bff5f87978f0ab24e65"]
  is: 0
  says: "the bridge holds no GUSD at the block"
  for:
  - what
  - notes
- id: "any-token"
  source: "0x715670c10af646e841b32bff5f87978f0ab24e65"
  file: "GusdBridge.sol"
  line: 266
  has: "function claim(IERC20 token,address _user,uint amount,bytes calldata signature,uint time) public isLock {"
  says: "the caller names the token, and the signed message covers only receiver, amount and time"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires the ecrecover result (196) to be the stored signer (273-274); not locked; holds no GUSD; failsafe and setSigner are the owner's"
  claims: "45d35856cf6f6b14063d5344f49e764d97753ba6ad7344143221fff3dc4bea7a"
related:
- gusdbridge-715670c1-rotate-signer-before-migrating
---

## What happens

This bridge pays tokens to a user who brings a claim signed by one stored key, checked with ECDSA. A quantum attacker who derives that key can claim every token the bridge holds; it holds no GUSD at the block.

## Evidence

- [claim](https://etherscan.io/address/0x715670c10af646e841b32bff5f87978f0ab24e65#code) recovers the signature with ECDSA and requires it to come from the stored signer.
- [setSigner](https://etherscan.io/address/0x715670c10af646e841b32bff5f87978f0ab24e65#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

claim (lines 266-279) hashes receiver, amount and time, refuses a used hash, recovers the signer of the eth-signed hash with ECDSA.recover (line 196, plain ecrecover, reverting on address zero) and requires it to equal the stored signer (line 274), then transfers the token the caller names (line 266) to the user, so a signed claim can pay out any token the bridge holds. Claims are not locked at the block, but it holds no GUSD, and Xatu lists no token it keeps. The stored signer is set in the constructor and replaced by setSigner (lines 301-304, onlyOwner). failsafe (lines 306-310, onlyOwner) transfers any token without a signature. Rated MEDIUM (exposure rubric, step 3): the owner can move the tokens to a new contract.

### Checks

- eth_getCode at block 26,700,000: 4,530 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x493de36c0a35fb03f039d7535db539302fd03bd5
- Sourcify for 0x715670c10af646e841b32bff5f87978f0ab24e65: verified, name GusdBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the GUSD balance read and the caller-named token noted.
