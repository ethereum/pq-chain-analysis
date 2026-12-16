---
id: delegatestaking-f0dd9e28-signed-shortcut-lost
format: 2
title: Delegation signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves its account to real code loses the signed delegation; the direct delegate call
  is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0dd9e28577d7ef943d574af35f1aa1c0d6446a7'
  name: DelegateStaking
  code: verified
  code_url: https://etherscan.io/address/0x48adfe2bb4813831f5a3ac5300e57c8a931c556c#code
  proxy_of: '0x48adfe2bb4813831f5a3ac5300e57c8a931c556c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x164dbadbecac8d7986677d410c0f225d2721a08d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: sig-hdr
  source: '0x48adfe2bb4813831f5a3ac5300e57c8a931c556c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 165
  has: function delegateBySig(
  says: the signed function's header
  for:
  - evidence-1
  - what
- id: sig-body
  source: '0x48adfe2bb4813831f5a3ac5300e57c8a931c556c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 165
  - 184
  has: address signer = ECDSA.recover(
  says: the whole signed function recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x48adfe2bb4813831f5a3ac5300e57c8a931c556c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: sig-act
  source: '0x48adfe2bb4813831f5a3ac5300e57c8a931c556c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 183
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct-hdr
  source: '0x48adfe2bb4813831f5a3ac5300e57c8a931c556c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 157
  has: function delegate(address delegatee) public virtual {
  says: the direct delegate function's header
  for:
  - evidence-2
  - justification
  - what
- id: direct-act
  source: '0x48adfe2bb4813831f5a3ac5300e57c8a931c556c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 159
  has: _delegate(account, delegatee);
  says: the direct call delegates for the caller
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x48adfe2bb4813831f5a3ac5300e57c8a931c556c'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: slot
  storage: '0xf0dd9e28577d7ef943d574af35f1aa1c0d6446a7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000048adfe2bb4813831f5a3ac5300e57c8a931c556c'
  says: the proxy's EIP-1967 implementation slot holds the implementation
  for:
  - proxy_of
- id: supply
  call: '0xf0dd9e28577d7ef943d574af35f1aa1c0d6446a7'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: total supply reads 10^22
  for:
  - what
- id: valid-sig
  call: '0xf0dd9e28577d7ef943d574af35f1aa1c0d6446a7'
  data: '0xc3cda5200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b8c4e2188402167847b09aea09e4bb2822f7d173f6243bcd28d020a79d777ac7b3ec9590adcefd9c5acaef349bfb1e87056c93258d28b5f10b8146d60417bc80a'
  is: ''
  says: a call with a throwaway key's valid signature, nonce 0 and a far expiry returns
  for:
  - what
- id: bad-nonce
  call: '0xf0dd9e28577d7ef943d574af35f1aa1c0d6446a7'
  data: '0xc3cda5200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b8c4e2188402167847b09aea09e4bb2822f7d173f6243bcd28d020a79d777ac7b3ec9590adcefd9c5acaef349bfb1e87056c93258d28b5f10b8146d60417bc80a'
  reverts: true
  says: the same call with nonce 1 reverts
  for:
  - what
- id: direct-call
  call: '0xf0dd9e28577d7ef943d574af35f1aa1c0d6446a7'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000002'
  is: ''
  says: delegate called from the throwaway key's address returns
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xf0dd9e28, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder who moves its account to real code loses the signed delegation;
    the direct delegate call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (VotesUpgradeable.sol:165-184) recovers via ECDSA.recover/ecrecover and delegates for the signer; direct delegate (157-159) does the same act; valid-sig returns, so live."
  claims: "c81f771047ca9c2b7394aada6bd3874e5cf172ed5d3c7b6709aa4487fa74fb95"
related: []
---

## What happens

delegateBySig recovers its signer with ECDSA and delegates that signer's votes. The code holds no ERC-1271 isValidSignature selector. A holder whose account takes real code loses this path; direct delegate is declared. Total supply reads 10000000000000000000000; a valid-signature call returns.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x48adfe2bb4813831f5a3ac5300e57c8a931c556c#code) recovers the signer with ECDSA and delegates for it.
- [delegate](https://etherscan.io/address/0x48adfe2bb4813831f5a3ac5300e57c8a931c556c#code) delegates for the caller.

## Reviewer notes

### Mechanism

sig-body reads the whole signed function; ecdsa shows the recovery; sig-act delegates for the recovered signer; direct-hdr and direct-act are the direct call. valid-sig returns and bad-nonce reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271 reads the implementation's code for the isValidSignature selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
