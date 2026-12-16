---
id: contract-03152c5b-eip2537-preconf
format: 2
title: Idle Wrapped Gonka bridge copies trust a BLS group key with no renewal
status: candidate
severity: LOW
justification: 'Ten copies sit in state 0 with no supply; a recovered group key mints on restart. The owner can restore them.'
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x03152c5ba93572415d3f59394802c6e1edcc3e59"
  name: WrappedGonkaBridge
  project: gonka
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x03152c5ba93572415d3f59394802c6e1edcc3e59#code
  proxy_of:
  copies: 10
  family: wgnk-bridge
  upgradeable: "no"
  admin: "0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
  last: 2025-11-15
impact: funds-loss
action: Renew or retire these copies; if restarted, check the group key against the live Gonka committee first.
evidence_level: bytecode
checks:
- id: selm
  selector: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  fn: mintWithSignature((uint64,bytes32,address,uint256,bytes))
  says: mintWithSignature is in the code
  for: [what, evidence-1]
- id: selw
  selector: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  fn: withdraw((uint64,bytes32,address,address,uint256,bytes))
  says: withdraw is in the code
  for: [what, evidence-1]
- id: selg
  selector: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  fn: submitGroupKey(uint64,bytes,bytes)
  says: submitGroupKey is in the code, so the group key is updated in place
  for: [notes]
- id: pairing
  bytecode: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  has: 600f
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what, evidence-1]
- id: state-zero
  call: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  fn: getCurrentState()(uint8)
  is: '0'
  says: the bridge is in state 0, not normal operation, at the block
  for: [justification, notes]
- id: supply-zero
  call: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  fn: totalSupply()(uint256)
  is: '0'
  says: no Wrapped Gonka is minted through this copy
  for: [justification, notes]
- id: owner
  call: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  fn: owner()(address)
  is: '0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4'
  says: the Gonka deployer owns it and can restore operation
  for: [action, notes]
- id: gonka-chain
  call: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  fn: GONKA_CHAIN_ID()(bytes32)
  is: '0x530b76646a63fcc2dd7083fee24233229d262f11b7890ba3fe4df8d48d506d3f'
  says: the bridge's chain id constant names the Gonka chain, as the filed WGNK bridges do
  for: [project]
- id: name
  call: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  data: '0x06fdde03'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000d5772617070656420476f6e6b6100000000000000000000000000000000000000'
  says: the token is named Wrapped Gonka
  for: [name, notes]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A newer Wrapped Gonka (WGNK) bridge: an ERC20 minted on a BLS12-381 group signature over a bridge message, withdrawals the same way, group keys submitted by epoch. Ten copies ran at the census block, all in state 0 with no supply. The owner can restart one; its group key rests on a pairing curve.

## Evidence

- The [code](https://etherscan.io/address/0x03152c5ba93572415d3f59394802c6e1edcc3e59#code) holds `mintWithSignature` and `withdraw` over a BLS12-381 pairing check, with group keys submitted by epoch.
- [getCurrentState](https://etherscan.io/address/0x03152c5ba93572415d3f59394802c6e1edcc3e59#code) reads state 0, not normal operation, and the supply is 0 at the block.

## Reviewer notes

### Mechanism

The code carries the same signed paths as the filed earlier WGNK bridge (contract-27261349): `mintWithSignature((uint64,bytes32,address,uint256,bytes))` and `withdraw((uint64,bytes32,address,address,uint256,bytes))`, plus `submitGroupKey(uint64,bytes,bytes)` for epoch updates, an in-contract ERC20 (SafeERC20, ReentrancyGuard), and the timeout strings "Invalid group key length" and "Timeout: No new epochs for 30 days". The pairing precompile 0x0f and the map-to-G1 precompile 0x10 are called with constant targets.

### Checks

- eth_getCode at block 26,438,999: 10,518 bytes; not a proxy; owner 0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4 (the Gonka bridge deployer, also the admin named on the filed earlier bridges).
- getCurrentState() is 0 and totalSupply() is 0 at block 26,438,999 and at head (2026-12-16); the last transaction to the example copy was 2025-11-15.
- Copies: the curve census counts 10 accounts running this code at block 26,438,999 (studies/curve-precompile-census, code 8305fb0c…).
- Questions: which of the ten copies the Gonka team considers current, and what the state enum's 0 means in the unverified source.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999; filed as a candidate, LOW (dormant: state 0, no supply, restartable by the owner).

### Checks

- eth_getCode at block 26,438,999: 10,518 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4
- Sourcify/Blockscout/Routescan for 0x03152c5ba93572415d3f59394802c6e1edcc3e59: not verified
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999.
