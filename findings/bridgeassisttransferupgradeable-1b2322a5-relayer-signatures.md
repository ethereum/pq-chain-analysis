---
id: bridgeassisttransferupgradeable-1b2322a5-relayer-signatures
format: 2
title: WETH bridge pays transfers on its three relayers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: "Forged relayer keys pay out the WETH; the manager can hand relaying to a post-quantum contract that pays users out."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x1b2322a56f43dbdcb19fcd97527eeb734eeed119"
  name: "BridgeAssistTransferUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b2322a56f43dbdcb19fcd97527eeb734eeed119#code
  proxy_of: "0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 74
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the signer setting to a contract that checks post-quantum signatures and approves a one-time signer for each payout."
evidence_level: source
checks:
- id: verify
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 2858
  has: return ECDSAUpgradeable.recover(data, signature);
  says: each relayer signature is recovered with ECDSA, with no ERC-1271 path
  for:
  - action
  - what
  - evidence-1
  - justification
- id: match
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 2579
  has: if (_verify(hashedData, signatures[i]) != relayers[i]) {
  says: fulfill reverts unless the recovered address is the stored relayer at that index
  for:
  - what
  - evidence-1
- id: consensus
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 2593
  has: require(relayerConsensus >= relayerConsensusThreshold, 'Not enough relayers');
  says: fulfill needs at least the threshold of relayer signatures
  for:
  - what
  - evidence-1
- id: relayers
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: relayersLength()(uint256)
  is: '3'
  says: the bridge has 3 relayers
  for:
  - what
  - evidence-1
- id: threshold
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: relayerConsensusThreshold()(uint256)
  is: '3'
  says: all 3 relayers must sign
  for:
  - what
  - evidence-1
  - justification
- id: payout
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 3288
  has: SafeERC20Upgradeable.safeTransfer(token_, user, amount - fee);
  says: a fulfilled transfer pays the bridged token to the recipient
  for:
  - what
  - evidence-2
  - justification
- id: deposit
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  line: 3271
  has: SafeERC20Upgradeable.safeTransferFrom(token_, user, address(this), amount);
  says: send pulls the users' tokens into the bridge, so what it holds is users' money
  for:
  - what
  - whose
- id: token
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: TOKEN()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the bridged token is WETH
  for:
  - what
- id: paused
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: setrelayers
  source: '0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1'
  file: BridgeAssistTransferUpgradeable.sol
  lines:
  - 2660
  - 2663
  has: ) external onlyRole(MANAGER_ROLE) {
  says: setRelayers can be called by a MANAGER_ROLE holder
  for:
  - evidence-3
  - notes
- id: mgr
  call: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x0A5a73CDC010BeD0b58EC9023dcF210D078A779a'
  is: 'true'
  says: the Safe at 0x0a5a...779a holds MANAGER_ROLE
  for:
  - evidence-3
  - notes
- id: safethreshold
  call: '0x0a5a73cdc010bed0b58ec9023dcf210d078a779a'
  fn: getThreshold()(uint256)
  is: '2'
  says: 2 of its 4 owners must approve
  for:
  - evidence-3
  - notes
- id: clone
  code: '0x1b2322a56f43dbdcb19fcd97527eeb734eeed119'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone, which cannot be upgraded
  for:
  - action
  - evidence-3
  - justification
- id: one-time-run
  ref: 'https://github.com/skylenet/pq-chain-analysis/blob/c9355e577f7ecbfea4c6557547050b7836046306/runs/5330-one-time-signer/output.txt'
  says: 'a fork run at the block: test_bridgeassist_1b2322a5 passes; the post-quantum batch pays the pool out and the other signatures are refused'
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill recovers each relayer ECDSA signature at its index, three needed, then pays WETH; the clone has no upgrade"
  claims: "76a8e761d86d22a50e23ad98c5aa013cba722d466189aa57cbcdb2222b3538f9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill needs all three relayers' ECDSA signatures; my own fork run also paid out all 0.0501 WETH after the manager Safe gave its role to a contract with a one-time signer, so MEDIUM holds."
  claims: "551a52fe1b63c17fdc56727daa0e50d573594d00dd49dec98c6e312858c4b9ba"
related: []
---

## What happens

This bridge holds WETH that users send to other chains and pays transfers arriving from them once all three of its relayers sign, each signature recovered with ECDSA. A quantum attacker who derives the three relayer keys can pay the bridge's WETH to any address.

## Evidence

- [fulfill](https://etherscan.io/address/0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1#code) recovers each signature with ECDSA, requires it to be the stored relayer at its index, and needs three.
- It then [pays](https://etherscan.io/address/0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1#code) the signed amount of WETH, less the fee, to the signed recipient.
- The [bridge](https://etherscan.io/address/0x1b2322a56f43dbdcb19fcd97527eeb734eeed119) is a minimal clone with no upgrade; its manager Safe can only set other ECDSA relayers.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of BridgeAssistTransferUpgradeable. fulfill (lines 2557-2616) is whenNotPaused, refuses an unsupported source chain and a used nonce, recovers each non-empty signature with ECDSA.recover (2858) and reverts unless it equals relayers[i] (2579), requires relayerConsensusThreshold (3 of 3 at the block), and pays amount x exchangeRate less the fee through _afterFulfill (3288). setRelayers (2660-2687, MANAGER_ROLE, a 2-of-4 Safe) replaces the relayers with other ECDSA keys. Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26): the manager Safe can hand its manager and admin roles, and with them setRelayers, to a new contract that checks a post-quantum signature and, inside one payout, installs an address recovered from a made-up signature, then removes it. A fork run at the block shows it: the relayers are replaced by one address nobody holds a key for and all 0.0501 WETH paid out, while an ordinary ECDSA key's signature, a batch with the receiver changed and the made-up signature sent straight to the bridge are refused. Users have no withdrawal without signatures.

### Checks

- eth_getCode at block 26,600,000: 45 bytes
- EIP-1167 clone of 0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x1b2322a56f43dbdcb19fcd97527eeb734eeed119: not verified
- Sourcify/Blockscout for 0xc3dd6d664452b19a40fa6212c5a9a242c9feceb1: verified, name BridgeAssistTransferUpgradeable
- value at block 26,600,000: 0.00 ETH + 1 priced token = $74
- Ruled out: a cap or delay on fulfill besides the pause, the supported chains and the nonce.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1543 against verified source; tied the action to its checks.
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
- 2026-12-26: #5330: CRITICAL to MEDIUM at step 2 by the one-time-signer route (the owner, 2026-12-26): a fork run at the block shows the contract's own administration ending the forgery and paying the pool out.
