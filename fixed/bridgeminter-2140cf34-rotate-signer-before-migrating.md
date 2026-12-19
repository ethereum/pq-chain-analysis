---
id: bridgeminter-2140cf34-rotate-signer-before-migrating
format: 2
title: Bridge minting stops if its approver or notary key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approver or notary account moves to real code; the owner can replace either key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  name: BridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the approver or notary key with setApprover or setNotary before moving that key's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  file: bridge_minter.sol
  line: 130
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: both
  source: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  file: bridge_minter.sol
  lines:
  - 86
  - 87
  has: require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));
  says: bridge requires a matching signature from both the approver and the notary
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  file: bridge_minter.sol
  line: 90
  has: IMinter(tokenAddress).mint(sender, bridgedAmount);
  says: a bridged transfer mints the token to the receiver
  for:
  - evidence-1
  - what
- id: setters
  source: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  file: bridge_minter.sol
  lines:
  - 64
  - 76
  has: function setNotary(address replacement)
  says: setApprover and setNotary, owner-only, replace the two keys
  for:
  - action
  - evidence-2
  - justification
- id: owner
  storage: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  slot: '0x1'
  is: '0x000000000000000000000000d6d30eda75dff53de5bc9f75523e1aca2050ec50'
  says: the owner is 0xd6d30eda75dff53de5bc9f75523e1aca2050ec50
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0xd6d30eda75dff53de5bc9f75523e1aca2050ec50'
  min: 10
  says: the owner account has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: notary
  storage: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  slot: '0x2'
  is: '0x000000000000000000000000997945255484fa1abe00b9bbb287ac3d42da5703'
  says: the notary key is set
  for:
  - what
- id: approver
  storage: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  slot: '0x3'
  is: '0x000000000000000000000000475786fc8c728c3f154f84f3fd20641a1663cd5f'
  says: the approver key is set
  for:
  - what
- id: token
  call: '0xb0d98244fbf8c41b0a34a0b3845c4e2a131be3a0'
  fn: name()(string)
  is: Elevate Bridged Token
  says: the token the bridge mints is Elevate Bridged Token
  for:
  - what
- id: minter
  call: '0xb0d98244fbf8c41b0a34a0b3845c4e2a131be3a0'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000005f5e100'
  from: '0x2140cf34d891d97d543360f3da67dc4087e70a47'
  is: 0x
  says: the token accepts a mint from this bridge at the block
  for:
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
- who: r-2140cf34, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the approver or notary moves its account to code, and the
    owner can replace either key; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge needs ecrecover matches for approver and notary (bridge_minter.sol:86-87,130); onlyOwner setters (64-76); owner nonce 10, keys codeless, token accepts mint at block"
  claims: "40a6c55d5c2c8b73215db656840fd5b68204ebe620f6bd4ed6de241f5dbc66c7"
related: []
---

## What happens

This bridge mints Elevate Bridged Token to a receiver only when both the stored approver key and the stored notary key sign the transfer with ECDSA. If either key's account moves to real code, its signature stops matching and minting stops; an EIP-7702 delegation keeps working.

## Evidence

- [bridge](https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code) requires a signature recovered with ecrecover from both the approver and the notary before it mints.
- [setApprover and setNotary](https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code) let the owner, an account that has sent transactions, replace either key.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol lines 78-94) hashes nonce, sender and amount, then calls checkEncoding twice: once with the stored approver (line 86) and once with the stored notary (line 87). checkEncoding (lines 96-104) requires the given messageHash to equal the EIP-191 prefixed hash and returns signer == recoverSigner(...), which calls ecrecover (line 130). On success it marks the nonce used and calls IMinter(tokenAddress).mint(sender, amount). At block 26,438,999 slot 1 (owner) is 0xd6d30eda75dff53de5bc9f75523e1aca2050ec50, an account with no code and nonce 10; slot 2 (notary) is 0x997945255484fa1abe00b9bbb287ac3d42da5703 and slot 3 (approver) 0x475786fc8c728c3f154f84f3fd20641a1663cd5f, both without code and with nonce 0 (presumed live). Slot 4 is the token 0xb0d98244fbf8c41b0a34a0b3845c4e2a131be3a0 (Elevate Bridged Token, ELVb); an eth_call of mint from this bridge succeeds, so the token still accepts it as minter. setApprover and setNotary (lines 64-76) are onlyOwner and replace the keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: checkEncoding compares only the ecrecover result (lines 96-104, 130).
- Ruled out: a pause closing the path: bridge does not read the paused flag (lines 78-94).
- Ruled out: a fixed gas amount: ecrecover is called in Solidity with all gas forwarded (line 130).
- Ruled out: the address holds nothing at the block (0 ETH, no priced token); it mints rather than releases, so no balance is at stake here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
