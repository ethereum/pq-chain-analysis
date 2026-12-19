---
id: wrappedinjeolmi-bea76c71-rotate-signer-before-migrating
format: 2
title: Signed mint signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The ecrecover result must equal signer; setSigner can replace it before the signer takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbea76c71929788ab20e17759eac115798f9aef27'
  name: WrappedInjeolmi
  code: verified
  code_url: https://etherscan.io/address/0xbea76c71929788ab20e17759eac115798f9aef27#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67aab54e9f81d35b2d9ad7bc3b6505095618aeb0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner to replace the signer before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xbea76c71929788ab20e17759eac115798f9aef27'
  file: contracts/WrappedInjeolmi.sol
  line: 8
  has: contract WrappedInjeolmi is Ownable
  says: the contract is declared WrappedInjeolmi
  for:
  - name
- id: ecrec
  source: '0xbea76c71929788ab20e17759eac115798f9aef27'
  file: contracts/WrappedInjeolmi.sol
  line: 63
  has: require(ecrecover(message, v, r, s) == signer);
  says: the recovered address must equal signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xbea76c71929788ab20e17759eac115798f9aef27'
  file: contracts/WrappedInjeolmi.sol
  lines:
  - 39
  - 66
  has: _mint(msg.sender, amount);
  says: receiveOverHorizon mints amount to msg.sender
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbea76c71929788ab20e17759eac115798f9aef27'
  file: contracts/WrappedInjeolmi.sol
  line: 19
  has: function setSigner(address _signer) onlyOwner external {
  says: setSigner is onlyOwner
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xbea76c71929788ab20e17759eac115798f9aef27'
  fn: signer()(address)
  is: '0x04977f55aAdf5B24a1d7C5a2bB5bC8988572d578'
  says: the signer at the block
  for:
  - what
- id: sigcode
  code: '0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578'
  is: empty
  says: the signer has no code
  for:
  - what
- id: signonce
  nonce: '0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: owner
  call: '0xbea76c71929788ab20e17759eac115798f9aef27'
  fn: owner()(address)
  is: '0x67aaB54e9F81d35B2d9Ad7Bc3b6505095618aeB0'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x67aab54e9f81d35b2d9ad7bc3b6505095618aeb0'
  is: empty
  says: the owner has no code
  for:
  - action
  - what
- id: fn
  source: '0xbea76c71929788ab20e17759eac115798f9aef27'
  file: contracts/WrappedInjeolmi.sol
  line: 39
  has: function receiveOverHorizon(
  says: the function is named receiveOverHorizon
  for:
  - evidence-1
  - justification
  - what
- id: assign
  source: '0xbea76c71929788ab20e17759eac115798f9aef27'
  file: contracts/WrappedInjeolmi.sol
  lines:
  - 19
  - 22
  has: signer = _signer;
  says: setSigner assigns a new signer
  for:
  - action
  - justification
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
- who: r-0xbea76c71, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The ecrecover result must equal signer; setSigner can replace it before
    the signer takes real code.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveOverHorizon requires ecrecover==signer (WrappedInjeolmi.sol:63) then mints (:66); setSigner onlyOwner (:19); signer/owner reads match."
  claims: "4a973f97555086a956b8a2342ecfd7d9a88c6ddc4b32c30c01bc474a05815c68"
related: []
---

## What happens

receiveOverHorizon mints an amount to msg.sender when ecrecover equals signer. The signer reads 0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578: no code, nonce 0. setSigner is onlyOwner; owner() reads an account with no code.

## Evidence

- [receiveOverHorizon](https://etherscan.io/address/0xbea76c71929788ab20e17759eac115798f9aef27#code) requires ecrecover to equal signer, then mints.

## Reviewer notes

### Mechanism

ecrec: the recovery compared with the stored signer; mint: the mint that follows; setter: setSigner is onlyOwner; owner, ownercode: who the owner reads and that it has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer, sigcode, signonce: the signer reads a non-zero address with no code and nonce 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
