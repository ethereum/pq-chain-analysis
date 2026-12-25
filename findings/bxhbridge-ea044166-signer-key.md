---
id: bxhbridge-ea044166-signer-key
format: 2
title: "Bridge deposit needs one fixed key's forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "Forging it only changes the caller's own deposit; the owner moves the funds without a signature."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  name: "BXHBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea04416618af190ee006f9692558a1ed5f7b3bbe#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a bridge that checks its deposit terms with a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  line: 1585
  has: "require(ecrecover(digest, v, r, s) == cSigner, \"BXHBridge: Invalid signer\");"
  says: "lock accepts only a signature that recovers to cSigner"
  for: [evidence-1, what, justification, action, notes]
- id: "immutable"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  line: 1568
  has: "address public immutable cSigner;"
  says: "the signer is an immutable, fixed at deployment"
  for: [evidence-1, what, justification, notes]
- id: "ctor"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  lines: [1574, 1576]
  has: "cSigner = _signer;"
  says: "the constructor is where the signer is set"
  for: [evidence-1, what, justification, notes]
- id: "pull"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  line: 1591
  has: "TransferHelper.safeTransferFrom(_tokenAddr,msg.sender,address(this), _tokenAmount);"
  says: "lock pulls the caller's own tokens into the bridge"
  for: [what, whose, notes]
- id: "withdraw"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  lines: [1643, 1645]
  has: "function withdrawEmergency(address tokenaddress,address to) public onlyOwner{"
  says: "the owner sends any token's whole balance out without a signature"
  for: [evidence-2, what, notes]
- id: "pay"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  lines: [1602, 1607]
  has: "function pay(address _tokenAddr, address _toAddr, uint256 _amount) public onlyGovernor {"
  says: "governors or the owner pay tokens out without a signature"
  for: [evidence-2, notes]
- id: "owner"
  call: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  fn: "owner()(address)"
  is: "0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a"
  says: "the owner at the block"
  for: [evidence-2, what, notes]
- id: "signer"
  call: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  fn: "cSigner()(address)"
  is: "0x6132485fc632217019d3fec697f96f5ca54bd860"
  says: "the signer key the bridge checks"
  for: [what, notes]
- id: "who-sends"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  line: 1589
  has: "require(ERC20(_tokenAddr).balanceOf(msg.sender) >= _tokenAmount,\"Not Enough token Balance\");"
  says: "lock acts for its sender: the user sends it with the signature"
  for: [what, notes]
- id: "owner-out"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  lines: [1643, 1645]
  has: "function withdrawEmergency(address tokenaddress,address to) public onlyOwner{"
  says: "the owner moves any token out by a direct call"
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge deposit needs one fixed key's forgeable ECDSA signature."
  claims: "81f7df66f3bf21b983ce292271be5d8d2c7e78aef2087c7c849615fcddd102e2"
related:
- bxhbridge-ea044166-fixed-signer
---

## What happens

This bridge takes a user's own tokens in lock on terms that one fixed key signed with ECDSA. A quantum attacker who derives that key can sign the terms of its own deposits. The tokens held here leave only by the owner's or a governor's own call.

## Evidence

- [lock](https://etherscan.io/address/0xea04416618af190ee006f9692558a1ed5f7b3bbe#code) requires the recovered address to equal cSigner, an immutable set in the constructor.
- The [owner](https://etherscan.io/address/0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a) can move any token out with withdrawEmergency, and governors with pay, without a signature.

## Reviewer notes

### Mechanism

lock (BXHBridge.sol 1578-1595) requires ecrecover of an EIP-712 digest over the token, chain, recipient, amount and gas amount to equal cSigner (1585), an immutable, and pulls the tokens from the caller. pay (governors) and withdrawEmergency (the owner) move tokens out by a direct call. The signed path is live: the immutable signer is set and lock is open to any account. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 10,969 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a
- Sourcify for 0xea04416618af190ee006f9692558a1ed5f7b3bbe: verified, name BXHBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: tokens leaving on a signature: pay and withdrawEmergency check the caller.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
