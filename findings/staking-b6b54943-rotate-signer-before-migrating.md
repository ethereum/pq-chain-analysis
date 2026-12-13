---
id: staking-b6b54943-rotate-signer-before-migrating
format: 2
title: Staking reward signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop working if the signer account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6b54943a4a56aabac3c8a54018ce70fd50183dd'
  name: Staking
  code: verified
  code_url: https://etherscan.io/address/0xf4b8c549f51d82a7aeaf6ea8054373409147e739#code
  proxy_of: '0xf4b8c549f51d82a7aeaf6ea8054373409147e739'
  copies: 2
  family: a9e03e48b3a4cd1ff3e6b6c19b15785d
  upgradeable: 'yes'
  admin: '0xe8094083875aab5ad76d69125fc131edced5298e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Call setValidSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: claim
  source: '0xf4b8c549f51d82a7aeaf6ea8054373409147e739'
  file: contracts/staking/Staking.sol
  line: 61
  has: function claimRewards(
  says: claimRewards takes the claimer, an amount, an expiry and a signature and is blocked while paused
  for:
  - what
- id: recover
  source: '0xf4b8c549f51d82a7aeaf6ea8054373409147e739'
  file: contracts/staking/Staking.sol
  line: 58
  has: return message.recover(signature) == validSigner;
  says: the signature is recovered and compared with the stored signer, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf4b8c549f51d82a7aeaf6ea8054373409147e739'
  file: contracts/staking/Staking.sol
  line: 85
  has: function setValidSigner(address _validSigner) external onlyOwner {
  says: setValidSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb6b54943a4a56aabac3c8a54018ce70fd50183dd'
  fn: owner()(address)
  args: []
  is: '0x4622Df5A38e73150f61dB831889b194A74104701'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xb6b54943a4a56aabac3c8a54018ce70fd50183dd'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: claims are not paused
  for:
  - what
- id: signer
  call: '0xb6b54943a4a56aabac3c8a54018ce70fd50183dd'
  fn: validSigner()(address)
  args: []
  is: '0xE28eb4Cf1cDf7B37e4704C2B80A9819BF8Bb51e4'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0xe28eb4cf1cdf7b37e4704c2b80a9819bf8bb51e4'
  is: empty
  says: the signer account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xe28eb4cf1cdf7b37e4704c2b80a9819bf8bb51e4'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb6b54943, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: claimRewards compares the recovered address with a stored signer, no ERC-1271
    branch, the owner can replace it with setValidSigner; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Staking.sol:58 compares the recovered address with validSigner, no ERC-1271; setValidSigner (line 85) is onlyOwner; paused false, signer has no code and nonce 0."
  claims: "ba614efba1f52d53c33aaffcb024105ccf4b46084a640ad6ac2d882b4a37b827"
related: []
---

## What happens

Staking mints rewards when the claimer sends a signature that recovers to the stored signer. Claims are not paused. If the signer's account moves to real code, its signatures stop matching. The signer account has sent no transaction, and its owner can replace the signer.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xf4b8c549f51d82a7aeaf6ea8054373409147e739#code) compares the recovered address with the stored signer and has no ERC-1271 branch.
- [setValidSigner](https://etherscan.io/address/0xf4b8c549f51d82a7aeaf6ea8054373409147e739#code) replaces the signer and is owner-only.

## Reviewer notes

### Mechanism

claim shows claimRewards requires an unexpired signature and the caller as claimer; recover compares the recovered address with validSigner; setter replaces it, owner shows who calls it; paused, signer, signer-code and signer-nonce read the state at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: see recover, the comparison is with the recovered address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
