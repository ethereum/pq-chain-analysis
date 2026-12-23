---
id: launchfactoryv6-92b8c811-rotate-signer-before-migrating
format: 2
title: Launch factory stops creating tokens if its quote key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the quote key's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  name: LaunchFactoryV6
  code: verified
  code_url: https://etherscan.io/address/0x92b8c811b0d9c21cf338315ea82adc8784c9c93e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9493e58153c5c6647e67b18fef1c37ebd1c6ea79'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new quote signer with setConfiguration before moving the quote key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  file: contracts/launch-v6/LaunchFactoryV6.sol
  line: 62
  has: ECDSA.recover(quoteDigest(msg.sender,kind,assetHash,q),signature)!=quoteSigner)revert InvalidQuote();
  says: the quote's signature is recovered with ECDSA and must equal the stored quoteSigner
  for:
  - evidence-1
  - justification
  - what
- id: use-token
  source: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  file: contracts/launch-v6/LaunchFactoryV6.sol
  line: 67
  has: _authorize(0,hash,q,signature);
  says: createToken requires a signed quote
  for:
  - what
- id: use-vesting
  source: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  file: contracts/launch-v6/LaunchFactoryV6.sol
  line: 82
  has: _authorize(1,keccak256(abi.encode(asset,beneficiary,amount,start,cliff,end)),q,signature);
  says: createVesting requires a signed quote
  for:
  - what
- id: use-lock
  source: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  file: contracts/launch-v6/LaunchFactoryV6.sol
  line: 87
  has: _authorize(2,keccak256(abi.encode(asset,id,beneficiary,unlock)),q,signature);
  says: lockPosition requires a signed quote
  for:
  - what
- id: rotate
  source: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  file: contracts/launch-v6/LaunchFactoryV6.sol
  lines:
  - 53
  - 54
  has: function setConfiguration(address payable recipient,address signer) external onlyOwner {_configure(recipient,signer);}
  says: the owner can set a new quote signer through _configure, which stores quoteSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  fn: owner()(address)
  is: '0x9493e58153c5c6647e67b18fef1c37ebd1c6ea79'
  says: the owner that can call setConfiguration
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x9493e58153c5c6647e67b18fef1c37ebd1c6ea79'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-live
  nonce: '0x9493e58153c5c6647e67b18fef1c37ebd1c6ea79'
  min: 21
  says: the owner has sent transactions
  for:
  - justification
- id: signer
  call: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  fn: quoteSigner()(address)
  is: '0xd3d3535f717cffd1e61688ab6bb7efacadda8d14'
  says: the stored quote signer at the block
  for:
  - what
- id: signer-code
  code: '0xd3d3535f717cffd1e61688ab6bb7efacadda8d14'
  is: empty
  says: the quote signer has no code yet
  for:
  - what
- id: paused
  call: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  fn: paused()(bool)
  is: false
  says: the factory is not paused
  for:
  - what
- id: nonce-factory
  nonce: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  is: 2
  says: the factory has created only its token deployer, so no vesting or position lock
  for:
  - what
- id: nonce-deployer
  nonce: '0x742843b8c8334ce6e5ac004fbe4bda1fc7b8beed'
  is: 3
  says: the token deployer has created only its two code blobs, so no token
  for:
  - what
- id: deployer
  call: '0x92b8c811b0d9c21cf338315ea82adc8784c9c93e'
  fn: tokenDeployer()(address)
  is: '0x742843b8c8334ce6e5ac004fbe4bda1fc7b8beed'
  says: the token deployer this factory uses
  for:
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
- who: r-92b8c811, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: LaunchFactoryV6 creates a token or lock only with a fee quote signed by
    one stored key, checked with plain ECDSA (line 62, no ERC-1271); the owner can replace the key with setConfiguration.
    Nothing created through it yet. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _authorize (LaunchFactoryV6.sol:60-62) gates all three creation paths on ECDSA.recover==quoteSigner; onlyOwner setConfiguration (53-54) rotates it; node reads match"
  claims: "e039629d00619192668988b7900f314187a67d044b3700009d0ab552dba5a014"
related: []
---

## What happens

This factory creates tokens and locks only with a fee quote that one stored key signs, checked with ECDSA. If that key's account takes real code, every creation fails until the owner sets a new key; an EIP-7702 delegation keeps working. It is not paused, and nothing has been created through it yet.

## Evidence

- [_authorize](https://etherscan.io/address/0x92b8c811b0d9c21cf338315ea82adc8784c9c93e#code) reverts unless ECDSA recovers the stored quoteSigner from the quote's signature.
- [setConfiguration](https://etherscan.io/address/0x92b8c811b0d9c21cf338315ea82adc8784c9c93e#code) lets the owner, an account without code, replace the quote signer.

## Reviewer notes

### Mechanism

createToken (line 67), createVesting (line 82) and lockPosition (line 87) all call _authorize (lines 60-64), which reverts with InvalidQuote unless ECDSA.recover of the EIP-712 quote digest equals the stored quoteSigner (line 62), besides fee, treasury, reference and expiry checks. OpenZeppelin ECDSA.recover calls the ecrecover precompile only; there is no ERC-1271 path. quoteSigner is set in _configure (line 54), called by the constructor and by setConfiguration (line 53), which is onlyOwner. At the block the owner is 0x9493e581... (no code, nonce 21; Ownable2Step, no pending owner) and quoteSigner is 0xd3d3535f... (no code, nonce 0). The factory's nonce is 2 (only the token deployer it created) and the token deployer's nonce is 3 (only its two code blobs), so no token, vesting lock or position lock has been created through it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a quote signer with code: _authorize uses ECDSA.recover only (line 62).
- Ruled out: a direct path without a quote: all three creation functions call _authorize (lines 67, 82, 87).
- Ruled out: a rated issue: no fixed gas is given to the precompile (OpenZeppelin ECDSA uses the ecrecover builtin), and the quote is a fresh one the signer issues per call, not a signature another party holds and acted on.
- Ruled out: the key already being a contract: quoteSigner has no code at the block.
- Ruled out: a closed path: paused() is false and the owner, an account without code that has sent 21 transactions, can still set the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
