---
id: nyxnft-1c62ede5-rotate-signer-before-migrating
format: 2
title: 'NyxNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c62ede54d41ff56e804ca54dc68327457c4dff5'
  name: NyxNFT
  code: verified
  code_url: https://etherscan.io/address/0x1c62ede54d41ff56e804ca54dc68327457c4dff5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9cc8c097251d71f68f674c0f4d2c86fb170e7bcd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1c62ede54d41ff56e804ca54dc68327457c4dff5'
  file: main_erc1155_nft_smart_contract/nyx_nft_V3_prod.sol
  line: 281
  has: recoverSigner(v, r, s, nonce, deadline) == signer_address,
  says: isWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c62ede54d41ff56e804ca54dc68327457c4dff5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c62ede54d41ff56e804ca54dc68327457c4dff5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1c62ede54d41ff56e804ca54dc68327457c4dff5'
  file: main_erc1155_nft_smart_contract/nyx_nft_V3_prod.sol
  line: 213
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1c62ede54d41ff56e804ca54dc68327457c4dff5'
  fn: signer_address()(address)
  is: '0x8fd261f08991619c2c0ad36b3a73e8f874bb5372'
  says: The signer it keeps in storage is 0x8fd261f08991619c2c0ad36b3a73e8f874bb5372 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8fd261f08991619c2c0ad36b3a73e8f874bb5372'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isWhitelist (line 281) compares ecrecover with stored signer_address; owner-only setSignerAddress (line 213) replaces it; signer 0x8fd2\u20265372 has no code; no 1271 selector."
  claims: "0858f8aeb063e72d5dc86a2a223ff100b24bc977307ddd9c8c92c583cf3c5e7f"
related: []
---

## What happens

NyxNFT checks an ECDSA signature in isWhitelist and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [isWhitelist](https://etherscan.io/address/0x1c62ede54d41ff56e804ca54dc68327457c4dff5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x1c62ede54d41ff56e804ca54dc68327457c4dff5#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8fd2…5372](https://etherscan.io/address/0x8fd261f08991619c2c0ad36b3a73e8f874bb5372), an account without code.

## Reviewer notes

### Mechanism

isWhitelist (main_erc1155_nft_smart_contract/nyx_nft_V3_prod.sol, line 275) recovers a signer on line 281 and tests it on line 281 against the signer it keeps in storage (signer_address() returns 0x8fd261f08991619c2c0ad36b3a73e8f874bb5372). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (main_erc1155_nft_smart_contract/nyx_nft_V3_prod.sol, line 213) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
