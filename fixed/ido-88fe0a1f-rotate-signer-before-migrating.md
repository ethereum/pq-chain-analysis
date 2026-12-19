---
id: ido-88fe0a1f-rotate-signer-before-migrating
format: 2
title: 'IDO: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The owner allows the sale no GameBoy tokens. Once it does, a signer with real code stops it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  name: IDO
  code: verified
  code_url: https://etherscan.io/address/0x88fe0a1ff03f710f121ab1de1565546877539b15#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd4c5fb797739f4ef316df5c0f14304f411469d5e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setEyewitness before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  file: contracts/IDO.sol
  line: 33
  has: require(ecrecover(keccak256(abi.encodePacked(nonce_, amount_, msg.sender)), v, r, s) == eyewitness, 'INVALID_S
  says: ido recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  file: contracts/IDO.sol
  line: 47
  has: function setEyewitness
  says: setEyewitness changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  fn: eyewitness()(address)
  is: '0x6f9990411b0c0596129784d8681f79272ac9d9a6'
  says: The signer it keeps in storage is 0x6f9990411b0c0596129784d8681f79272ac9d9a6 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6f9990411b0c0596129784d8681f79272ac9d9a6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: payout-line
  source: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  file: contracts/IDO.sol
  line: 38
  has: GameBoy.safeTransferFrom(owner(), msg.sender, gameBoyAmount);
  says: ido pays the buyer GameBoy tokens drawn from the owner's balance, after the signature check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: gameboy
  call: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  fn: GameBoy()(address)
  is: '0x95697b2c78a32ae47cc172ccf91648cee169ef81'
  says: the GameBoy token the sale pays out
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  fn: owner()(address)
  is: '0xd4c5fb797739f4ef316df5c0f14304f411469d5e'
  says: the owner whose GameBoy balance the sale draws on
  for:
  - what
  - action
  - evidence-3
  - notes
- id: allowance-zero
  call: '0x95697b2c78a32ae47cc172ccf91648cee169ef81'
  fn: allowance(address,address)(uint256)
  args:
  - '0xd4c5fb797739f4ef316df5c0f14304f411469d5e'
  - '0x88fe0a1ff03f710f121ab1de1565546877539b15'
  is: '0'
  says: the owner allows the sale no GameBoy tokens at the block, so every purchase fails
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: owner-code
  code: '0xd4c5fb797739f4ef316df5c0f14304f411469d5e'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xd4c5fb797739f4ef316df5c0f14304f411469d5e'
  min: 1
  says: the owner has sent transactions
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: IDO.sol:33 checks the ecrecover result against the stored eyewitness and has no ERC-1271 path; the owner-only setEyewitness (line 47) replaces it; eyewitness is 0x6f99\u2026d9a6, which has no code."
  claims: "76aee7f946d014fa1e14108fdb57c38499663c0dc18e4407db0445d6ce7b954b"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner's GameBoy allowance to the sale is 0 so ido fails; owner can approve; setEyewitness onlyOwner; ecrecover vs eyewitness (IDO.sol:33)"
  claims: "398f76bb515893c9b776305995126906c6b256482b4fbf68e62cc9f290d955f6"
related: []
---

## What happens

IDO's sale, ido, is dormant: it pays GameBoy tokens from the owner's balance and the owner allows it none. If the owner approves it, purchases need the stored signer's ECDSA signature and fail if that signer takes real code; EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [ido](https://etherscan.io/address/0x88fe0a1ff03f710f121ab1de1565546877539b15#code) checks an ECDSA signature against the stored signer, then pays GameBoy tokens drawn from the owner's balance.
- [setEyewitness](https://etherscan.io/address/0x88fe0a1ff03f710f121ab1de1565546877539b15#code) replaces the signer; only the owner can call it.
- The owner [0xd4c5…9d5e](https://etherscan.io/address/0xd4c5fb797739f4ef316df5c0f14304f411469d5e), an account without code, allows the sale no GameBoy tokens.

## Reviewer notes

### Mechanism

ido (contracts/IDO.sol, line 30) recovers a signer on line 33 and tests it on line 33 against the signer it keeps in storage (eyewitness() returns 0x6f9990411b0c0596129784d8681f79272ac9d9a6). Neither isValidSignature selector is in the code, so that account is never asked. setEyewitness (contracts/IDO.sol, line 47) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the owner's GameBoy allowance to this contract is 0, so line 38 reverts on every purchase. The owner, an account without code that has sent transactions, can approve the sale on the GameBoy token; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the owner's GameBoy allowance of 0 and the approval that reopens it; migration notice and rating stand.
