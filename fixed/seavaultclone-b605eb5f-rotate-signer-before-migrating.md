---
id: seavaultclone-b605eb5f-rotate-signer-before-migrating
format: 2
title: NFT vault's keeper-signed OpenSea orders stop if the keeper takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the keeper key's account takes real code; the owner can set a new keeper.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb605eb5f608680c6240922f86879784c539596b8"
  name: "SeavaultClone"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb605eb5f608680c6240922f86879784c539596b8#code
  proxy_of: "0x0bd0ee0852a359df32cb4bb73178abb5bc75e564"
  copies: 1
  family:
  upgradeable:
  admin: "0x61515e2f0aaa048eb1bbd72e0210825cd61aab5c"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh keeper with setKeeper before the current keeper key's account takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb605eb5f608680c6240922f86879784c539596b8'
  has: 363d3d373d3d3d363d730bd0ee0852a359df32cb4bb73178abb5bc75e5645af4
  says: the vault is a clone that delegates every call to the Seavault logic 0x0bd0ee08
  for:
  - proxy_of
  - what
- id: order-recover
  source: '0x0bd0ee0852a359df32cb4bb73178abb5bc75e564'
  file: src/Seavault.sol
  line: 292
  has: if (ECDSA.recover(digest, orderSignature) != keeper) revert UnauthorizedSigner();
  says: isValidSignature accepts a Seaport order only if ECDSA recovers the keeper
  for:
  - what
  - evidence-1
- id: cancel-recover
  source: '0x0bd0ee0852a359df32cb4bb73178abb5bc75e564'
  file: src/Seavault.sol
  line: 270
  has: if (ECDSA.recover(digest, cancellationSignature) != keeper) {
  says: and a gasless cancellation only if it recovers the keeper
  for:
  - what
  - evidence-1
- id: set-keeper
  source: '0x0bd0ee0852a359df32cb4bb73178abb5bc75e564'
  file: src/Seavault.sol
  line: 318
  has: function setKeeper(address newKeeper) external onlyOwner {
  says: the owner replaces the keeper
  for:
  - justification
  - action
  - evidence-2
- id: keeper
  call: '0xb605eb5f608680c6240922f86879784c539596b8'
  fn: keeper()(address)
  is: '0x61515e2f0aaa048eb1bbd72e0210825cd61aab5c'
  says: the keeper is 0x6151...ab5c
  for:
  - evidence-2
- id: owner
  call: '0xb605eb5f608680c6240922f86879784c539596b8'
  fn: owner()(address)
  is: '0x61515e2f0aaa048eb1bbd72e0210825cd61aab5c'
  says: and the same account is the owner
  for:
  - evidence-2
  - action
- id: keeper-code
  code: '0x61515e2f0aaa048eb1bbd72e0210825cd61aab5c'
  is: empty
  says: the keeper's account has no code
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: isValidSignature answers Seaport orders and gasless cancellations only for ECDSA signatures of the stored keeper; keeper and owner are the same plain account, setKeeper is the owner's."
  claims: "6a51e28df4390b27cdcd720a922e3912fb195f5410027a5650d2ac6ea231383f"
related: []
---

## What happens

This vault lists, bids on and cancels OpenSea orders as a contract signer: it answers isValidSignature only for
orders its keeper key signed, recovered with ECDSA. If the keeper's account takes real code, those orders stop
validating until the owner sets a new keeper.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0bd0ee0852a359df32cb4bb73178abb5bc75e564#code) accepts an order or a cancellation only if ECDSA recovers the keeper.
- [The vault](https://etherscan.io/address/0xb605eb5f608680c6240922f86879784c539596b8#readContract) has one plain account as keeper and owner; setKeeper lets the owner replace the keeper.

## Reviewer notes

### Mechanism

The address is a clone of Seavault 0x0bd0ee08. isValidSignature (lines 257-297) answers Seaport for the vault as
an ERC-1271 signer: a cancellation (line 270) or an order (line 292) counts only if ECDSA.recover returns the stored
keeper; an OpenSea login instead checks the owner through SignatureChecker. setKeeper (lines 318-322) is the
owner's. Under EIP-8151 a keeper whose account has real code is not recovered, so its orders stop validating; the
owner's direct calls (cancelOrders, buy, withdrawals) take no signature.

### Checks

- eth_getCode at block 26,590,000: 52 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x61515e2f0aaa048eb1bbd72e0210825cd61aab5c
- Sourcify/Blockscout for 0xb605eb5f608680c6240922f86879784c539596b8: verified, name SeavaultClone
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: keeper and owner are the same account, no code, nonce 1,215; autoWithdrawEnabled false; the vault holds nothing priced.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified Seavault logic (task #558, row 118).
