---
id: tokenfactory-d1f1da33-rotate-signer-before-migrating
format: 2
title: Token factory stops creating tokens if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Creation stops only if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1f1da33b2934981ade31f6ad525f0d1646114f5'
  name: TokenFactory
  project: tokenry
  code: verified
  code_url: https://etherscan.io/address/0xd1f1da33b2934981ade31f6ad525f0d1646114f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea7f51cbce64ed8efd7b7cdf919c23f3f95ee8cc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner (owner only) before the signing key's account takes real code.
evidence_level: executed
checks:
- id: ecdsa
  source: '0xd1f1da33b2934981ade31f6ad525f0d1646114f5'
  file: contracts/TokenFactory.sol
  line: 56
  has: if (ECDSA.recover(digest, signature) != signer) revert InvalidSignature();
  says: create recovers the signature with ECDSA and reverts unless the address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xd1f1da33b2934981ade31f6ad525f0d1646114f5'
  lines:
  - 76
  - 78
  file: contracts/TokenFactory.sol
  has: function setSigner(address signer_) external onlyOwner
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: service
  source: '0xd1f1da33b2934981ade31f6ad525f0d1646114f5'
  file: contracts/TokenFactory.sol
  line: 10
  has: Tokenry's server signs each request
  says: the source says Tokenry's server signs each token request
  for:
  - what
- id: signer
  call: '0xd1f1da33b2934981ade31f6ad525f0d1646114f5'
  fn: signer()(address)
  is: '0xf1bf96b203344bb221803f07067965dc6bc77a86'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: owner
  call: '0xd1f1da33b2934981ade31f6ad525f0d1646114f5'
  fn: owner()(address)
  is: '0xea7f51cbce64ed8efd7b7cdf919c23f3f95ee8cc'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xea7f51cbce64ed8efd7b7cdf919c23f3f95ee8cc'
  is: empty
  says: the owner is an account with no code, so it can send transactions
  for:
  - action
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1f1da33b2934981ade31f6ad525f0d1646114f5'
  is: 0
  says: the factory holds no ETH at the block
  for:
  - notes
- id: replay-code
  replay: '0x3dbee755b9233e3f81ccfa07c3f7af0d8a6f2071369ac94db1c616cef9a395b0'
  run: eip8151_signer_code
  ok: false
  says: a real create call reverts when the signer has real code
  for:
  - what
- id: replay-deleg
  replay: '0x3dbee755b9233e3f81ccfa07c3f7af0d8a6f2071369ac94db1c616cef9a395b0'
  run: eip8151_signer_delegated
  ok: true
  says: the same call succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
- id: team
  source: '0xd1f1da33b2934981ade31f6ad525f0d1646114f5'
  file: contracts/TokenFactory.sol
  line: 9
  has: '@title Tokenry token factory'
  says: the source titles itself Tokenry's token factory
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d1f1da33, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Token factory stops creating tokens if its signer''s account takes real code. Tokenry''s token factory
    deploys a token only when its server''s ECDSA signature over the request matches the stored signer key. If that
    key''s account takes real code, creation stops until the owner calls setSigner; an EIP-7702 delegation keeps
    working. Replace the signer with setSigner (owner only) before the signing key''s account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 9 of contracts/TokenFactory.sol in the verified source reads \"@title Tokenry token factory\"."
  claims: "553ff9cba1883923f7a70d232ecdb8f2f76296691f163da0f89d8f664a59b179"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tokenry: TokenFactory.sol:9 reads \"@title Tokenry token factory\"; 8 checks and the header facts hold on the node, 2 replays left to CI"
  claims: "1deccff61d288d6d937a29d0cf564550c56252132eb28bd2798b7521d5d21836"
related: []
---

## What happens

Tokenry's token factory deploys a token only when its server's ECDSA signature over the request matches the stored signer key. If that key's account takes real code, creation stops until the owner calls setSigner; an EIP-7702 delegation keeps working.

## Evidence

- [create](https://etherscan.io/address/0xd1f1da33b2934981ade31f6ad525f0d1646114f5#code) recovers the signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0xd1f1da33b2934981ade31f6ad525f0d1646114f5#code) replaces the key; its [owner](https://etherscan.io/address/0xea7f51cbce64ed8efd7b7cdf919c23f3f95ee8cc) has no code.

## Reviewer notes

### Mechanism

create (TokenFactory.sol 46-69) hashes the EIP-712 request (creator, init code hash, salt, setup hash, fee, deadline) and requires ECDSA.recover(digest, signature) == signer (line 56); there is no ERC-1271 path. setSigner (76-78) replaces the stored signer and is onlyOwner; renounceOwnership reverts (85-87). At the block the signer is an account with no code and the owner an account with no code. Replay of the real create transaction 0x3dbee755 (block 26416250, a single call from an account to the factory): ok today and with EIP-8151; reverts when the signer has real code; ok when it holds an EIP-7702 delegation. Tokens already created are not rechecked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: create has none (line 56 only compares the recovered address).
- Ruled out: the owner being unable to act: owner() is an account with no code, and renounceOwnership always reverts (line 86); whether its key is held by Tokenry is not shown.
- Ruled out: a fixed gas amount for the recovery: the code uses the library's recover; the scan finds no constant gas for it.
- Ruled out: other copies of this code: the dossier lists none.
- Ruled out: state: nothing is paused; the factory holds no ETH, and one create call was made in the 90 days to the block.
- Team: line 9 of contracts/TokenFactory.sol in the verified source reads "@title Tokenry token factory".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
