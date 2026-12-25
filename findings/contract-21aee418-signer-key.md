---
id: contract-21aee418-signer-key
format: 2
title: "Token bridge pays claims on any listed relayer's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "Any forged relayer key claims the tokens held; the owner can change relayers, not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x21aee418d36a7b856209c403f09118e7f3934331"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x21aee418d36a7b856209c403f09118e7f3934331#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0x21aee418d36a7b856209c403f09118e7f3934331"
  has: "9160809060015afa15"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for:
  - evidence-1
  - what
- id: "prefix"
  bytecode: "0x21aee418d36a7b856209c403f09118e7f3934331"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: "the claim hash is signed as an Ethereum signed message, an ECDSA signature by a key"
  for:
  - evidence-1
- id: "relayer-check"
  bytecode: "0x21aee418d36a7b856209c403f09118e7f3934331"
  has: "5b6001600160a01b0316600090815260036020526040902090565b610ce756"
  says: "the recovered address is looked up in the relayer mapping at slot 3 and the claim reverts if it is not set"
  for:
  - evidence-1
  - what
- id: "transfer"
  bytecode: "0x21aee418d36a7b856209c403f09118e7f3934331"
  has: "5b6001600160a01b031690610c51813384610d5956"
  says: "after the check the claim transfers the token amount to the caller"
  for:
  - evidence-1
  - what
- id: "set-relayer"
  bytecode: "0x21aee418d36a7b856209c403f09118e7f3934331"
  has: "610636610725565b60018060a01b0316600052600360205260406000209060ff801983541691151516179055"
  says: "setRelayer passes the onlyOwner check and writes the relayer mapping at slot 3"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  call: "0x21aee418d36a7b856209c403f09118e7f3934331"
  fn: "owner()(address)"
  args: []
  is: "0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "owner-relayer"
  call: "0x21aee418d36a7b856209c403f09118e7f3934331"
  fn: "isRelayer(address)(bool)"
  args: ["0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558"]
  is: true
  says: "the owner is itself a relayer"
  for:
  - evidence-2
  - what
- id: "owner-eoa"
  code: "0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - notes
  - what
- id: "not-paused"
  call: "0x21aee418d36a7b856209c403f09118e7f3934331"
  fn: "paused()(bool)"
  args: []
  is: false
  says: "claims are not paused at the block"
  for:
  - notes
  - what
- id: "usdc-supported"
  call: "0x21aee418d36a7b856209c403f09118e7f3934331"
  fn: "supportedTokens(address)(bool)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: true
  says: "USDC is a supported token"
  for:
  - notes
  - what
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x21aee418d36a7b856209c403f09118e7f3934331"]
  is: "380741"
  says: "the contract holds 0.380741 USDC"
  for:
  - notes
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: any stored relayer key pays a claim, not paused, USDC supported, owner key sets relayers; MEDIUM per step 3."
  claims: "e79dfa339092b84ad8c4d60e116bfa4fc94fca563f2fd4e5b53d4ffb865cfa57"
related:
- contract-21aee418-rotate-signer-before-migrating
---

## What happens

This bridge pays a claim when an address on its relayer list has signed it with ECDSA; the owner is one of them. A quantum attacker who derives one relayer's key can claim the tokens the bridge holds.

## Evidence

- The [claim function](https://etherscan.io/address/0x21aee418d36a7b856209c403f09118e7f3934331#code) recovers an ECDSA signature and pays only if the signer is a stored relayer.
- Its [owner](https://etherscan.io/address/0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558) is a relayer and can add or remove relayers with setRelayer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. claimTokens(address,uint256,bytes32,bytes) (selector 0x1811fbb4) is nonReentrant and whenNotPaused, requires the token to be supported (mapping at slot 2), a non-zero amount and an unused nonce (mapping at slot 4). It hashes the packed token, caller, amount and nonce, adds the eth_sign prefix, requires a 65-byte signature and calls the ecrecover precompile with all remaining gas. It then requires the recovered address to be set in the relayer mapping at slot 3 (revert text in Turkish: only the bridge's authorities may approve), marks the nonce used and transfers the amount of the token to the caller. setRelayer(address,bool) (0xecd8dc3a) is onlyOwner and writes slot 3; setSupportedToken and addSupportedToken write slot 2. lockTokens(address,uint256,bool) pulls tokens from the caller with transferFrom and emits an event. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to. At the block claims are not paused, USDC is a supported token and the contract holds a little of it; the owner, a key account, is a relayer.

### Checks

- eth_getCode at block 26,700,000: 3,705 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x41f09d10ecd0eca538ddb42cbb3ce3cf2d496558
- Sourcify and Routescan for 0x21aee418d36a7b856209c403f09118e7f3934331: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, a supported token and its balance, and the owner read at the block; MEDIUM kept (exposure rubric, step 3: relayers can only be other keys, so the fix is a new deployment).