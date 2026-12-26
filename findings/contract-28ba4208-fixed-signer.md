---
id: contract-28ba4208-fixed-signer
format: 2
title: Holder reward claims wait on the operator's fixed signer key vouching
status: confirmed
severity: CRITICAL
justification: Holders' rewards leave only on the fixed signer's signature; holders cannot make that account vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6#code
  proxy_of: "0xe79f98f013367d06b85542d1d8eab2ca0a84760a"
  copies: 10
  family: bd565c41dabf81e9da1fbe0c649f8a45
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: Keep the signer account 0x240a…948d free of real code (an EIP-7702 delegation is fine), or move holders to a new
  deployment first.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 6009546001600160a01b0390811691160361105e57
  says: the recovered address is compared with the address in slot 9 and the call jumps to a revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: invalid-proof
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 6c24b73b30b634b210383937b7b360991b
  says: the revert the comparison jumps to carries the reason Invalid proof
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xe79f98f013367d06b85542d1d8eab2ca0a84760a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: claim-proof
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  fn: claim()()
  args: []
  reverts_with: '0xf570d268'
  says: claim() without a signature reverts with ProofRequired()
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  fn: authorizedSigner()(address)
  args: []
  is: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  says: the stored signer is 0x240acf16
  for:
  - action
  - evidence-2
  - what
- id: slot9
  storage: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  slot: '0x9'
  is: '0x000000000000000000000000240acf16b5401e2edb543b798aca6bc3041b948d'
  says: slot 9, which the comparison reads, holds the signer
  for:
  - evidence-2
  - what
- id: creator
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  fn: creator()(address)
  args: []
  is: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  says: the creator the clone pays is the same address as the signer
  for:
  - action
- id: initialized
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  fn: initialized()(bool)
  args: []
  is: true
  says: the clone is initialized
  for:
  - evidence-2
  - what
- id: init-closed
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  data: '0xb2d4557f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Already initialized
  says: initialize, the only function that writes the signer, can no longer run
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x240acf16b5401e2edb543b798aca6bc3041b948d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer is an account with an EIP-7702 delegation, not real code, so it still signs under the change
  for:
  - action
  - what
- id: collection-of
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  fn: collection()(address)
  args: []
  is: '0x5948d1538929cc79bab3b942b85f8352cdddb883'
  says: the clone serves the collection at 0x5948d153
  for:
  - what
- id: collection
  call: '0x5948d1538929cc79bab3b942b85f8352cdddb883'
  fn: name()(string)
  args: []
  is: Divit Bridge Collection
  says: the collection whose holders the clone pays is named Divit Bridge Collection
  for:
  - what
- id: pool
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  fn: poolBalance()(uint256)
  is: 750000000000001
  says: the clone holds 0.00075 ETH
  for:
  - whose
- id: creator-owed
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  fn: creatorPending()(uint256)
  is: 0
  says: nothing of it is owed to the creator
  for:
  - whose
- id: protocol-owed
  call: '0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6'
  fn: protocolPending()(uint256)
  is: 0
  says: nothing of it is owed to the protocol
  for:
  - whose
- id: supply
  call: '0x5948d1538929cc79bab3b942b85f8352cdddb883'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens of the collection exist, so two rewards shares
  for:
  - notes
- id: max-supply
  call: '0x5948d1538929cc79bab3b942b85f8352cdddb883'
  fn: maxSupply()(uint256)
  is: 10000
  says: the collection can grow to 10,000 tokens
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone with no upgrade; holders send the claim, which needs the signer stored once at initialization; rewards are the holders' (nothing owed to creator or protocol); dormant, a transfer revives it"
  claims: "058a4c3cc47d61f8da295343c27582c967f6cd76910896b4b2352d21f0fa45c7"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "0cb100d88060880ff6e758685810d00b4da6ad1e4cca93e68ee830b2e05e3d22"
related:
- contract-0d0ae4c4-fixed-signer
---

## What happens

This clone pays holders of an NFT collection their rewards only on a claim signed by one stored signer, recovered with ECDSA. The signer was set once, at initialization, and nothing replaces it; holders cannot make its account vouch once it takes code that does not.

## Evidence

- [The code](https://etherscan.io/address/0xe79f98f013367d06b85542d1d8eab2ca0a84760a#code) reverts "Invalid proof" unless the recovered address is the stored signer; claim() without a proof reverts.
- [This clone](https://etherscan.io/address/0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6#readContract) stores signer 0x240a…948d, and initialize now reverts "Already initialized".

## Reviewer notes

### Mechanism

Same code as the card contract-0d0ae4c4-fixed-signer; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: collection-of 0x5948d1538929cc79bab3b942b85f8352cdddb883; collection Divit Bridge Collection.

### Checks

- Who holds the rewards at the block: token 1 belongs to the collection contract itself, whose share is what the clone still holds; token 2 belongs to the signer's own account, which has claimed. So no other holder waits on the signer today. The path is dormant, not closed: a transfer of token 2 or a new mint (2 of 10,000 exist) gives another holder a claim.
- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xe79f98f013367d06b85542d1d8eab2ca0a84760a (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x28ba4208fbd8cda36a18da781bd1e2d68bbf0ef6: not verified
- Sourcify and Routescan for 0xe79f98f013367d06b85542d1d8eab2ca0a84760a: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $1

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of contract-0d0ae4c4-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142): whose filled, the collection's address and name corrected, the holders read.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
