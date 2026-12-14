---
id: ethbridgeagent-7f2bf71f-signer-keys
format: 2
title: ETHBridgeAgent pays deposits on its bridge key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the bridge key re-registers a token's signer and drains its deposits; the fix is migrating to a new agent.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x7f2bf71fd749bf82f1897f2c421f636eb943de9e"
  name: "ETHBridgeAgent"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f2bf71fd749bf82f1897f2c421f636eb943de9e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd020f2160cef2e4d70431c2f3bba506ea6a618d4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Migrate each registered token to a new agent that checks post-quantum signatures (migrate).
evidence_level: source
checks:
- id: recover
  source: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  file: contracts/AbstractBridgeAgent.sol
  line: 296
  has: ethHash.recover(bridgeSig) == bridgeSigner,
  says: register recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  file: contracts/AbstractBridgeAgent.sol
  line: 190
  has: function setBridgeSigner
  says: setBridgeSigner changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  fn: bridgeSigner()(address)
  is: '0x72c509b36f734567b86e6b624ba4d53ea5043718'
  says: The signer it keeps in storage is 0x72c509b36f734567b86e6b624ba4d53ea5043718 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0x72c509b36f734567b86e6b624ba4d53ea5043718'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: reg-set
  source: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  file: contracts/AbstractBridgeAgent.sol
  line: 301
  has: tokenSigners[token] = signer;
  says: register, which needs only the bridge key's signature, sets a token's signer
  for:
  - what
  - notes
- id: dep
  source: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  file: contracts/ETHBridgeAgent.sol
  line: 103
  has: IERC20(token).safeTransferFrom(_msgSender(), address(this), amount);
  says: deposit pulls the user's own tokens into the agent
  for:
  - whose
  - what
  - evidence-3
- id: token-sig
  source: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  file: contracts/ETHBridgeAgent.sol
  line: 167
  has: ethHash.recover(tokenSig) == tokenSigners[token],
  says: a claim also needs the per-token signer's signature
  for:
  - what
- id: pay
  source: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  file: contracts/ETHBridgeAgent.sol
  line: 177
  has: IERC20(token).safeTransfer(_msgSender(), amount);
  says: a claim pays the caller from the agent's balance
  for:
  - what
  - evidence-2
- id: migrate
  source: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  file: contracts/AbstractBridgeAgent.sol
  lines:
  - 370
  - 374
  has: IERC20(token).safeTransfer(newAgent, amount);
  says: migrate moves a token's whole balance to a new agent on two signatures
  for:
  - action
  - notes
- id: paused-state
  call: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  fn: paused()(bool)
  is: false
  says: The agent is not paused at the block
  for:
  - what
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  is: 0
  says: The agent holds 0 ETH at the block
  for:
  - notes
- id: holding
  call: '0x8052327f1baf94a9dc8b26b9100f211ee3774f54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  is: 11739158609996441785400000
  says: 'The agent holds about 11,739,159 of the token 0x8052327f at the block'
  for:
  - what
  - notes
- id: registered
  call: '0x7f2bf71fd749bf82f1897f2c421f636eb943de9e'
  fn: tokenSigners(address)(address)
  args:
  - '0x8052327f1baf94a9dc8b26b9100f211ee3774f54'
  is: '0x0103947ecfde7a4c765051b9fd6fd354ae115e03'
  says: 'The token 0x8052327f is registered, with signer 0x0103947e'
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "d73feb1d31bef91a3b17fcf8e6a14a462d29c521b45c69be0c4713918e6052ad"
related: []
---

## What happens

The agent holds registered tokens' deposits and pays claims on two signatures — the bridge key's and a per-token signer the same bridge key can set. It holds about 11.7 million of one registered token now, which has no on-chain price. Forging the bridge key drains the deposits.

## Evidence

- [register](https://etherscan.io/address/0x7f2bf71fd749bf82f1897f2c421f636eb943de9e#code) needs only the bridge key's signature and sets a token's signer.
- [claim](https://etherscan.io/address/0x7f2bf71fd749bf82f1897f2c421f636eb943de9e#code) then pays the caller on the per-token signer's and the bridge key's signatures.
- [deposit](https://etherscan.io/address/0x7f2bf71fd749bf82f1897f2c421f636eb943de9e#code) pulls the user's own tokens in.

## Reviewer notes

### Mechanism

register (contracts/AbstractBridgeAgent.sol 270-309) needs only the bridge key's signature (296) and writes tokenSigners[token] (301). deposit (contracts/ETHBridgeAgent.sol 66-111) pulls a registered, unpaused token from the user on a bridge-key signature (98, 103). claim (136-180) pays the caller on two signatures — the per-token signer's (167) and the bridge key's (171) — so a forged bridge key alone is enough: it re-registers the token with an attacker-chosen signer and then satisfies both checks. The owner's setBridgeSigner (contracts/AbstractBridgeAgent.sol 190) installs another ECDSA key. migrate (337-377) moves a token's whole balance to a new agent on the token signer's and bridge key's signatures — the way out to a new deployment. At block 26,600,000 the agent is not paused, holds no ETH, and holds about 11,739,159 of the registered token 0x8052327f (unpriced, so value.usd stays 0). The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): a new deployment, each token's signer acting.

### Checks

- eth_getCode at block 26,600,000: 10,036 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xd020f2160cef2e4d70431c2f3bba506ea6a618d4
- Sourcify/Blockscout for 0x7f2bf71fd749bf82f1897f2c421f636eb943de9e: verified, name ETHBridgeAgent
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Not paused and holds no ETH at block 26,600,000; balanceOf gives about 11,739,159 of 0x8052327f, the only token XATU transfer logs show sent to it. The owner has no withdrawal; migrate is the way out.
- setBridgeSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; corrected the holdings (about 11.7 million of an unpriced registered token, not only no ETH).
