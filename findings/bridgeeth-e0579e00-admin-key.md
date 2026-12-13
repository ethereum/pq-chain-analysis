---
id: bridgeeth-e0579e00-admin-key
format: 2
title: BridgeEth mints on its admin key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the admin key mints unbacked bridged tokens; immutable, so the fix is a new bridge the owner moves users to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80"
  name: "BridgeEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbd132b0a0a82906cbfac226eaebb87297bac4509"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new bridge that checks post-quantum signatures and move users to it before unpausing this one.
evidence_level: source
checks:
- id: recover
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: contracts/BridgeEth.sol
  line: 18
  has: require(recoverSigner(message, signature) == admin, 'wrong signature');
  says: burn recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: contracts/BridgeBase.sol
  line: 31
  has: function setAdmin
  says: setAdmin changes the signer
  for:
  - justification
  - notes
  - evidence-3
- id: signer
  call: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: admin()(address)
  is: '0xa810f74c7df59dd4504a34f28a686cae23417b47'
  says: The signer it keeps in storage is 0xa810f74c7df59dd4504a34f28a686cae23417b47 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xa810f74c7df59dd4504a34f28a686cae23417b47'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: guard-state
  call: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: paused()(bool)
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - notes
- id: guard-setter
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: contracts/BridgeBase.sol
  lines:
  - 60
  - 61
  has: function unPauseContract() external virtual onlyOwner {
  says: The owner can unpause it with unPauseContract
  for:
  - what
  - notes
- id: owner
  call: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: owner()(address)
  is: '0xbd132b0a0a82906cbfac226eaebb87297bac4509'
  says: The owner is an account without code that can reopen it
  for:
  - notes
- id: mint
  source: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  file: /contracts/BridgeEth.sol
  line: 52
  has: token.bridgeMint(to, amount);
  says: a signed mint mints the bridged token to the named recipient
  for:
  - what
  - evidence-2
- id: token
  call: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: token()(address)
  is: '0x01d9fb3a09e5b34282edb1f13b7eccb2efc2907c'
  says: 'The bridge mints and burns the token 0x01d9fb3a'
  for:
  - notes
- id: holding
  call: '0x01d9fb3a09e5b34282edb1f13b7eccb2efc2907c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  is: 0
  says: 'The bridge holds none of its token at the block'
  for:
  - what
  - notes
- id: no-proxy
  storage: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'The EIP-1967 implementation slot is empty, so the address is not a proxy'
  for:
  - action
- id: no-upgrade
  selector: '0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80'
  fn: upgradeTo(address)
  absent: true
  says: 'The code has no upgrade function, so a fix is a new deployment'
  for:
  - action
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "9ba63e7601565e9843ab615c2a558af38c1f6abed6ba158b1515222869678bcb"
related: []
---

## What happens

The bridge is paused and holds nothing. Once unpaused, mint pays the bridged token to any recipient on the admin key's ECDSA signature, and burn releases on it too. Forging the admin key mints unbacked supply that dilutes holders.

## Evidence

- [mint](https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code) recovers the signature with ECDSA and requires the stored admin key, then mints to the recipient.
- [burn](https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code) checks the same key for the outgoing side.
- [setAdmin](https://etherscan.io/address/0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80#code) is onlyOwner, so only the current key rotates.

## Reviewer notes

### Mechanism

mint (contracts/BridgeEth.sol 34-63) is open to any caller: it recovers the signature over (from, to, ETH-MINT, amount, nonce) with ECDSA (49) and requires the stored admin, then mints the bridged token to to (52); burn (9-32) checks the same key for the outgoing side. Both revert while paused (66). setAdmin (contracts/BridgeBase.sol 31) is onlyOwner and installs another ECDSA key. At block 26,600,000 the bridge is paused (paused() true), holds about $0 and has seen no calls in 90 days. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): the fix is a new deployment the owner moves users to.

### Checks

- eth_getCode at block 26,600,000: 4,120 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xbd132b0a0a82906cbfac226eaebb87297bac4509
- Sourcify/Blockscout for 0xe0579e00dcbf6d5a3b9c22dad4741594aca10c80: verified, name BridgeEth
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- balanceOf(bridge) on its token at block 26,600,000: 0; XATU transfer logs show no token ever sent to it, and it has no owner withdrawal (it mints and burns, holding nothing by design).
- paused() true and value $0 at block 26,600,000; the exposure is the unbacked minting once unpaused.
- setAdmin installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; "holds nothing" re-checked with balanceOf and the transfer logs.
