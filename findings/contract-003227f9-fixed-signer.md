---
id: contract-003227f9-fixed-signer
format: 2
title: Signed paid mint stops if its fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  code: bytecode
  code_url: https://etherscan.io/address/0x003227f9ae0460385f929b1f6e87292c6c0d16f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9854cec92898fc11c9723642213daf230b5972d9'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code while signed mints are wanted, or first deploy a new contract
  with a new signer.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  has: 90916106f1565b1673923c462ac26ac8dab25ba059aa0133e385f75421036104b4578280f3
  says: the recovered address is compared with the constant 0x923c…5421; on a match the call returns, else it jumps
    to a revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject
  call: '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  data: '0x3aee4948000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x5cd5d233'
  says: signedMint with a valid signature from another key reverts with the wrong-signer error
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: recover
  bytecode: '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  has: 600093849182805260015afa15
  says: the signature is recovered by a static call to the precompile 0x01 with all remaining gas
  for:
  - what
- id: dispatch
  bytecode: '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  has: 3560e01c9081631854dc7a14610566575080633aee49481461030b57806351cff8d914610238578063715018a6146101b75780638da5cb5b146101805763f2fde38b1461006557600080fd
  says: the dispatcher knows six selectors (type hash, signedMint, withdraw, three ownership ones) and reverts on
    any other
  for:
  - action
  - evidence-2
  - what
- id: no-proxy
  storage: '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - what
- id: withdraw
  bytecode: '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  has: 6102576105a0565b61025f6105c8565b73ffffffffffffffffffffffffffffffffffffffff4791165af1
  says: withdraw checks the owner, then sends the contract's whole balance to the given address with all gas
  for:
  - evidence-2
  - justification
  - whose
- id: owner
  call: '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  fn: owner()(address)
  args: []
  is: '0x9854cec92898fc11c9723642213daf230b5972d9'
  says: the owner is 0x9854…72d9
  for:
  - justification
  - whose
- id: owner-nonce
  nonce: '0x9854cec92898fc11c9723642213daf230b5972d9'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x003227f9ae0460385f929b1f6e87292c6c0d16f3'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: signer-nonce
  nonce: '0x923c462ac26ac8dab25ba059aa0133e385f75421'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - what
- id: signer-code
  code: '0x923c462ac26ac8dab25ba059aa0133e385f75421'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: "who-sends"
  call: "0x003227f9ae0460385f929b1f6e87292c6c0d16f3"
  data: "0x3aee4948000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x5cd5d233"
  says: "any account can send signedMint: a stranger's call reaches the comparison with the signer"
  from: "0x00000000000000000000000000000000000000aa"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-003227f9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: payable signedMint accepts a payment only when the recovered signer (all
    gas) equals the constant 0x923c...5421 (no code, nonce 0), no setter, no ERC-1271; the live owner withdraws
    ETH without a signature, so nothing locks. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter
    agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified contract: payable signedMint accepts a payment only when the recovered signer (all gas) equals the constant 0x923c...5421 (no code, nonce 0), no setter, no ERC-1271; the live owner withd..."
  claims: "91570ed7556529f6eb0ef4ecd45f16c6a7033c99573517a8a4dc424af1677c68"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "8709ca5026dff44805f8c085b630c45761f44e8905b71049a88939fd99d37239"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: the buyer sends the signed mint, the signer is fixed and no direct call replaces it, so the refused buyer can't make the key vouch: third-party. The who-sends check passes."
  claims: "140949f190aa2783ed64a955cc5626a720ce78bef93b32ddf75b653240e34643"
related: []
---

## What happens

signedMint accepts a payment only with a signature from one signer address fixed in the code; no function replaces it. If that account takes real code, every signedMint reverts. Minters cannot make it vouch. Nothing pauses it; it holds no ETH, and the signer has never sent a transaction.

## Evidence

- The [deployed code](https://etherscan.io/address/0x003227f9ae0460385f929b1f6e87292c6c0d16f3#code) compares the recovered signer with the constant 0x923c…5421 and reverts otherwise.
- Its [six functions](https://etherscan.io/address/0x003227f9ae0460385f929b1f6e87292c6c0d16f3#code) are signedMint, its type hash, an owner's withdraw and three ownership functions; none sets the signer.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. signedMint(address,uint8,bytes32,uint256,bytes) (0x3aee4948) is payable: it reverts with 0x0819bdcd past the deadline, hashes an EIP-712 struct (type hash 0xb270…d1eb, the three arguments, the deadline and msg.value) under a constant domain separator, recovers the signer through the precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x915), and returns with nothing else done if the result equals the constant 0x923c462ac26ac8dab25ba059aa0133e385f75421 (PUSH20 then SUB at 0x497); otherwise it reverts with 0x5cd5d233. The dispatcher has six selectors: SIGNED_ACTION_TYPEHASH, signedMint, withdraw(address), renounceOwnership, owner, transferOwnership. withdraw is owner-only (slot 0 compared with CALLER) and sends the whole balance with all gas. No proxy slot; the only SSTORE writes the owner. Under EIP-8151 the recovery returns nothing once the signer account has real code, so the comparison fails for every payment. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the recovery: the precompile gets all remaining gas (GAS before STATICCALL), so no separate fixed-gas issue exists here; the registry has no other row for this address.
- Ruled out: an ERC-1271 or other second path for a signer with code: the dispatcher has no such function and the recovered address is only compared with the constant.
- Ruled out: a closed path: there is no pause, sale end or switch in the code; any caller with a valid signature before its deadline can pay, so the path stays open as long as the signer key signs.
- Ruled out: locked funds: withdraw lets the owner 0x9854…72d9 (an account with 112 transactions) take the whole balance without any signature; the balance is 0 at the block.
- Ruled out: dormancy from use: the study lists no calls in the 90 days to the block, but signedMint emits no event, so its use cannot be read from logs; the card does not claim it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: a `who-sends` check added, as the reader of #4932 asked (#4903).
