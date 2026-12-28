---
id: contract-03152c5b-eip2537-preconf
format: 2
title: Idle Wrapped Gonka bridge copies trust a BLS group key with no renewal
status: confirmed
severity: LOW
justification: "Out of operation, the bridge refuses every mint and withdrawal; only its owner can start it, and it has no tokens out."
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
action: "Move ownership from the key 0xce8cad52 to a post-quantum account; before a restart, check the group key against Gonka's."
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
  for: [justification, notes, evidence-2]
- id: supply-zero
  call: '0x03152c5ba93572415d3f59394802c6e1edcc3e59'
  fn: totalSupply()(uint256)
  is: '0'
  says: no Wrapped Gonka is minted through this copy
  for: [justification, notes, evidence-2]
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
- id: mint-refused
  call: "0x03152c5ba93572415d3f59394802c6e1edcc3e59"
  data: "0xb7c9e84a0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x2745ed2e"
  says: "in state 0 a mint is refused before its signature is read"
  for: [justification, what, notes]
- id: owner-start
  call: "0x03152c5ba93572415d3f59394802c6e1edcc3e59"
  data: "0xa90f5cc5"
  from: "0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4"
  reverts_with: "0x89555472"
  says: "the owner passes the caller check of resetToNormalOperation, which then asks for a group key first"
  for: [justification, action, notes]
- id: stranger-start
  call: "0x03152c5ba93572415d3f59394802c6e1edcc3e59"
  data: "0xa90f5cc5"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "caller is not the owner"
  says: "another account cannot start it"
  for: [justification, notes]
- id: withdraw-refused
  call: "0x03152c5ba93572415d3f59394802c6e1edcc3e59"
  data: "0x70a1f3e900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x2745ed2e"
  says: "in state 0 a withdrawal is refused too"
  for: [justification, notes]
- id: owner-plain
  code: "0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4"
  is: "empty"
  says: "the owner is an account without code"
  for: [action, notes]
- id: owner-key
  nonce: "0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4"
  min: 38
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: owner-hand
  call: "0x03152c5ba93572415d3f59394802c6e1edcc3e59"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4"
  is: "0x"
  says: "the owner can hand ownership to another account"
  for: [action, notes]
- id: owner-hand-stranger
  call: "0x03152c5ba93572415d3f59394802c6e1edcc3e59"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "caller is not the owner"
  says: "another account cannot"
  for: [notes]
sources:
- who: "skylenet:T-01a27d0b-3716-73e5-a3da-fda4420b6c14"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "e195b1b782ad273350c89f312bf59dda8a2806f53bf4e596d700728cd1815984"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: In state 0 every mint and withdrawal is refused, only the owner can start it, and this copy never minted a token."
  claims: "ec43d56c31d60f4c96679dbc575d93a810ea3ed09cba14812bf2779f933d445d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner 0xce8cad52 is a plain key that can move ownership in one call, a stranger can't; the action names it; the bridge stays closed at the block, so LOW holds"
  claims: "8fbc0c4da1f6f123396aef7ac4c6756afdde4d2c740126223b27aa77f5b926a6"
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

Who can reopen it: the owner 0xce8cad52, a plain account. Whoever recovers its key can set a group key and start the bridge. Its holder can move ownership in one call (owner-hand).

### Checks

- eth_getCode at block 26,438,999: 10,518 bytes; not a proxy; owner 0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4 (the Gonka bridge deployer, also the admin named on the filed earlier bridges).
- getCurrentState() is 0 and totalSupply() is 0 at block 26,438,999 and at head (2026-12-16); the last transaction to the example copy was 2025-11-15.
- Copies: the curve census counts 10 accounts running this code at block 26,438,999 (studies/curve-precompile-census, code 8305fb0c…).
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; owner() at block 26,438,999: 0xce8cad52e9787b13ba41c92ad7e8dcc5921866b4.
- Sourcify/Blockscout/Routescan for 0x03152c5ba93572415d3f59394802c6e1edcc3e59: not verified.
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26438999; filed as a candidate, LOW (dormant: state 0, no supply, restartable by the owner).
- 2026-12-16: confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)): every check re-run at block 26438999; pattern (PQ-6) and LOW rating re-judged against the classical-exposure rubric. The two questions closed as not affecting the claims: which copy the team considers current does not change this card (it covers this address; the census names the ten), and the state enum's meaning would only refine the prose — dormancy is what the rating rests on, and state 0 and supply 0 are read live at the block and at head.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): state 0 refuses every mint, only the owner can start the bridge, and with no supply nobody is stranded. Mint and restart are now checked by calls, and the reason line is reworded.
- 2026-12-28: after the census's clarification on #5908 (05:04): the owner is a plain key, so the action names it.
