---
id: bridgeminter-2140cf34-signer-quorum
format: 2
title: "Elevate Bridged Token mints on two stored ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint the token with nothing behind it; the owner can switch the keys but not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  name: "BridgeMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the minting right to a contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  file: "bridge_minter.sol"
  line: 130
  has: "return ecrecover(message, v, r, s);"
  says: "the signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "both"
  source: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  file: "bridge_minter.sol"
  lines: [86, 87]
  has: "require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));"
  says: "bridge requires a matching signature from both the approver and the notary"
  for:
  - evidence-1
  - what
- id: "mint"
  source: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  file: "bridge_minter.sol"
  line: 90
  has: "IMinter(tokenAddress).mint(sender, bridgedAmount);"
  says: "a bridged transfer mints the token to the receiver"
  for:
  - evidence-1
  - what
- id: "setters"
  source: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  file: "bridge_minter.sol"
  lines: [64, 76]
  has: "function setNotary(address replacement)"
  says: "setApprover and setNotary, owner-only, replace the two keys"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  storage: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  slot: "0x1"
  is: "0x000000000000000000000000d6d30eda75dff53de5bc9f75523e1aca2050ec50"
  says: "the owner is 0xd6d30eda75dff53de5bc9f75523e1aca2050ec50"
  for:
  - evidence-2
  - justification
  - action
- id: "minter"
  call: "0xb0d98244fbf8c41b0a34a0b3845c4e2a131be3a0"
  data: "0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000005f5e100"
  from: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  is: "0x"
  says: "the token accepts a mint from this bridge at the block"
  for:
  - what
- id: "token"
  call: "0xb0d98244fbf8c41b0a34a0b3845c4e2a131be3a0"
  fn: "name()(string)"
  is: "Elevate Bridged Token"
  says: "the token the bridge mints is Elevate Bridged Token"
  for:
  - what
- id: "ownerlive"
  nonce: "0xd6d30eda75dff53de5bc9f75523e1aca2050ec50"
  min: 10
  says: "the owner account has sent transactions"
  for:
  - notes
  - justification
- id: "notary"
  storage: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  slot: "0x2"
  is: "0x000000000000000000000000997945255484fa1abe00b9bbb287ac3d42da5703"
  says: "the notary key is set"
  for:
  - notes
  - justification
- id: "approver"
  storage: "0x2140cf34d891d97d543360f3da67dc4087e70a47"
  slot: "0x3"
  is: "0x000000000000000000000000475786fc8c728c3f154f84f3fd20641a1663cd5f"
  says: "the approver key is set"
  for:
  - notes
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: bridge needs both the approver and notary through ecrecover (bridge_minter.sol 86-87); both set, token accepts the mint; live owner replaces keys"
  claims: "9dc19f6f2afd88beba4c85a5322336a019b7d61aa4b351fba5aabd27d2c39e76"
related:
- bridgeminter-2140cf34-rotate-signer-before-migrating
---

## What happens

This bridge mints Elevate Bridged Token when two stored keys, the approver's and the notary's, have both signed the transfer with ECDSA. A quantum attacker who derives both keys can mint the token with nothing behind it.

## Evidence

- [bridge](https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code) requires a signature recovered with ecrecover from both the approver and the notary before it mints.
- [setApprover and setNotary](https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code) let the owner, an account that has sent transactions, replace either key.

## Reviewer notes

### Mechanism

bridge (bridge_minter.sol lines 78-94) hashes nonce, sender and amount, then calls checkEncoding twice: once with the stored approver (line 86) and once with the stored notary (line 87). checkEncoding (lines 96-104) requires the given messageHash to equal the EIP-191 prefixed hash and returns signer == recoverSigner(...), which calls ecrecover (line 130). On success it marks the nonce used and calls IMinter(tokenAddress).mint(sender, amount). Slot 4 is the token 0xb0d98244fbf8c41b0a34a0b3845c4e2a131be3a0 (Elevate Bridged Token, ELVb); an eth_call of mint from this bridge succeeds, so the token still accepts it as minter. setApprover and setNotary (lines 64-76) are onlyOwner and replace the keys. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new minter. The path is live at the block: bridge has no pause, both keys are set, and the token accepts a mint from this bridge; the owner, a key account with transactions, replaces either key.

### Checks

- eth_getCode at block 26,700,000: 2,034 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x2140cf34d891d97d543360f3da67dc4087e70a47: verified, name BridgeMinter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the two keys, the token's minter and the owner read at the block; MEDIUM kept (exposure rubric, step 3: a new minter).