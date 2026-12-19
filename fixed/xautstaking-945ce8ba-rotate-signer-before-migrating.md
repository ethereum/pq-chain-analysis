---
id: xautstaking-945ce8ba-rotate-signer-before-migrating
format: 2
title: Staking signatures stop counting if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code with the flag on; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  name: XautStaking
  code: verified
  code_url: https://etherscan.io/address/0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signer's account takes real code, set another key with setTrustedSigner or keep signatureRequired
  off.
evidence_level: source
checks:
- id: ecdsa
  source: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  file: contracts/XautStaking.sol
  lines:
  - 116
  - 122
  has: require(recovered == trustedSigner, "Invalid authorization signature");
  says: with signatureRequired on, the ECDSA-recovered address must equal trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: stake
  source: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  file: contracts/XautStaking.sol
  line: 136
  has: require(!signatureRequired, "Signature authorization required");
  says: stake without a signature works only while signatureRequired is off
  for:
  - what
- id: setsigner
  source: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  file: contracts/XautStaking.sol
  lines:
  - 209
  - 213
  has: trustedSigner = _newSigner;
  says: setTrustedSigner, onlyOwner, stores a new trusted signer
  for:
  - action
  - justification
  - what
- id: setreq
  source: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  file: contracts/XautStaking.sol
  lines:
  - 215
  - 218
  has: signatureRequired = _required;
  says: setSignatureRequired, onlyOwner, turns the signature flag on or off
  for:
  - action
  - what
- id: flag
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: signatureRequired()(bool)
  is: false
  says: the signature flag is off at the block
  for:
  - evidence-1
  - what
- id: signer
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: trustedSigner()(address)
  is: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
  says: the stored trusted signer is the owner's address
  for:
  - evidence-2
  - what
- id: owner
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: owner()(address)
  is: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
  says: the owner, which can call the two setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - notes
- id: paused
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: paused()(bool)
  is: false
  says: staking is not paused at the block
  for:
  - what
- id: token
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: xautToken()(address)
  is: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  says: the token staked here
  for:
  - what
- id: symbol
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: symbol()(string)
  is: XAUt
  says: the staked token's symbol is XAUt
  for:
  - what
- id: xaut-bal
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  is: 0
  says: the contract holds no XAUt at the block
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: staked
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: totalStaked()(uint256)
  is: 0
  says: nothing is staked at the block
  for:
  - notes
- id: withdraw
  source: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  file: contracts/XautStaking.sol
  lines:
  - 149
  - 156
  has: xautToken.safeTransfer(msg.sender, amount);
  says: withdraw returns a staker's tokens with no signature check
  for:
  - notes
- id: no1271
  bytecode: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: setsigner-owner
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: setTrustedSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
  is: ''
  says: a call by the owner to replace the signer succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setreq-owner
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: setSignatureRequired(bool)()
  args:
  - true
  from: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
  is: ''
  says: a call by the owner to turn the signature flag on succeeds
  for:
  - evidence-2
  - what
- id: setreq-off-owner
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: setSignatureRequired(bool)()
  args:
  - false
  from: '0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f'
  is: ''
  says: a call by the owner to keep the signature flag off succeeds
  for:
  - action
- id: setsigner-other
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: setTrustedSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: another account's call to replace the signer reverts as unauthorized
  for:
  - evidence-2
  - what
- id: setreq-other
  call: '0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191'
  fn: setSignatureRequired(bool)()
  args:
  - true
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: another account's call to set the signature flag reverts as unauthorized
  for:
  - evidence-2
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
- who: r-945ce8ba, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: dormant while signatureRequired is off; with it on, plain stake reverts, so there
    is no direct path beside the signed one (PQ-17, not PQ-19); the owner can turn it on and replace the signer.
    INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stakeWithAuth requires ECDSA recovered == trustedSigner when signatureRequired (XautStaking.sol:116-122); node shows flag off (dormant, stated), owner=signer EOA, setters onlyOwner by calls"
  claims: "9161c7022a0d60c2b66a57aec5882fb9ca44f576c6ccd1bb72cdff03556b673e"
related: []
---

## What happens

XautStaking stakes XAUt; with its flag on, a stake needs an ECDSA signature from a stored signer, the owner's address. The flag is off, so the path is dormant; the owner can turn it on or replace the signer. If that account takes real code with the flag on, staking stops until the key changes.

## Evidence

- [stakeWithAuth](https://etherscan.io/address/0x945ce8baae488d3b398d4e1dd1fdbaabb12bb191#code) recovers the signature with ECDSA and requires it to be trustedSigner when signatureRequired is on.
- The [owner](https://etherscan.io/address/0xc61fecf6eaa3acf6cf4ac27b0c9dd52692b7d04f), also the trusted signer, can call setTrustedSigner and setSignatureRequired; another account cannot.

## Reviewer notes

### Mechanism

stakeWithAuth (lines 108-130) checks signatureRequired; when it is true it hashes StakeAuth(user, amount, nonce, deadline) under EIP-712, recovers the signer with ECDSA.recover and requires it to equal trustedSigner. stake (lines 135-144) is open only while signatureRequired is false. setTrustedSigner and setSignatureRequired (lines 209-218) are onlyOwner. At block 26,438,999 signatureRequired is false, the contract is not paused, trustedSigner and owner are both 0xc61f...d04f, an account with no code. withdraw (lines 149-158) needs no signature. The contract holds no XAUt and no ETH, and totalStaked is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector, and stakeWithAuth calls ECDSA.recover only.
- Ruled out: a closed path: the owner's account has no code and its calls to setSignatureRequired and setTrustedSigner succeed at the block.
- Ruled out: locked funds: withdraw needs no signature, and the contract holds no XAUt or ETH at the block.
- Ruled out: a direct call by the signer for the same act: the signature authorises another user's stake, which the owner cannot make for that user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
