---
id: bridgeethethereum-531c4ad1-rotate-signer-before-migrating
format: 2
title: Bridge signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the owner can replace the stored signer with setSigner.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  name: BridgeEthEthereum
  code: verified
  code_url: https://etherscan.io/address/0x531c4ad144a776952fa8cb9bc1784b81778a8894#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6278a5a4e6ca72c502a307d8752f8648c5095232'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: contract BridgeEthEthereum is BridgeEth {
  says: the contract's declaration line
  line: 2373
  for:
  - name
- id: fwd-fn
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: _verifyForwardSignature(
  says: forward, in its whole body, passes the stored signer variable and the v, r, s arguments to the function
    that checks the signature
  lines:
  - 2313
  - 2350
  for:
  - evidence-1
  - what
- id: fwd-hdr
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: function forward(
  says: the signed function's header
  line: 2313
  for:
  - what
- id: fwd-arg
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: _bridgeSigner,
  says: forward passes the stored signer variable as the account the signature is checked against
  line: 2336
  for:
  - what
- id: verify-fn
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: address _signer = ECDSA.recover(hash, v, r, s);
  says: the whole signature-check function recovers the address with ECDSA and compares it with its from argument
  lines:
  - 2272
  - 2301
  for:
  - what
- id: cmp
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: if (_signer != from) {
  says: the recovered address is compared with the account the signature is checked against
  line: 2298
  for:
  - evidence-1
  - what
- id: setter
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner is guarded by onlyOwner
  line: 2080
  for:
  - evidence-1
  - justification
  - what
- id: setter-body
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: _bridgeSigner = _signer;
  says: setSigner writes the stored signer variable
  line: 2081
  for:
  - what
- id: owner-chk
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: if (owner() != _msgSender()) {
  says: the onlyOwner guard compares the caller with owner()
  line: 1740
  for:
  - what
- id: signer-getter
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: function signer() external view returns (address) {
  says: the getter that returns the stored signer
  line: 2084
  for:
  - notes
- id: signer
  call: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  fn: signer()(address)
  is: '0x6278b07059f7688a944742e6bd1fbc8e2cd35ae8'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x6278b07059f7688a944742e6bd1fbc8e2cd35ae8'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x6278b07059f7688a944742e6bd1fbc8e2cd35ae8'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: owner
  call: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  fn: owner()(address)
  is: '0x6278a5a4e6ca72c502a307d8752f8648c5095232'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-code
  code: '0x6278a5a4e6ca72c502a307d8752f8648c5095232'
  is: empty
  says: the owner has no code
  for:
  - what
- id: rotate-guard
  call: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  fn: setSigner(address)
  args:
  - '0x6278b07059f7688a944742e6bd1fbc8e2cd35ae8'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: setSigner reverts OwnableUnauthorizedAccount for a caller that is not the owner
  for:
  - justification
  - what
- id: rotate-ok
  call: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  from: '0x6278a5a4e6ca72c502a307d8752f8648c5095232'
  reverts: false
  says: setSigner does not revert for the owner
  data: '0x6c19e7830000000000000000000000006278b07059f7688a944742e6bd1fbc8e2cd35ae8'
  for:
  - justification
  - what
- id: paused
  call: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  fn: paused()(bool)
  is: false
  says: paused() reads false at the block
  for:
  - what
- id: paused-chk
  source: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  file: BridgeEthEthereum.sol
  has: modifier whenNotPaused() {
  says: forward is guarded by the whenNotPaused modifier named in its header
  line: 1609
  for:
  - what
- id: no-1271
  selector: '0x531c4ad144a776952fa8cb9bc1784b81778a8894'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no isValidSignature selector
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
- who: r-0x531c4ad1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Notice: the owner can replace the stored signer with setSigner. (candidate);
    the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: forward passes _bridgeSigner (BridgeEthEthereum.sol:2336) to _verifyForwardSignature, which ECDSA-recovers and compares at 2298; no 1271 selector; setSigner onlyOwner at 2080; paused() false."
  claims: "421bf2733c2d58498913156092c64ae48b3696798f2362addc95354b156afc96"
related: []
---

## What happens

forward recovers the stored signer's signature with ECDSA and compares the recovered address with the stored one. The stored signer has no code and has sent no transaction; paused() reads false. The owner can call setSigner to replace it.

## Evidence

- [forward](https://etherscan.io/address/0x531c4ad144a776952fa8cb9bc1784b81778a8894#code) checks the stored signer's ECDSA signature; setSigner is guarded by onlyOwner.

## Reviewer notes

### Mechanism

fwd-fn and fwd-arg: forward passes the stored signer to the signature-check function; verify-fn and cmp: it recovers with ECDSA and compares the recovered address with that account. setter, setter-body, owner-chk, rotate-guard: setSigner replaces the stored signer for the owner. signer, signer-code, signer-nonce: the stored signer is an address with no code that has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: verify-fn covers the whole signature-check function and no-1271 reads no isValidSignature selector in the runtime code.

### Questions

- forward has more guards that depend on caller inputs (validAfter and validBefore, the nonce, the blacklist of from and to) and a deposit signature by from checked with ECDSA; none of these is judged here.
- Whether anyone has used forward is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
