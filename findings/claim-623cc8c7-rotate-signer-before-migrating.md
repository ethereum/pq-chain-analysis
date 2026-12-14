---
id: claim-623cc8c7-rotate-signer-before-migrating
format: 2
title: Token claim contract refuses claims if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0x623cc8c77d07c22166936a83498cb9b6d7ef607e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf175b3019f9837f083cf648d5764d857192efb86'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the backend wallet with updateBackendWallet before its account takes real code or a real token is
  set.
evidence_level: source
checks:
- id: claim
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 57
  has: function claimTokens(
  says: claimTokens is the external claim function
  for:
  - evidence-1
  - what
- id: recipient
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 68
  has: 'recipient: msg.sender,'
  says: the signed claim names the caller as recipient
  for:
  - what
- id: gate
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 76
  has: require(_verifySignature(messageHash, signature), "Invalid signature");
  says: a claim reverts unless the signature verifies
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 135
  has: return recoveredSigner == backendWallet;
  says: the recovered address must equal the stored backendWallet
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 160
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 89
  has: require(token.transfer(msg.sender, amount), "Token transfer failed");
  says: a valid claim transfers the token to the caller
  for:
  - what
- id: balguard
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 84
  has: token.balanceOf(address(this)) >= amount,
  says: every claim reads the token balance of the contract
  for:
  - evidence-2
  - what
- id: nonzero
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 236
  has: require(_newBackendWallet != address(0), "Invalid address");
  says: the backend wallet cannot be set to zero, so a zero recovery never matches
  for:
  - what
- id: setter
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  lines:
  - 235
  - 239
  has: backendWallet = _newBackendWallet;
  says: updateBackendWallet replaces the backend key
  for:
  - action
  - evidence-1
  - justification
- id: setteronly
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 235
  has: function updateBackendWallet(address _newBackendWallet) external onlyOwner {
  says: only the owner can call updateBackendWallet
  for:
  - action
  - evidence-1
  - justification
- id: settoken
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 222
  has: function updateTokenAddress(address _newToken) external onlyOwner {
  says: only the owner can call updateTokenAddress
  for:
  - what
- id: settokenset
  source: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  file: contracts/Claim.sol
  line: 226
  has: token = IERC20(_newToken);
  says: updateTokenAddress replaces the token
  for:
  - what
- id: signer
  call: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  fn: backendWallet()(address)
  is: '0x0a5b28689ff9a846844ff141828773d170107198'
  says: the stored backend key at the block
  for:
  - what
- id: signercode
  code: '0x0a5b28689ff9a846844ff141828773d170107198'
  is: empty
  says: the backend key's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x0a5b28689ff9a846844ff141828773d170107198'
  is: 3
  says: the backend key's account has sent 3 transactions
  for:
  - notes
- id: token
  call: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  fn: token()(address)
  is: '0x1234567890123456789012345678901234567890'
  says: the token address at the block
  for:
  - evidence-2
  - what
- id: tokencode
  code: '0x1234567890123456789012345678901234567890'
  is: empty
  says: the token address has no code
  for:
  - evidence-2
  - what
- id: balrevert
  call: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  fn: getContractBalance()(uint256)
  reverts: true
  says: the token balance read that every claim makes reverts at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  fn: owner()(address)
  is: '0xf175b3019f9837f083cf648d5764d857192efb86'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0xf175b3019f9837f083cf648d5764d857192efb86'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xf175b3019f9837f083cf648d5764d857192efb86'
  is: 0
  says: the owner account has sent no transaction
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x623cc8c77d07c22166936a83498cb9b6d7ef607e'
  is: '0'
  says: the contract holds no ETH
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
- who: r-623cc8c7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Claim 0x623cc8c7: claimTokens recovers an EIP-191 hash of (caller, amount, nonce, deadline) with
    ecrecover and requires backendWallet 0x0a5b...7198 (no code, nonce 3); it cannot be zero (lines 44, 236). There
    is no ERC-1271 path. The owner 0xf175...fb86 (no code, nonce 0) took ownership from deployer 0x0254...15c2 in
    tx 0xc80a... at block 23,340,190. It can replace the key with updateBackendWallet and the token with updateTokenAddress.
    Dormant at block 26,438,999: token() is 0x1234567890123456789012345678901234567890, which has no code, so getContractBalance
    and every claim revert. Holds no ETH. Rated INFORMATIONAL PQ-17 migration notice (rotate the signer before migrating),
    whose null, evidence source. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Claim.sol confirms claims require the replaceable backend signer; pinned checks establish the dormant token path and live owner setters, and brief.md lists no duplicate."
  claims: "4993405c483e68febff7f90524ccdb9aad2ba429e440ceeec189d37c91c582a8"
related: []
---

## What happens

This contract pays its token to a caller only against a claim signed by one stored backend key. Its token address has no code, so every claim reverts now; the owner can set a real token. If the backend key's account takes real code, claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [claimTokens](https://etherscan.io/address/0x623cc8c77d07c22166936a83498cb9b6d7ef607e#code) pays only if ecrecover returns the stored backendWallet; the owner can replace it with updateBackendWallet.
- Its token is set to [0x1234…7890](https://etherscan.io/address/0x1234567890123456789012345678901234567890), an address with no code, so the balance check of every claim reverts.

## Reviewer notes

### Mechanism

claimTokens (Claim.sol 57-92) builds the hash of (msg.sender, amount, nonce, deadline), and _verifySignature (119-136) recovers the EIP-191 signed hash with the ecrecover precompile (_recoverSigner, 144-161) and requires the result to equal backendWallet (135). backendWallet is 0x0a5b...7198 at the block, an account with no code that has sent 3 transactions. Under EIP-8151 a backend key whose account has real code recovers to zero; backendWallet can never be zero (constructor 44, setter 236), so every claim reverts with 'Invalid signature'. After the signature check, claimTokens reads token.balanceOf(this) (83-86) and transfers the token to the caller (89). The token at the block is 0x1234567890123456789012345678901234567890, which has no code, so getContractBalance, the same balanceOf read, reverts and every claim reverts at the block: the path is dormant. The owner 0xf175...fb86 (no code, nonce 0) can set a real token with updateTokenAddress (222-229) and replace the backend key with updateBackendWallet (235-242). The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a backend key with code: _verifySignature has none (Claim.sol 119-136), only ecrecover.
- Ruled out: path closed for good: the token address has no code, but the owner, an account with no code, can set a real token with updateTokenAddress, so the path is dormant, not closed.
- Ruled out: a direct path for the same act: emergencyWithdraw (248-250) sends the token to the owner, not to a claimant, which is another act.
- Ruled out: breaks by itself: the recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: zero recovery accepted: backendWallet cannot be set to zero (lines 44, 236) and reads 0x0a5b...7198 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
