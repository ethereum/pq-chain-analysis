---
id: tornomytokengateway-6f9967a8-signer-key
format: 2
title: "Tornomy gateway mints tokens on one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints the gateway's tokens; the owner can switch the key but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  name: "TornomyTokenGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f9967a8491920e1d365a333bc95fb8419522ee5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x77c102a83f13d0f9824a1e3831c01756862940f8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the token to a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  file: "TornomyTokenGateway.sol"
  line: 1662
  has: "address signer = ECDSA.recover(ethSignedMessageHash, _sig);"
  says: "verifySignature recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  file: "TornomyTokenGateway.sol"
  line: 1663
  has: "return mintAuthority == signer;"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  file: "TornomyTokenGateway.sol"
  line: 1498
  has: "function updateMintAuthority"
  says: "updateMintAuthority changes the signer"
  for:
  - evidence-2
  - what
- id: "guard"
  source: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  file: "TornomyTokenGateway.sol"
  line: 1500
  has: "onlyOwnerOrMintAuthority"
  says: "updateMintAuthority is guarded by onlyOwnerOrMintAuthority"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "guard-def"
  source: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  file: "TornomyTokenGateway.sol"
  lines: [1443, 1446]
  has: "msg.sender == mintAuthority || msg.sender == owner()"
  says: "the guard allows the owner or the current mint authority to call updateMintAuthority"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  fn: "mintAuthority()(address)"
  is: "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8"
  says: "The signer it keeps in storage is 0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8 at the block"
  for:
  - what
- id: "owner-now"
  call: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  fn: "owner()(address)"
  is: "0x77c102a83f13d0f9824a1e3831c01756862940f8"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "token-owner"
  call: "0xd6b5d3a1c0b3932ac93e639987c9ff643228bc6c"
  fn: "owner()(address)"
  is: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  says: "the gateway owns tADC, so it is the one that mints it"
  for:
  - what
- id: "supply"
  call: "0xd6b5d3a1c0b3932ac93e639987c9ff643228bc6c"
  fn: "totalSupply()(uint256)"
  is: 74980000000000000000000
  says: "74,980 tADC are in circulation"
  for:
  - notes
- id: "owner-live"
  nonce: "0x77c102a83f13d0f9824a1e3831c01756862940f8"
  min: 36
  says: "the owner key has sent 36 transactions"
  for:
  - justification
  - action
- id: "authority-key"
  nonce: "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8"
  is: 0
  says: "the mint authority is a key that has sent no transaction"
  for:
  - notes
- id: "handover"
  source: "0x6f9967a8491920e1d365a333bc95fb8419522ee5"
  file: "TornomyTokenGateway.sol"
  lines: [1487, 1493]
  has: "token.transferOwnership(address(_nextTokenOwner));"
  says: "the owner can hand the token to a new gateway"
  for:
  - action
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint creates the gateway's token on one stored ECDSA key with no pause; the owner key is live and can hand the token to a new gateway, so the fix is a new deployment: MEDIUM fits."
  claims: "f77b4882c639993334eb41835ddaf8d0feff83983446cd9af81213da6678786b"
related:
- tornomytokengateway-6f9967a8-rotate-signer-before-migrating
---

## What happens

This gateway mints a bridged token to whoever brings a request signed by one stored mint key, checked with ECDSA. A quantum attacker who derives that key can mint tokens with nothing behind them.

## Evidence

- [verifySignature](https://etherscan.io/address/0x6f9967a8491920e1d365a333bc95fb8419522ee5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [updateMintAuthority](https://etherscan.io/address/0x6f9967a8491920e1d365a333bc95fb8419522ee5#code) changes the signer; the owner or the current signer can call it.

## Reviewer notes

### Mechanism

mint (lines 1549-1600) hashes symbol, recipient, amount, caller and nHash, rejects a spent hash and calls verifySignature (lines 1656-1664), which recovers the eth_sign hash with ECDSA (line 1662) and compares it with mintAuthority (line 1663), 0xabe4...0fa8. On success it mints the amount less the fee to the recipient and the fee to feeRecipient through tADC, which this gateway owns. No pause guards mint. transferTokenOwnership (lines 1487-1493, onlyOwner) hands the token to a new gateway. updateMintAuthority (TornomyTokenGateway.sol, lines 1498-1500) writes it and is guarded by onlyOwnerOrMintAuthority (lines 1443-1446: msg.sender == mintAuthority || msg.sender == owner()). Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new gateway that the token is handed to.

### Checks

- eth_getCode at block 26,700,000: 11,022 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x77c102a83f13d0f9824a1e3831c01756862940f8
- Sourcify for 0x6f9967a8491920e1d365a333bc95fb8419522ee5: verified, name TornomyTokenGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: the gateway owns tADC, whose supply is 74,980; the owner is a key with 36 transactions and the mint authority a key that has sent none.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; rewrote the mechanism and added the token, key and hand-over checks.
