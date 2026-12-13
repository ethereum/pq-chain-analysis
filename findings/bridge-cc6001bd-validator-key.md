---
id: bridge-cc6001bd-validator-key
format: 2
title: Bridge mints wrapped tokens on its validator key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the validator key mints unbacked wrapped tokens; the fix is a new deployment users move to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xcc6001bda09619d89caf99d52ed1e70225028703"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcc6001bda09619d89caf99d52ed1e70225028703#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum validator signatures.
evidence_level: source
checks:
- id: recover
  source: '0xcc6001bda09619d89caf99d52ed1e70225028703'
  file: contracts/Bridge.sol
  line: 64
  has: require(recoverSigner(hashMessage(hash_), signature) == validator, "invalid sig");
  says: redeem recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xcc6001bda09619d89caf99d52ed1e70225028703'
  file: contracts/Bridge.sol
  line: 146
  has: function updateValidator
  says: updateValidator changes the signer
  for:
  - evidence-3
  - justification
  - notes
- id: signer
  call: '0xcc6001bda09619d89caf99d52ed1e70225028703'
  fn: validator()(address)
  is: '0x5f55f4d42a36cb665175e3a66f5708bb5e9b2ac5'
  says: The signer it keeps in storage is 0x5f55f4d42a36cb665175e3a66f5708bb5e9b2ac5 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0x5f55f4d42a36cb665175e3a66f5708bb5e9b2ac5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: mint
  source: '0xcc6001bda09619d89caf99d52ed1e70225028703'
  file: contracts/Bridge.sol
  line: 67
  has: IToken(token).mint(to, amount);
  says: a redeem mints the wrapped token to the named address
  for:
  - what
  - evidence-1
- id: burn
  source: '0xcc6001bda09619d89caf99d52ed1e70225028703'
  file: contracts/Bridge.sol
  line: 45
  has: IToken(token).burn(msg.sender, amount);
  says: a swap burns the wrapped tokens users hold when bridging out
  for:
  - evidence-2
  - whose
  - what
- id: no-proxy
  storage: '0xcc6001bda09619d89caf99d52ed1e70225028703'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0xcc6001bda09619d89caf99d52ed1e70225028703'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem recovers the voucher with ecrecover and requires the stored validator, then mints; processedRedeem stops replay; no proxy or upgrade"
  claims: "bfe87a750d66b51aa152176233878533cecea5cdd6b5b7b58ed16d5ae1309935"
related: []
---

## What happens

The bridge mints its wrapped tokens to any address once the stored validator key signs the redeem voucher with ECDSA; swaps burn them back. It holds only dust. Forging the validator key mints unbacked supply that dilutes holders.

## Evidence

- [redeem](https://etherscan.io/address/0xcc6001bda09619d89caf99d52ed1e70225028703#code) recovers the voucher signature with ECDSA, requires the stored validator and mints the wrapped token.
- [swap](https://etherscan.io/address/0xcc6001bda09619d89caf99d52ed1e70225028703#code) burns the wrapped tokens users hold when they bridge out.
- [updateValidator](https://etherscan.io/address/0xcc6001bda09619d89caf99d52ed1e70225028703#code) is onlyValidator, so only the current key rotates.

## Reviewer notes

### Mechanism

redeem (contracts/Bridge.sol 49-70) is open to any caller: it hashes (from, to, amount, ticker, chains, nonce), refuses a replay, requires chainTo to be this chain and recovers the signature with ECDSA (64), requiring the stored validator, then mints the wrapped token to to (67). swap (28-47) burns the wrapped tokens users hold (45) when bridging out. updateValidator (146) is onlyValidator, so the current key alone rotates it, installing other ECDSA keys. At block 26,600,000 the bridge holds about $9 of priced tokens. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): the fix is a new deployment users move to.

### Checks

- eth_getCode at block 26,600,000: 4,565 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xcc6001bda09619d89caf99d52ed1e70225028703: verified, name Bridge
- value at block 26,600,000: 0.01 ETH + 0 priced tokens = $7
- The bridge itself holds about $9; the exposure is the unbacked minting of the wrapped tokens.
- updateValidator installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1638 against verified source; backed immutability with checks and tied the evidence and action to their checks.
