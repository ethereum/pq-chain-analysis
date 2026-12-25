---
id: bridgeassist-8351de57-signer-key
format: 2
title: "CREO bridge pays out on one relayer's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the CREO held; a manager account can move the tokens out first."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  name: "BridgeAssist"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8351de5788022a96047f34918a97a9f871ed6e8b#code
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
action: "Move the CREO to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  file: "contracts/BridgeAssist.sol"
  line: 491
  has: "return ECDSA.recover(data, signature);"
  says: "each relayer signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  file: "contracts/BridgeAssist.sol"
  lines: [209, 210]
  has: "if (_verify(hashedData, signatures[i]) != relayers[i]) {"
  says: "fulfill reverts unless the recovered address is the stored relayer at that index"
  for:
  - evidence-1
  - what
- id: "threshold"
  source: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  file: "contracts/BridgeAssist.sol"
  line: 218
  has: "require(relayerConsensus >= relayerConsensusThreshold, 'Not enough relayers');"
  says: "fulfill needs at least the threshold of valid relayer signatures"
  for:
  - evidence-1
  - what
- id: "setrelayers"
  source: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  file: "contracts/BridgeAssist.sol"
  lines: [279, 294]
  has: "function setRelayers(address[] calldata relayers_, uint256 relayerConsensusThreshold_) external onlyRole(MANAGER_ROLE) {"
  says: "a manager replaces the relayer list and threshold"
  for:
  - evidence-2
- id: "mgr1"
  call: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0xb0bb5da78cd0a231173ec42e02cb1059aa31b492"]
  is: "true"
  says: "0xb0bb...b492 holds MANAGER_ROLE at the block"
  for:
  - evidence-2
  - evidence-3
  - justification
  - action
- id: "mgr2"
  call: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0x0b895c53316a857ed7a82bdb31ecc8b3452825ee"]
  is: "true"
  says: "0x0b89...25ee holds MANAGER_ROLE at the block"
  for:
  - evidence-2
- id: "rotate-call"
  call: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  data: "0x2aaf5ed5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xb0bb5da78cd0a231173ec42e02cb1059aa31b492"
  is: "0x"
  says: "setRelayers called by the manager at the block succeeds"
  for:
  - evidence-2
- id: "symbol"
  call: "0xe636f94a71ec52cc61ef21787ae351ad832347b7"
  fn: "symbol()(string)"
  is: "CREO"
  says: "the bridged token is CREO"
  for:
  - evidence-3
- id: "balance"
  call: "0xe636f94a71ec52cc61ef21787ae351ad832347b7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8351de5788022a96047f34918a97a9f871ed6e8b"]
  is: "397574729669095000000000000"
  says: "it holds 397,574,729.67 CreoEngine at the block"
  for:
  - evidence-3
  - whose
- id: "withdraw"
  source: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  file: "contracts/BridgeAssist.sol"
  line: 358
  has: "SafeERC20.safeTransfer(token, to, amount);"
  says: "withdraw sends any token to any address"
  for:
  - evidence-3
  - justification
  - action
- id: "relayers"
  call: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  fn: "relayers(uint256)(address)"
  is: "0x1F45B92A6225EadDCC5BacD9ae1F6D43110D7fE7"
  says: "the stored relayer at index 0"
  args: ["0"]
  for:
  - what
- id: "relayers-length"
  call: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  fn: "relayersLength()(uint256)"
  is: "1"
  says: "one relayer is stored at the block"
  for:
  - what
- id: "relayer-count"
  call: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  fn: "relayerConsensusThreshold()(uint256)"
  is: "1"
  says: "one relayer signature is enough"
  for:
  - what
- id: "withdraw-role"
  source: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  file: "contracts/BridgeAssist.sol"
  line: 357
  has: ") external onlyRole(MANAGER_ROLE) {"
  says: "withdraw is for managers"
  for:
  - justification
  - action
- id: "not-paused"
  call: "0x8351de5788022a96047f34918a97a9f871ed6e8b"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: fulfill compares the ECDSA-recovered address with relayers[i] (209-210), one relayer and threshold 1; not paused; holds 397.6M CREO; managers can replace relayers or withdraw"
  claims: "8fc0062d67038575afbd8d2bf7aaf8f26b5ed112d370272c34024f897577bff0"
related:
- bridgeassist-8351de57-rotate-signer-before-migrating
---

## What happens

This bridge pays CREO to users who moved it from another chain, on the signature of one relayer key, checked with ECDSA. A quantum attacker who derives that key can pay itself all the CREO the bridge holds.

## Evidence

- [fulfill](https://etherscan.io/address/0x8351de5788022a96047f34918a97a9f871ed6e8b#code) recovers each signature with ECDSA and reverts unless it matches the stored relayer.
- Two [manager](https://etherscan.io/address/0xb0bb5da78cd0a231173ec42e02cb1059aa31b492) accounts can call setRelayers to replace the relayer list and threshold.
- The [contract](https://etherscan.io/address/0x8351de5788022a96047f34918a97a9f871ed6e8b#code) holds 397,574,729 CREO; a manager can also move tokens out with withdraw.

## Reviewer notes

### Mechanism

fulfill recovers each relayer signature with ECDSA (line 491), requires it to be the stored relayer at that index (lines 209-210) and needs the threshold (line 218); one relayer and a threshold of one are set, and the bridge is not paused, so the path is live. Two managers can replace the relayers (lines 279-294) or withdraw any token (lines 357-358), but a new relayer is ECDSA again. Rated MEDIUM (exposure rubric, step 3): a new deployment that the managers move the tokens to.

### Checks

- eth_getCode at block 26,700,000: 16,343 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x8351de5788022a96047f34918a97a9f871ed6e8b: verified, name BridgeAssist
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause read and the mechanism written out.
