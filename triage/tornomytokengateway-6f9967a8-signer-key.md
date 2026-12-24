---
id: tornomytokengateway-6f9967a8-signer-key
format: 2
title: "Tornomy gateway mints tokens on one ECDSA key"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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

verifySignature (TornomyTokenGateway.sol, line 1656) recovers a signer on line 1662 and tests it on line 1663 against the signer it keeps in storage (mintAuthority() returns 0xabe4f6edd17810a0ebd10cebebe55b570f8d0fa8). Neither isValidSignature selector is in the code, so that account is never asked. updateMintAuthority (TornomyTokenGateway.sol, lines 1498-1500) writes it and is guarded by onlyOwnerOrMintAuthority (lines 1443-1446: msg.sender == mintAuthority || msg.sender == owner()). Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new gateway that the token is handed to.

### Checks

- eth_getCode at block 26,700,000: 11,022 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x77c102a83f13d0f9824a1e3831c01756862940f8
- Sourcify for 0x6f9967a8491920e1d365a333bc95fb8419522ee5: verified, name TornomyTokenGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
