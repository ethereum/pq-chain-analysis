---
id: vvvvctokendistributor-fae502ab-fixed-signer
format: 2
title: 'VVV venture token claims stop if the fixed signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claimants need the fixed signer''s signature to be paid; they can''t make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  name: VVVVCTokenDistributor
  code: verified
  code_url: https://etherscan.io/address/0xfae502ab8fa48189e6037b9b20b810a54d8cec76#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 373
impact: liveness
unfixed: third-party
action: 'Deploy a distributor with a new signer, or send the tokens directly, before the signer''s account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: contracts/vc/VVVVCTokenDistributor.sol
  line: 201
  has: address recoveredAddress = ECDSA.recover(digest, _params.signature);
  says: _isSignatureValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: contracts/vc/VVVVCTokenDistributor.sol
  line: 203
  has: bool isSigner = recoveredAddress == signer;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: contracts/vc/VVVVCTokenDistributor.sol
  line: 97
  has: signer = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  fn: signer()(address)
  is: '0x3ac623f67553d95322f671ced24877f719b5ae7e'
  says: A signer fixed at deployment is 0x3ac623f67553d95322f671ced24877f719b5ae7e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3ac623f67553d95322f671ced24877f719b5ae7e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x593009af534f0df3899c39b8479296bd3881c00ab653ba60b0513f8100cbaf4f'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: 'contracts/vc/VVVVCTokenDistributor.sol'
  lines: [186, 188]
  has: 'msg.sender,'
  says: 'the signed claim names the caller, so the claimant sends it'
  for:
  - what
  - justification
  - notes
- id: pays-out
  source: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  file: 'contracts/vc/VVVVCTokenDistributor.sol'
  lines: [133, 136]
  has: 'projectToken.safeTransferFrom('
  says: 'claim moves project tokens from the named wallets to the caller'
  for:
  - what
  - evidence-1
- id: open
  call: '0xfae502ab8fa48189e6037b9b20b810a54d8cec76'
  fn: 'claimIsPaused()(bool)'
  is: false
  says: 'claims are not paused at the block'
  for:
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim binds msg.sender and needs the constructor-set signer; claimants lose the payout from the team's wallets"
  claims: "c31fe79b75c6c057eba73fc32b3fd38b6c865e41293abd1ae0c8a20d50a20f59"
related: []
---

## What happens

This distributor pays project tokens from the team's wallets to investors who show a claim signed by a key set at deployment. No function replaces that key. If its account takes real code, claims fail and the tokens stay in the team's wallets. Claimants can't make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0xfae502ab8fa48189e6037b9b20b810a54d8cec76#code) recovers the signature with ECDSA, requires the fixed signer, and moves tokens from the named wallets to the caller.
- The signer is written [at deployment](https://etherscan.io/address/0xfae502ab8fa48189e6037b9b20b810a54d8cec76#code); no function writes it afterwards, and the code never asks that account.
- The signer at the block is [0x3ac6…ae7e](https://etherscan.io/address/0x3ac623f67553d95322f671ced24877f719b5ae7e), an account without code; claims are not paused.

## Reviewer notes

### Mechanism

claim (contracts/vc/VVVVCTokenDistributor.sol 105-149) checks the pause, the nonce of the KYC address and _isSignatureValid (179-206), which hashes msg.sender with the claim, recovers the signer with ECDSA (201) and requires it to equal signer (203), written only in the constructor (97). It then moves project tokens by safeTransferFrom from the wallets named in the claim to msg.sender (132-138); the contract holds none itself. The team can still send tokens from those wallets directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so claim reverts; an EIP-7702 delegation still recovers. The claimant sends the call and the contract never calls the signer, so its code cannot run first and vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: claimants lose and cannot make the key vouch, and no direct call replaces it.
