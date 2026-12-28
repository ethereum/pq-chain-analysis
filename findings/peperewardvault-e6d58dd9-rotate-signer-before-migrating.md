---
id: peperewardvault-e6d58dd9-rotate-signer-before-migrating
format: 2
title: Pepe reward claims stop if the signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d'
  name: PepeRewardVault
  code: verified
  code_url: https://etherscan.io/address/0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaccc79581de5bbe67e9174db9612fef714888888'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new reward signer with setRewardSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d'
  file: contracts/PepeRewardVault.sol
  line: 60
  has: address recovered = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(digest), signature);
  says: claim recovers the claim's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d'
  file: contracts/PepeRewardVault.sol
  line: 61
  has: if (recovered != rewardSigner) revert InvalidSigner();
  says: the recovered address must equal the stored reward signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d'
  file: contracts/PepeRewardVault.sol
  lines:
  - 63
  - 64
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: a valid claim transfers the token to the caller
  for:
  - what
- id: setter
  source: '0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d'
  file: contracts/PepeRewardVault.sol
  lines:
  - 39
  - 44
  has: function setRewardSigner(address newSigner) external onlyOwner {
  says: the owner replaces the reward signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d'
  fn: owner()(address)
  is: '0xaccc79581de5bbe67e9174db9612fef714888888'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d'
  fn: rewardSigner()(address)
  is: '0xaccc79581de5bbe67e9174db9612fef714888888'
  says: the reward signer at the block is the owner's account
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0xaccc79581de5bbe67e9174db9612fef714888888'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xaccc79581de5bbe67e9174db9612fef714888888'
  is: 4
  says: the owner and signer account has sent transactions, so it is live
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e6d58dd9, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PepeRewardVault pays claims signed by one stored key; owner and signer are the same live account,
    which replaces the key with a direct call. PQ-17, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires the recovered signer to equal rewardSigner; the owner, the same live account, replaces it by a direct call: PQ-17."
  claims: "ad5e64e6aebc9f82337c5036ab713b3ffd74e887cbf13271ece232f7890eda09"
related: []
---

## What happens

The vault pays a token to a caller who shows a claim signed with ECDSA by the stored reward signer. If that signer's account takes real code, claims stop; an EIP-7702 delegation keeps working. The signer is the owner's account, which can replace it.

## Evidence

- [claim](https://etherscan.io/address/0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d#code) recovers the signature with ECDSA and requires it to match rewardSigner.
- [setRewardSigner](https://etherscan.io/address/0xe6d58dd944a0f076b0eaaeff35be4815cf672f1d#code) lets the owner replace the signer; owner and signer are the same account.

## Reviewer notes

### Mechanism

claim (PepeRewardVault.sol, lines 46-67) builds a digest of the caller, token, amount, nonce and deadline, recovers the signer with OpenZeppelin ECDSA.recover over the eth-signed hash (line 60) and reverts unless it equals the stored rewardSigner (line 61); it then marks the nonce and transfers the token to the caller (lines 63-64). setRewardSigner (lines 39-44) is onlyOwner and replaces rewardSigner with any nonzero address. At the block, rewardSigner and owner are both 0xaccc79581de5bbe67e9174db9612fef714888888, an account with no code and nonce 4, which also deployed the vault. If that account takes real code, recovery returns nothing and every claim reverts; the owner check uses msg.sender, so the same account can still call setRewardSigner afterwards. withdrawToken (lines 90-95) lets the owner move any token out without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim has none (lines 46-67).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards the gas it needs.
- Ruled out: the signer being unset or already a contract: rewardSigner is set and has no code at the block.
- Ruled out: a locked exit: the owner withdraws any token with withdrawToken (lines 90-95), without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
