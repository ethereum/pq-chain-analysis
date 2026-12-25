---
id: bridgeassist-cf403d71-signer-key
format: 2
title: "Bridge pays transfers on one relayer's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out what it holds; the manager can replace the relayer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  name: "BridgeAssist"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcf403d7117cf9544a40d04b27cb0200706fef690#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum relayer signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  file: "contracts/BridgeAssist.sol"
  line: 490
  has: "return ECDSA.recover(data, signature);"
  says: "each relayer signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "match"
  source: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  file: "contracts/BridgeAssist.sol"
  lines: [208, 209]
  has: "if (_verify(hashedData, signatures[i]) != relayers[i]) {"
  says: "fulfill reverts unless the recovered address is the stored relayer at that index"
  for: [evidence-1, what, justification, action, notes]
- id: "threshold"
  call: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  fn: "relayerConsensusThreshold()(uint256)"
  is: "1"
  says: "one relayer signature is enough"
  for: [what, notes]
- id: "one-relayer"
  call: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  fn: "relayersLength()(uint256)"
  is: "1"
  says: "the bridge stores one relayer"
  for: [evidence-2, what, notes]
- id: "relayer0"
  call: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  fn: "relayers(uint256)(address)"
  args: ["0"]
  is: "0x3D606153050198ECE0B9CB7998Ac94da05ac80a7"
  says: "the relayer is 0x3d60...80a7"
  for: [evidence-2, what, notes]
- id: "relayer-manager"
  call: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0x3D606153050198ECE0B9CB7998Ac94da05ac80a7"]
  is: "true"
  says: "the relayer holds MANAGER_ROLE"
  for: [evidence-2, justification, notes]
- id: "rotate"
  source: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  file: "contracts/BridgeAssist.sol"
  line: 278
  has: "function setRelayers(address[] calldata relayers_, uint256 relayerConsensusThreshold_) external onlyRole(MANAGER_ROLE) {"
  says: "the manager role can replace the relayer list and threshold"
  for: [evidence-2, what, justification, notes]
- id: "token"
  call: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  fn: "TOKEN()(address)"
  is: "0xA067237f8016d5e3770CF08b20E343Ab9ee813d5"
  says: "the token this bridge pays out"
  for: [what, notes]
- id: "balance"
  call: "0xa067237f8016d5e3770cf08b20e343ab9ee813d5"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcf403d7117cf9544a40d04b27cb0200706fef690"]
  is: "0"
  says: "the bridge holds none of its token"
  for: [what, notes]
- id: "deposit"
  source: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  file: "contracts/BridgeAssist.sol"
  line: 147
  has: "_receiveTokens(msg.sender, amount);"
  says: "the bridge's tokens come from users who send them across"
  for: [whose, notes]
- id: "paused"
  call: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [what, notes]
- id: "paused-guard"
  source: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  file: "contracts/BridgeAssist.sol"
  line: 191
  has: "whenNotPaused"
  says: "fulfill carries whenNotPaused"
  for: [what, notes]
- id: "fulfilled"
  source: "0xcf403d7117cf9544a40d04b27cb0200706fef690"
  file: "contracts/BridgeAssist.sol"
  lines: [194, 196]
  has: "fulfilledAt[transaction.fromChain][transaction.fromUser][transaction.nonce] == 0,"
  says: "a signed transfer is fulfilled once"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge pays transfers on one relayer's forgeable ECDSA signature."
  claims: "4ecb607b68cac55af826e7cfa00390d41df4095b2f96acb8647bff948a215e6f"
related:
- bridgeassist-cf403d71-rotate-signer-before-migrating
---

## What happens

This bridge pays out its token on a transfer from another chain that its one relayer signed with ECDSA. A quantum attacker who derives that key can sign payouts of everything held here to any address. It holds no tokens at this block.

## Evidence

- The [verified source](https://etherscan.io/address/0xcf403d7117cf9544a40d04b27cb0200706fef690#code) recovers each relayer signature with ECDSA and reverts unless it matches the stored relayer.
- Its one [relayer](https://etherscan.io/address/0x3d606153050198ece0b9cb7998ac94da05ac80a7) has no code, holds the manager role, and setRelayers lets that role replace the relayer list.

## Reviewer notes

### Mechanism

fulfill (189-240) takes one signature slot per stored relayer, recovers each that isn't empty with OpenZeppelin ECDSA, requires relayers[i] (208) and relayerConsensusThreshold matches (217), one here. setRelayers needs MANAGER_ROLE, which the relayer's own account also holds. Not a proxy. The signed path is live: the contract is not paused and one relayer is stored. Rated MEDIUM (exposure rubric, step 3): a new contract; the manager can replace the relayer meanwhile.

### Checks

- eth_getCode at block 26,700,000: 16,351 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xcf403d7117cf9544a40d04b27cb0200706fef690: verified, name BridgeAssist
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second relayer being needed: one signature is enough.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause and fulfilled guard read.
