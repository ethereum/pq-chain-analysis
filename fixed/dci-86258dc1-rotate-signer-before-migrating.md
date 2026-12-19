---
id: dci-86258dc1-rotate-signer-before-migrating
format: 2
title: 'Dci: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No signer was ever set; the stored signer is the zero address, so no signature can pass. The owner can set one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  name: Dci
  code: verified
  code_url: https://etherscan.io/address/0x86258dc153a718dd6c7e9f376c45767122b82435#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7aabd9c481a434f10cd84e8de7004106cd519678'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a signer with setSigner and open the sale before moving any signing account to real code; rotate the signer first.
evidence_level: source
checks:
- id: recover
  source: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  file: contracts/DCI.sol
  line: 255
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  file: contracts/DCI.sol
  line: 246
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-decl
  source: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  file: contracts/DCI.sol
  line: 49
  has: address signer;
  says: the signer is an internal variable with no getter
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: constructor-empty
  source: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  file: contracts/DCI.sol
  line: 53
  has: constructor() ERC721A("Dci", "DCI") {}
  says: the constructor takes no signer and sets none
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: layout-anchor-call
  call: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  fn: MAX_SUPPLY()(uint256)
  is: 4700
  says: the public MAX_SUPPLY reads 4700 at the block
  for:
  - notes
- id: layout-anchor-slot
  storage: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x000000000000000000000000000000000000000000000000000000000000125c'
  says: slot 10 holds the same 4700 as the getter, anchoring the layout that puts the signer at slot 21 after the packed flags
  for:
  - notes
- id: sibling-signer
  storage: '0xd73554941aeb80040ed551710d407f0d7af13fe0'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000015'
  is: '0x000000000000000000000000db1d03defa2a0c45aa907ae28e61f36f18053bce'
  says: the same code at the second Dci deployment holds its set signer at the same slot, confirming the layout
  for:
  - notes
- id: signer-zero
  storage: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000015'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer's storage slot holds the zero address at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: recover-zero
  source: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: if (signer == address(0)) {
  says: the recover helper treats a zero recovered address as an invalid signature, so no signature can match a zero stored signer
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-flag-call
  call: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  fn: isPublicSaleActive()(bool)
  is: false
  says: the public sale flag is false at the block, so mint reverts before its signature check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-flag-line
  source: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  file: contracts/DCI.sol
  line: 63
  has: require(isPublicSaleActive, "PUBLIC_MINT_IS_NOT_YET_ACTIVE");
  says: the isSecured(1) modifier that mint enters reverts while the flag is false
  for:
  - what
  - evidence-1
  - notes
- id: flag-setter
  source: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  file: contracts/DCI.sol
  line: 203
  has: function setPublicSaleStatus() external onlyOwner
  says: the owner can flip the sale flag and reopen the mint window
  for:
  - action
  - notes
- id: owner
  call: '0x86258dc153a718dd6c7e9f376c45767122b82435'
  fn: owner()(address)
  is: '0x7aabd9c481a434f10cd84e8de7004106cd519678'
  says: the owner is this live account at the block
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-live
  nonce: '0x7aabd9c481a434f10cd84e8de7004106cd519678'
  min: 1
  says: the owner's account has sent transactions (144), so it can set a signer and flip the flag
  for:
  - what
  - action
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAuthorized (DCI.sol:255) compares ECDSA.recover only with stored signer, no 1271 selector in code; onlyOwner setSigner (line 246) can rotate it, owner is a live EOA"
  claims: "2a97e99f642dd812412d1314dc53813686bd5afce1e9e29b5b1877e647b97c6d"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the constructor sets no signer and slot 23 holds the zero address, which OZ ECDSA.recover rejects, so no signature can pass; the owner can setSigner"
  claims: "4611f45912888e32a224393bed62c5d5c8549c7042ada753f23ebf0b14d36d07"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the constructor sets no signer and slot 21 holds the zero address, which OZ ECDSA.recover rejects, so no signature can pass; the owner can setSigner"
  claims: "747d194a0959720bcbc75a742feef021500d0ac8183a08d5021bfda0e8314a01"
related: []
---

## What happens

Dci checks an ECDSA signature in isAuthorized against the signer it keeps in storage, but no signer was ever set: the slot holds the zero address, so every signature fails. Burn is dead; mint is also gated by the sale flag. The owner can set a signer; then real code on that account breaks the calls.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x86258dc153a718dd6c7e9f376c45767122b82435#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; [mint and burn](https://etherscan.io/address/0x86258dc153a718dd6c7e9f376c45767122b82435#code) are the two signed entries.
- [setSigner](https://etherscan.io/address/0x86258dc153a718dd6c7e9f376c45767122b82435#code) changes the signer; only the owner can call it.
- The signer's slot holds the zero address at the block; the [constructor](https://etherscan.io/address/0x86258dc153a718dd6c7e9f376c45767122b82435#code) sets no signer, and OpenZeppelin's ECDSA.recover treats a zero recovered address as invalid.

## Reviewer notes

### Mechanism

isAuthorized (contracts/DCI.sol, line 250) recovers a signer on line 255 and tests it on line 255 against the signer it keeps in storage; mint (line 96) and burn (line 285) are the two entries that call it. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/DCI.sol, line 246) writes it; the constructor (line 53) takes none, so the slot has held the zero address since deployment. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: no signer was ever set — the constructor takes none and the internal signer (storage slot 21, anchored by the public MAX_SUPPLY at slot 10 and the second Dci deployment's set signer at the same slot) holds the zero address — and the recover helper treats a zero recovered address as invalid, so no signature can pass isAuthorized; burn reverts there for everyone, and mint is additionally shut by the sale flag (isPublicSaleActive false at block). The owner, an account without code that has sent transactions (144), can set a signer (setSigner, line 246) and flip the flag (setPublicSaleStatus, line 203); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds the stored signer is the zero address and states the owner's way to set one and reopen the sale; migration notice and rating stand.
