---
id: sale-2af0f9b7-rotate-signer-before-migrating
format: 2
title: BlockchainCuties sale refuses signed bids if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  name: Sale
  code: verified
  code_url: https://etherscan.io/address/0x2af0f9b7d975d11507deba15405c846c5f1fb152#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer account moves to real code.
evidence_level: source
checks:
- id: title
  source: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  file: Sale.sol
  line: 216
  has: /// @title BlockchainCuties Presale
  says: the verified source names the contract the BlockchainCuties presale
  for:
  - what
- id: bidreq
  source: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  file: Sale.sol
  line: 535
  has: require(isValidSignature(rate, expireAt, _v, _r, _s));
  says: bid requires a valid signature of the rate
  for:
  - evidence-1
  - what
- id: compare
  source: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  file: Sale.sol
  line: 551
  has: return getSigner(rate, expireAt, _v, _r, _s) == signerAddress;
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  file: Sale.sol
  line: 557
  has: return ecrecover(msgHash, _v, _r, _s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  file: Sale.sol
  lines:
  - 545
  - 547
  has: function setSigner(address _newSigner) public onlyOwner
  says: an owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  file: Sale.sol
  lines:
  - 146
  - 149
  has: function unpause() onlyOwner whenPaused public
  says: an owner can lift the pause
  for:
  - evidence-2
  - what
- id: owner
  call: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  fn: isOwner(address)(bool)
  args:
  - '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  is: true
  says: the deployer 0x45f2...8d67 is an owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67'
  is: 616
  says: the owner key has sent 616 transactions
  for:
  - notes
- id: paused
  call: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  fn: paused()(bool)
  is: true
  says: the sale is paused at the block
  for:
  - evidence-3
  - what
- id: pausetx
  tx: '0x5a4ee5966a8dbf00ecd85381bf1fc1248193202fca4c373d491af8cbd3a38a2d'
  to: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  ok: true
  says: the transaction that paused the sale succeeded
  for:
  - evidence-3
- id: signer
  call: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  fn: signerAddress()(address)
  is: '0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8'
  is: empty
  says: the signer account has no code today, so its signatures still count
  for:
  - what
- id: lot2
  call: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  fn: getLot(uint32)(uint256,uint256,uint256,uint256)
  args:
  - 2
  is:
  - 850000
  - 0
  - 1585612800
  - 0
  says: lot 2 is a signed-rate lot that expired in 2020
  for:
  - notes
- id: lot30
  call: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  fn: getLot(uint32)(uint256,uint256,uint256,uint256)
  args:
  - 30
  is:
  - 35000
  - 92
  - 1564531200
  - 0
  says: lot 30 is a signed-rate lot that expired in 2019
  for:
  - notes
- id: reopen
  source: '0x2af0f9b7d975d11507deba15405c846c5f1fb152'
  file: Sale.sol
  line: 293
  has: function setExpireTime(uint32 lotId, uint32 expireTime) external onlyOperator
  says: an operator or owner can extend a lot's expiry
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
- who: r-2af0f9b7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: BlockchainCuties Sale signed bids pass only when ecrecover returns signerAddress
    (Sale.sol 535-557); live owner can setSigner and unpause; paused and lots expired but operators can reopen.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "4977f0ffe9138fe5c814fd05f5ae9d564b18d5037eda55d00c56e6c0d8f08446"
related: []
---

## What happens

This BlockchainCuties sale takes signed bids only if ecrecover returns its stored signer. It is paused; its owner, an account without code, can unpause it. If the signer account takes real code, signed bids fail until the owner sets a new signer; an EIP-7702 delegation still works.

## Evidence

- [bid](https://etherscan.io/address/0x2af0f9b7d975d11507deba15405c846c5f1fb152#code) requires that ecrecover of the signed rate returns the stored signerAddress.
- The [owner](https://etherscan.io/address/0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67) can replace the signer with setSigner and lift the pause.
- The owner [paused](https://etherscan.io/tx/0x5a4ee5966a8dbf00ecd85381bf1fc1248193202fca4c373d491af8cbd3a38a2d) the sale, and it stays paused.

## Reviewer notes

### Mechanism

bid (lines 530-543) requires lotKind RATE_SIGN, then isValidSignature (line 551), which compares getSigner's ecrecover of keccak256(abi.encode(rate, expireAt)) (lines 554-558) with signerAddress, then requires expireAt not passed and enough ETH, and calls _bid. _bid (lines 451-476) is whenNotPaused and requires the lot to be available (leftCount above 0 and expireTime not passed). setSigner (lines 545-547) is onlyOwner; owners are a mapping set in the constructor and by addOwner. unpause (lines 146-149) is onlyOwner. Operators can reset a lot's count and expiry (setLot, setExpireTime). At the block: paused is true; signerAddress is 0x04ff...48e8, an account without code that has sent no transaction; the deployer 0x45f2...8d67 is an owner (isOwner true), an account without code with nonce 616. Lots 2 to 15 read at the block have expireTime 1585612800 (2020) and lot 30 1564531200 (2019), so the sale is dormant: an owner and an operator could restart it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature compares the ecrecover result only (lines 549-558).
- Ruled out: a path closed for good: the pause and the lot expiry are both reopenable by the owner (unpause, line 146) and operators (setExpireTime, line 293), and the owner is an account without code that has sent transactions.
- Ruled out: a direct path: bidNative (lines 521-528) sells NATIVE lots without a signature, but RATE_SIGN lots need the signature; bidWithPlugin is for operators only.
- Ruled out: a signature another party holds and acts on later: the signed rate is used in the same bid call, so the signer can reissue rates and this is a notice.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas forwarded (line 557).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
