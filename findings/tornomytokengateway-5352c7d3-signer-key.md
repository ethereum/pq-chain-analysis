---
id: tornomytokengateway-5352c7d3-signer-key
format: 2
title: "tLTC gateway mints on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints tLTC with nothing behind it; the owner can switch the key but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  name: "TornomyTokenGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code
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
action: "Hand tLTC to a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  file: "TornomyTokenGateway.sol"
  line: 1662
  has: "address signer = ECDSA.recover(ethSignedMessageHash, _sig);"
  says: "the mint signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  file: "TornomyTokenGateway.sol"
  line: 1663
  has: "return mintAuthority == signer;"
  says: "the recovered address must equal the stored mint authority"
  for:
  - evidence-1
- id: "mintcall"
  source: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  file: "TornomyTokenGateway.sol"
  line: 1569
  has: "if (!verifySignature(signedMessageHash, _sig)) {"
  says: "mint reverts when the signature check fails"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  file: "TornomyTokenGateway.sol"
  lines: [1498, 1508]
  has: "mintAuthority = _nextMintAuthority;"
  says: "updateMintAuthority stores a new mint authority"
  for:
  - evidence-2
- id: "guard"
  source: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  file: "TornomyTokenGateway.sol"
  line: 1445
  has: "msg.sender == mintAuthority || msg.sender == owner(),"
  says: "the owner or the current mint authority may call updateMintAuthority"
  for:
  - evidence-2
  - justification
  - action
- id: "authority"
  call: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  fn: "mintAuthority()(address)"
  is: "0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8"
  says: "the mint authority at the block"
  for:
  - evidence-2
- id: "owner"
  call: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  fn: "owner()(address)"
  is: "0x77c102a83f13d0f9824a1e3831c01756862940f8"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "mints"
  source: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  file: "TornomyTokenGateway.sol"
  line: 1598
  has: "token.mint(_recipient, receivedAmount);"
  says: "a valid request mints tokens to the recipient"
  for:
  - what
- id: "tokenowner"
  call: "0xf2645964c1701d62d960010fc6d036ae3c37d0ba"
  fn: "owner()(address)"
  is: "0x5352c7d32c79435bdfc0c58523353957466552ad"
  says: "the gateway owns the token, so it is the one that mints it"
  for:
  - what
- id: "supply"
  call: "0xf2645964c1701d62d960010fc6d036ae3c37d0ba"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "no tLTC is in circulation at the block"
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
  source: "0x5352c7d32c79435bdfc0c58523353957466552ad"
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
  claims: "6d495e66e54344295d83693e962f41dc0d2aaf7548795a0174f82bf912886eff"
related:
- tornomytokengateway-5352c7d3-rotate-signer-before-migrating
---

## What happens

This gateway owns the tLTC token and mints it to whoever brings a request signed by one stored key, checked with ECDSA. A quantum attacker who derives that key can mint tLTC with nothing behind it.

## Evidence

- [verifySignature](https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code) recovers the signer with ecrecover and compares it with the stored mintAuthority; mint reverts otherwise.
- [updateMintAuthority](https://etherscan.io/address/0x5352c7d32c79435bdfc0c58523353957466552ad#code) lets the owner or the mint authority replace the key; both are accounts without code.

## Reviewer notes

### Mechanism

mint hashes symbol, recipient, amount, caller and nHash, rejects a spent hash, and calls verifySignature (line 1569). verifySignature (lines 1656-1664) wraps the hash as an eth_sign message, recovers it with the ECDSA library (65-byte signature, low s, v 27/28, then ecrecover, line 134) and returns mintAuthority == signer. On success it marks the hash spent and mints the amount minus the fee to the recipient and the fee to feeRecipient through the tLTC token, whose owner is this gateway (token mint is onlyOwner, line 1330). Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new gateway that the token is handed to.

### Checks

- eth_getCode at block 26,700,000: 16,985 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x77c102a83f13d0f9824a1e3831c01756862940f8
- Sourcify for 0x5352c7d32c79435bdfc0c58523353957466552ad: verified, name TornomyTokenGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: tLTC's supply is 0; the owner is a key with 36 transactions and the mint authority a key that has sent none. transferTokenOwnership (lines 1487-1493, onlyOwner) hands the token to a new gateway. No pause guards mint.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the supply, key and hand-over checks.
