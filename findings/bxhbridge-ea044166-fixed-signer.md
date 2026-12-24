---
id: bxhbridge-ea044166-fixed-signer
format: 2
title: Bridge deposits stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the lock and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  name: BXHBridge
  code: verified
  code_url: https://etherscan.io/address/0xea04416618af190ee006f9692558a1ed5f7b3bbe#code
  copies: 2
  family: 9efac0596a872216cb222f1c8abfc0a9
  admin: '0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new bridge with another signer and move users to it before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  file: BXHBridge.sol
  line: 1585
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "BXHBridge: Invalid signer");'
  says: lock accepts only a signature that recovers to cSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  file: BXHBridge.sol
  line: 1568
  has: address public immutable cSigner;
  says: the signer is an immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  file: BXHBridge.sol
  lines:
  - 1574
  - 1576
  has: cSigner = _signer;
  says: the constructor is where the signer is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  file: BXHBridge.sol
  line: 1591
  has: TransferHelper.safeTransferFrom(_tokenAddr,msg.sender,address(this), _tokenAmount);
  says: lock pulls the caller's own tokens into the bridge
  for:
  - what
  - whose
- id: withdraw
  source: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  file: BXHBridge.sol
  lines:
  - 1643
  - 1645
  has: function withdrawEmergency(address tokenaddress,address to) public onlyOwner{
  says: the owner sends any token's whole balance out without a signature
  for:
  - evidence-2
  - what
- id: pay
  source: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  file: BXHBridge.sol
  lines:
  - 1602
  - 1607
  has: function pay(address _tokenAddr, address _toAddr, uint256 _amount) public onlyGovernor {
  says: governors or the owner pay tokens out without a signature
  for:
  - evidence-2
- id: owner
  call: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  fn: owner()(address)
  is: '0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a'
  is: 18
  says: the owner account has sent 18 transactions, so it is live
  for:
  - evidence-2
- id: signer
  call: '0xea04416618af190ee006f9692558a1ed5f7b3bbe'
  fn: cSigner()(address)
  is: '0x6132485fc632217019d3fec697f96f5ca54bd860'
  says: the signer key the bridge checks
  for:
  - what
- id: signercode
  code: '0x6132485fc632217019d3fec697f96f5ca54bd860'
  is: empty
  says: the signer's account has no code today, so its signatures still count
  for:
  - what
- id: "who-sends"
  source: "0xea04416618af190ee006f9692558a1ed5f7b3bbe"
  file: "BXHBridge.sol"
  line: 1589
  has: "require(ERC20(_tokenAddr).balanceOf(msg.sender) >= _tokenAmount,\"Not Enough token Balance\");"
  says: "lock acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-ea044166, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: lock needs the immutable cSigner; the bridge holds nothing and the owner moves
    funds out without a signature.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lock requires recovery to the immutable cSigner (line 1585); no ERC-1271; owner moves held tokens without a signature; holds $0"
  claims: "4dd14b052c6659b9ee6f827ebab6060bbceb24b60cbf4e6d5497f1c89712c13f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users hold the key's signature and lose the lock; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "44447e6f5f248780ba3f2ba3be025c7b0ba29ba5a376943415a89363e5187399"
related: []
---

## What happens

This bridge takes users' tokens through lock only with an ECDSA signature from one signer key fixed at deployment. If that key's account takes real code, every new lock fails. Users cannot make it vouch; a 7702 delegation still works. The owner can still move held tokens out without a signature.

## Evidence

- [lock](https://etherscan.io/address/0xea04416618af190ee006f9692558a1ed5f7b3bbe#code) requires the recovered address to equal cSigner, an immutable set in the constructor.
- The [owner](https://etherscan.io/address/0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a) can move any token out with withdrawEmergency, and governors with pay, without a signature.

## Reviewer notes

### Mechanism

lock (BXHBridge.sol, lines 1578-1595) builds an EIP-712 digest of token, destination chain, recipient, amount and gas amount, wraps it in the eth_sign prefix, and requires ecrecover of it to equal cSigner (line 1585); it then pulls the tokens from msg.sender (line 1591) and emits LockRequest. cSigner is declared immutable (line 1568) and set only in the constructor (lines 1574-1576); no function writes it. At block 26,438,999 cSigner is 0x6132485fc632217019d3fec697f96f5ca54bd860, an account with no code and nonce 0. Held tokens leave through pay (governors or owner, capped by maxPays, lines 1602-1607) and withdrawEmergency / withdrawEmergencyNative (owner, lines 1643-1649), none of which checks a signature. The owner 0xbe7c...5d3a is an account without code that has sent 18 transactions; one governor is registered. Amended text: users send the key's signature and lose the lock when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter for the signer: cSigner is immutable (line 1568) and assigned only in the constructor (lines 1574-1576).
- Ruled out: an ERC-1271 or code-size path: lock compares ecrecover's result with cSigner directly (line 1585), nothing else.
- Ruled out: a fixed gas amount: the built-in ecrecover forwards all available gas, so nothing breaks with nobody migrating.
- Ruled out: a pause closing the path: lock has no whenNotPaused, no function exposes _pause, and paused() is false.
- Ruled out: a direct path without the signature: lock is the only deposit function, and it always checks the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
