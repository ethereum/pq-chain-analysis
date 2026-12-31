---
id: riemannnft-5e7655cf-rotate-signer-before-migrating
format: 2
title: 'RiemannNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee'
  name: RiemannNFT
  code: verified
  code_url: https://etherscan.io/address/0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecd9e8cd4981c49f327ebce001fe2de61485a7cc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Replace the signer with changeAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee'
  file: RiemannNFT.sol
  line: 2067
  has: 'require(ECDSA.recover(_hashTypedDataV4(structHash), v, r, s) == admin, "RiemannNFT: invalid sig");'
  says: _verifySiganture recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee'
  file: RiemannNFT.sol
  line: 2021
  has: function changeAdmin
  says: changeAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee'
  fn: admin()(address)
  is: '0xecd9e8cd4981c49f327ebce001fe2de61485a7cc'
  says: The signer it keeps in storage is 0xecd9e8cd4981c49f327ebce001fe2de61485a7cc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xecd9e8cd4981c49f327ebce001fe2de61485a7cc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: still-runs
  call: '0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee'
  data: '0xfc6180710000000000000000000000007e57000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: 'RiemannNFT: invalid sig'
  says: 'a mint with a wrong signature gets as far as the signature test, the first thing mint does'
  for: [notes]
- id: minted
  call: '0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'no token exists'
  for: [notes]
- id: setter-gate
  source: "0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee"
  file: "RiemannNFT.sol"
  line: 2023
  has: "_verifySiganture(structHash, v, r, s);"
  says: "changeAdmin needs the current signer's signature"
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySiganture (RiemannNFT.sol:2067) accepts only ECDSA from stored admin 0xecd9\u2026a7cc (no code), no 1271 selector; changeAdmin (line 2021) is the only writer and needs that signature."
  claims: "af91d933a185e8ffa7a98515b91160270ae78dde0d822b6cf84f2136f8994076"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and changeAdmin both need the stored key's ECDSA signature, with no ERC-1271 path. mint takes any caller and is free, so a halt locks no money: third-party, INFORMATIONAL."
  claims: "62c671c15117f3ca8eb57da51f0129610d15f6f2a1f403d00dbefbdbbed33837"
related: []
---

## What happens

RiemannNFT checks an ECDSA signature in _verifySiganture and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeAdmin replaces the signer, only with that signer's own signature.

## Evidence

- [_verifySiganture](https://etherscan.io/address/0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeAdmin](https://etherscan.io/address/0x5e7655cf936f7ba811a9e09e8c732c73dcd3bdee#code) replaces the signer, and asks for that signer's own signature.
- The signer at the block is [0xecd9…a7cc](https://etherscan.io/address/0xecd9e8cd4981c49f327ebce001fe2de61485a7cc), an account without code.

## Reviewer notes

### Mechanism

_verifySiganture (RiemannNFT.sol, line 2066) recovers a signer on line 2067 and tests it on line 2067 against the signer it keeps in storage (admin() returns 0xecd9e8cd4981c49f327ebce001fe2de61485a7cc). Neither isValidSignature selector is in the code, so that account is never asked. changeAdmin (RiemannNFT.sol, line 2021) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed functions can still run: mint and changeAdmin have no window, cap or pause (check `still-runs`). No token has been minted yet. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read: unfixed third-party: recipients lose the free mint and cannot make the admin vouch, and only its own signature replaces it; nothing locks, so it stays INFORMATIONAL.
- 2026-12-31: says who may replace the signer; confirmed (#6858).
