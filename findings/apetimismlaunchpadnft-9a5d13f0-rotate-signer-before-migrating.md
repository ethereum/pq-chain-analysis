---
id: apetimismlaunchpadnft-9a5d13f0-rotate-signer-before-migrating
format: 2
title: 'ApetimismLaunchpadNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Buyers mint only on the stored signer's signature, and only that signer's own signature can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  name: ApetimismLaunchpadNFT
  code: verified
  code_url: https://etherscan.io/address/0x9a5d13f075f863fa5e0bafeae8d63de6a657d412#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbae3bad311a211dbc19c14a5d2995a9a4741abc7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Replace the signer with setSignerAddressFromSignature before moving the current signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  file: ApetimismLaunchpadNFT.sol
  line: 400
  has: if (_recoverAddress(data, v, r, s) != signerAddress)
  says: _validateNonceAndSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  file: ApetimismLaunchpadNFT.sol
  line: 379
  has: function setSignerAddressFromSignature
  says: setSignerAddressFromSignature changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  fn: signerAddress()(address)
  is: '0x6ceb04afe583f03f599188f5c475fe74069ab34d'
  says: The signer it keeps in storage is 0x6ceb04afe583f03f599188f5c475fe74069ab34d at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6ceb04afe583f03f599188f5c475fe74069ab34d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: still-runs
  call: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  data: '0x6c22e06e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: 'a mint with a wrong signature passes the round test and gets as far as the signature test (InvalidSignature)'
  for: [notes]
- id: round-open
  call: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  fn: currentRound()(uint256)
  is: '1'
  says: 'a round is open'
  for: [notes]
- id: supply-left
  call: '0x9a5d13f075f863fa5e0bafeae8d63de6a657d412'
  fn: mintableLeft()(uint256)
  is: '299997211'
  says: 'tokens left to mint'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSignerAddressFromSignature (line 379) and mint both go through _validateNonceAndSignature (397-401), which accepts only signerAddress; no owner setter for it; a mint reaches the signature test."
  claims: "298febef47bf788e0857142e173436461a242cf1bda0ea2845e38949e2dd0a08"
related: []
---

## What happens

ApetimismLaunchpadNFT checks an ECDSA signature in _validateNonceAndSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddressFromSignature changes the signer.

## Evidence

- [_validateNonceAndSignature](https://etherscan.io/address/0x9a5d13f075f863fa5e0bafeae8d63de6a657d412#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddressFromSignature](https://etherscan.io/address/0x9a5d13f075f863fa5e0bafeae8d63de6a657d412#code) changes the signer.
- The signer at the block is [0x6ceb…b34d](https://etherscan.io/address/0x6ceb04afe583f03f599188f5c475fe74069ab34d), an account without code.

## Reviewer notes

### Mechanism

_validateNonceAndSignature (ApetimismLaunchpadNFT.sol, line 397) recovers a signer on line 400 and tests it on line 400 against the signer it keeps in storage (signerAddress() returns 0x6ceb04afe583f03f599188f5c475fe74069ab34d). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddressFromSignature (ApetimismLaunchpadNFT.sol, line 379) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed functions can still run. mint needs an open round and supply left: the round reads 1, and 299,997,211 tokens are left. setSignerAddressFromSignature has no window at all. It last recovered a signature on record on 2023-10-29, recovering 0x6ceb…b34d; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read: unfixed third-party: buyers lose the mint and cannot make the signer vouch, and only its own signature replaces it; nothing locks (the owner withdraws), so it stays INFORMATIONAL.
