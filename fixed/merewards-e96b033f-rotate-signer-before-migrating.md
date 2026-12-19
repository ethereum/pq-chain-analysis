---
id: merewards-e96b033f-rotate-signer-before-migrating
format: 2
title: MERewards signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop once the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972'
  name: MERewards
  code: verified
  code_url: https://etherscan.io/address/0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53a804c4bdbb29ae1dfadac32aa2b37ad1093601'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972'
  file: contracts/MERewards/MERewards.sol
  line: 53
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signature is recovered with ECDSA
  for:
  - justification
  - what
- id: match
  source: '0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972'
  file: contracts/MERewards/MERewards.sol
  lines:
  - 38
  - 44
  has: require(signer == _signer, "Signature invalid or unauthorized");
  says: claim requires the recovered address to be the stored signer, then transfers the token
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972'
  file: contracts/MERewards/MERewards.sol
  lines:
  - 34
  - 36
  has: function setSigner(address payable _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: settoken
  source: '0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972'
  file: contracts/MERewards/MERewards.sol
  lines:
  - 30
  - 32
  has: function setERC20Token(address _ERC20Token) external onlyOwner {
  says: the owner can set the reward token
  for:
  - what
- id: signer
  storage: '0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972'
  slot: '0x2'
  is: '0x000000000000000000000000194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  says: the stored signer is set at the block
  for:
  - what
- id: signer-code
  code: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: token-unset
  call: '0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972'
  fn: ERC20Token()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no reward token is set at the block
  for:
  - what
- id: owner
  call: '0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972'
  fn: owner()(address)
  args: []
  is: '0x53a804c4bdbb29ae1dfadac32aa2b37ad1093601'
  says: the owner is a set account
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x53a804c4bdbb29ae1dfadac32aa2b37ad1093601'
  min: 46
  says: the owner has sent transactions
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e96b033f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MERewards: claim checks each voucher against one stored signer, no ERC-1271 path. PQ-17 migration
    notice, re-rated LOW to INFORMATIONAL: it breaks only if the signer''s account takes real code, and the owner
    (live, 46 transactions) can replace it with setSigner. Dormant at the block: no reward token set; the owner
    can set one. Candidate: unpriced holdings not read. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ECDSA.recover to equal stored signer (MERewards.sol:40,53), no ERC-1271; onlyOwner setSigner (34-36) with live owner; token unset, path dormant"
  claims: "33346a4f144612678782311c44b521b2a4647ba74f63e20dbfe628fcb03a6ec5"
related: []
---

## What happens

MERewards pays a reward token to holders of vouchers signed by one stored signer key, recovered with ECDSA. If the signer's account takes real code, claims fail; an EIP-7702 delegation keeps working. No reward token is set at this block; the owner can set one.

## Evidence

- [claim](https://etherscan.io/address/0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972#code) requires the recovered voucher signer to equal the stored signer; setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

claim (lines 38-45) calls _verifyMintData, which hashes beneficiary, amount, chain id, domain, this address and the caller's nonce, and recovers the signer with OpenZeppelin ECDSA.recover (line 53). It requires the result to equal the stored signer (line 40, storage slot 2, 0x194ea7ce80b510d6b872b1d221c6230ebf83bff9 at the block, an account with no code and nonce 0), that the caller is the beneficiary and that the voucher names the stored token, then transfers that token. setSigner (lines 34-36) is onlyOwner; the owner is 0x53a804c4bdbb29ae1dfadac32aa2b37ad1093601, an account without code that has sent 46 transactions. ERC20Token (slot 3) is zero at the block, so a claim reaches safeTransfer on address zero and reverts; setERC20Token (lines 30-32, onlyOwner) can set it again, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim has none (lines 38-54).
- Ruled out: a rated re-checked voucher: the owner can void every outstanding voucher with setSigner without migrating, and a beneficiary gives nothing for a voucher in this code, so migrating adds nothing for the holder.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all gas.
- Ruled out: the path closed for good: the token is unset, but the owner is a live account that can call setERC20Token.

### Questions

- Which tokens, if any, the contract holds besides priced ones: no token list was read, so the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
