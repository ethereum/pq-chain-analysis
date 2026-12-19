---
id: mrdick-c92f859c-rotate-signer-before-migrating
format: 2
title: MRDICK mints stop if the signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints need the stored key's signature; the owner can replace that key or switch the check off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc92f859cafd2a82b44d96289ec2839a29f4e45d5'
  name: MRDICK
  code: verified
  code_url: https://etherscan.io/address/0xc92f859cafd2a82b44d96289ec2839a29f4e45d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xac4cd2811e5b8adbe9b69912bc0c384fbe322ced'
value:
  usd: 902
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signing key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc92f859cafd2a82b44d96289ec2839a29f4e45d5'
  file: contracts/MrDick.sol
  line: 46
  has: require(signer == signerAddress, "invalid signer");
  says: mint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc92f859cafd2a82b44d96289ec2839a29f4e45d5'
  file: contracts/MrDick.sol
  line: 177
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with plain ecrecover
  for:
  - what
- id: signcheck
  call: '0xc92f859cafd2a82b44d96289ec2839a29f4e45d5'
  fn: signCheck()(bool)
  is: true
  says: the signature check is on at the block
  for:
  - what
- id: setsigner
  source: '0xc92f859cafd2a82b44d96289ec2839a29f4e45d5'
  file: contracts/MrDick.sol
  lines:
  - 110
  - 112
  has: function setSigner(address _signerAddress) public onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-1
  - justification
- id: setcheck
  source: '0xc92f859cafd2a82b44d96289ec2839a29f4e45d5'
  file: contracts/MrDick.sol
  lines:
  - 114
  - 116
  has: function setSignCheck(bool _state) public onlyOwner {
  says: the owner can switch the signature check off
  for:
  - justification
- id: owner
  code: '0xac4cd2811e5b8adbe9b69912bc0c384fbe322ced'
  is: empty
  says: the owner is a key account that can call the owner functions
  for:
  - action
  - justification
- id: withdraw
  source: '0xc92f859cafd2a82b44d96289ec2839a29f4e45d5'
  file: contracts/MrDick.sol
  line: 142
  has: '(bool os, ) = payable(owner()).call{value: address(this).balance}("");'
  says: the ETH the contract holds goes to the owner
  for:
  - whose
- id: ownercall
  call: '0xc92f859cafd2a82b44d96289ec2839a29f4e45d5'
  fn: owner()(address)
  is: '0xac4cd2811e5b8adbe9b69912bc0c384fbe322ced'
  says: the owner at the block
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c92f859c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MRDICK (verified): every mint needs a signature from the one stored signer key 0x0420 (plain
    ecrecover, no ERC-1271, signature check on); the owner (key account) can call setSigner or setSignCheck. Sale
    open: not paused, 26 of 690 minted. The 0.5 ETH goes to the owner by withdraw (operator). Re-rated from LOW
    to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at the block back every claim: mint requires plain ecrecover to equal an owner-replaceable signerAddress while signCheck is on, and the owner is a live key account. A stored, rotatable signer key breaking only if its holder migrates is PQ-17, INFORMATIONAL, liveness, with a rotate-first action, as the rules say."
  claims: "2765773d620229bffb57ee1b86764998f6d7123ed0697bc01245fae63a392cca"
related: []
---

## What happens

This NFT sale mints only with a signature that recovers to a stored signer key, while the signature check is on, as it is now. If that key's account takes real code, every mint fails; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xc92f859cafd2a82b44d96289ec2839a29f4e45d5#code) requires the recovered address to equal signerAddress, which the owner sets with setSigner.

## Reviewer notes

### Mechanism

mint (lines 37-68) checks, while signCheck is true, that recover(hash, sig) equals signerAddress. recover (lines 151-179) calls ecrecover directly, with all gas, and has no ERC-1271 path. setSigner (lines 110-112) and setSignCheck (lines 114-116) are onlyOwner; the owner is an account with no code at the block. At the block the sale is not paused, presale is off, and 26 of 690 tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: recover has none (lines 151-179).
- Ruled out: fixed gas: ecrecover is called directly in Solidity (line 177), with all gas.
- Ruled out: a closed path: paused is false and supply 26 is below the cap of 690 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
