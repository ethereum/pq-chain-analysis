---
id: play0x-lottoball-3a966ffa-rotate-signer-before-migrating
format: 2
title: Lottery stops taking bets if a signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  name: Play0x_LottoBall
  code: verified
  code_url: https://etherscan.io/address/0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0#code
  copies: 3
  family: 74dfd3a576871103351e102b6118b07c
  upgradeable: 'no'
  admin: '0x8bda3a914908cf9d93451370fb0471cf6aa98cc7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer key with setSecretSignerByIndex before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  file: Play0x_LottoBall.sol
  line: 419
  has: require (secretSignerList[placParameter[uint8(PlaceParam.secretSignerIndex)]] == ecrecover(_signatureHash,
    v, r, s));
  says: placeBet requires the ECDSA-recovered address to equal the stored signer at the chosen index
  for:
  - evidence-1
  - justification
  - what
- id: recover-token
  source: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  file: Play0x_LottoBall.sol
  line: 441
  has: require (secretSignerList[placParameter[uint8(PlaceParam.secretSignerIndex)]] == ecrecover(_signatureHash,
    v, r, s));
  says: placeTokenBet makes the same check
  for:
  - evidence-1
  - what
- id: setlist
  source: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  file: Play0x_LottoBall.sol
  lines:
  - 300
  - 302
  has: function setSecretSignerList(address[] newSecretSignerList) external onlyOwner
  says: the owner can replace the whole signer list
  for:
  - evidence-2
- id: setidx
  source: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  file: Play0x_LottoBall.sol
  lines:
  - 305
  - 307
  has: secretSignerList[newSecretSignerIndex] = newSecretSigner;
  says: setSecretSignerByIndex (onlyOwner) replaces one signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  file: Play0x_LottoBall.sol
  line: 247
  has: require (msg.sender == owner);
  says: onlyOwner admits only the stored owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  fn: owner()(address)
  is: '0x8bda3a914908cf9d93451370fb0471cf6aa98cc7'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x8bda3a914908cf9d93451370fb0471cf6aa98cc7'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownernonce
  nonce: '0x8bda3a914908cf9d93451370fb0471cf6aa98cc7'
  min: 1334
  says: the owner's key has sent transactions
  for:
  - notes
- id: signer0
  call: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  fn: secretSignerList(uint256)(address)
  args:
  - 0
  is: '0x11111111ffef90405918ca712d6c40faaf5a38c9'
  says: the first stored signer
  for:
  - what
- id: signer5
  call: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  fn: secretSignerList(uint256)(address)
  args:
  - 5
  is: '0x7777777758048b8201190fa88965864ce8c0cc4b'
  says: the sixth stored signer
  for:
  - what
- id: signer6
  call: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  fn: secretSignerList(uint256)(address)
  args:
  - 6
  reverts: true
  says: there is no seventh signer
  for:
  - what
- id: signer0code
  code: '0x11111111ffef90405918ca712d6c40faaf5a38c9'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: token
  call: '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  fn: ERC20ContractAddres()(address)
  is: '0x60d8234a662651e586173c17eb45ca9833a7aa6c'
  says: the configured token is 0xC
  for:
  - what
- id: tokenbal
  call: '0x60d8234a662651e586173c17eb45ca9833a7aa6c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0'
  is: 0
  says: the contract holds no 0xC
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
- who: r-3a966ffa, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Play0x LottoBall, used alone: placeBet and placeTokenBet accept a bet only when ecrecover returns
    one of six stored signer keys, with no ERC-1271 path; there is no pause, so the path is live (it holds 0 ETH,
    so a bet must bring its own cover). Settling and refunding check no signature, so nothing already signed is
    voided. A key whose account takes real code stops counting, so it is a PQ-17 migration notice, INFORMATIONAL,
    re-rated from LOW: the owner, a live account, replaces it with setSecretSignerByIndex first. The refuter agreed
    with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ecrecover must equal the stored signer at the chosen index, six keys without code, live owner replaces them; nothing held. INFORMATIONAL PQ-17 fits."
  claims: "e4b0fd7a3257a3d5d907324147011fee506297aa5828598f84919f9fce29bc0a"
related: []
---

## What happens

This lottery takes a bet only with a commit signed by one of six stored signer keys, checked with ECDSA. It holds no ETH and no 0xC tokens. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [placeBet](https://etherscan.io/address/0x3a966ffa8451cbf3769b7d1f94d5b47da254edb0#code) and placeTokenBet require the ECDSA signer to be the stored signer at the chosen index.
- The [owner](https://etherscan.io/address/0x8bda3a914908cf9d93451370fb0471cf6aa98cc7) can replace any signer with setSecretSignerByIndex or the whole list with setSecretSignerList.

## Reviewer notes

### Mechanism

placeBet (line 419) and placeTokenBet (line 441) compare ecrecover(_signatureHash, v, r, s) with secretSignerList at the index the caller passes, and revert on a mismatch. The list holds six keys at the block (indexes 0 to 5; index 6 reverts), each an account with no code and a non-zero nonce. setSecretSignerList (line 300) and setSecretSignerByIndex (line 305) replace keys; both are onlyOwner (line 247). The owner at the block is 0x8bda...8cc7, an account with no code and nonce 1,334. The contract holds 0 ETH and 0 of its configured token 0xC (0x60d8...aa6c) at the block. Under EIP-8151 a signer whose account takes real code recovers to nothing and its commits stop working until the owner replaces it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: placeBet and placeTokenBet call ecrecover directly (lines 419 and 441) and nothing else.
- Ruled out: a signature checked later by another party: the croupier's commit is checked in the same call that places the bet, so this is not a voided-signature finding.
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a proxy or unused implementation: the address runs its own code (not a proxy) and holds its own initialized state (owner and six signers).
- Ruled out: the two other addresses with the same code are not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
