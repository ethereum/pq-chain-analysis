---
id: ethereummix-5db69b9f-rotate-signer-before-migrating
format: 2
title: Ethereum Mix mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account takes real code; the owner can then replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  name: EthereumMix
  code: verified
  code_url: https://etherscan.io/address/0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67aab54e9f81d35b2d9ad7bc3b6505095618aeb0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 8
  has: contract EthereumMix is
  says: the contract is named EthereumMix
  for:
  - name
- id: recv
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 39
  has: function receiveOverHorizon(
  says: the signed function is receiveOverHorizon
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 65
  has: require(ecrecover(message, v, r, s) == signer);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 19
  has: function setSigner(address _signer) onlyOwner external {
  says: setSigner replaces the signer and is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  fn: signer()(address)
  is: '0x04977f55aAdf5B24a1d7C5a2bB5bC8988572d578'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: owner
  call: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  fn: owner()(address)
  is: '0x67aaB54e9F81d35B2d9Ad7Bc3b6505095618aeB0'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x67aab54e9f81d35b2d9ad7bc3b6505095618aeb0'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
  - what
- id: length
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 41
  has: require(signature.length == 65, "invalid signature length");
  says: the signature must be 65 bytes
  for:
  - what
- id: used
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 42
  has: require(!received[msg.sender][fromChain][sender][sendId]);
  says: a used send id is refused
  for:
  - what
- id: chain
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 44
  has: require(toChain == block.chainid);
  says: toChain must equal the chain id
  for:
  - what
- id: vline
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 63
  has: require(v == 27 || v == 28, "invalid signature 'v' value");
  says: the v check that gives the revert message
  for:
  - what
- id: vcall
  call: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  fn: receiveOverHorizon(uint256,uint256,address,uint256,uint256,bytes)
  args:
  - 1
  - 1
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature 'v' value
  from: '0x0000000000000000000000000000000000000002'
  says: the call reaches the v check and reverts with its message
  for:
  - what
- id: mint
  source: '0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe'
  file: contracts/EthereumMix.sol
  line: 68
  has: _mint(msg.sender, amount);
  says: after the signature check the function mints amount to the caller
  for:
  - evidence-1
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
- who: r-0x5db69b9f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the signer account takes real code; the owner can then replace
    the signer.; the refuter was agree, with no objections. The wording the refuter or reviewer remarked on was
    fixed by the author after that answer and the reviewer accepts it later, so no new refuter was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every verb and name (receiveOverHorizon, ecrecover, setSigner onlyOwner, mint, no-code signer/owner, nonce 0, v=0 revert past the length, used and chain guards) is backed by a source or call check."
  claims: "4fa9151af07f52bc2f7fe799ca0c51181959816b5807c284adc67ed25f1e67b7"
related: []
---

## What happens

receiveOverHorizon mints to the caller when a signature recovers to the stored signer. The signer has no code and has sent no transactions. A call with v=0 reverts with "invalid signature 'v' value", past the length, used and chain checks. The owner, an account without code, can replace the signer.

## Evidence

- [receiveOverHorizon](https://etherscan.io/address/0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe#code) compares the ecrecover result with the stored signer.
- [setSigner](https://etherscan.io/address/0x5db69b9f173f9d9fa91b7cdcc4dc9939c0499cfe#code) replaces the signer and it is owner-only.

## Reviewer notes

### Mechanism

ecdsa: the signed mint compares the recovery with signer. setter: the owner-only function replaces signer. signer, signer-code and signer-nonce read the current signer; owner and owner-code read the owner. length, used and chain are the guards before the signature; vcall reaches vline.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
