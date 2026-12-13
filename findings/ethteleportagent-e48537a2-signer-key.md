---
id: ethteleportagent-e48537a2-signer-key
format: 2
title: EthTeleportAgent pays and mints on its oracle key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the oracle key unfreezes the locked tokens and mints unbacked wrapped ones; the fix is a new agent.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe48537a24c42b7a9ddc67beea9e95b44f8515417"
  name: "EthTeleportAgent"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe48537a24c42b7a9ddc67beea9e95b44f8515417#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe97f919722226076442bd53a8c19825d179a5985"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new agent that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  file: EthTeleportAgent.sol
  line: 788
  has: address messageSigner = _recover(messageHash, _sig);
  says: _verify recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  file: EthTeleportAgent.sol
  line: 790
  has: require(messageSigner == signOwner, "verification failed");
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
- id: setter
  source: '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  file: EthTeleportAgent.sol
  line: 466
  has: function setSignOwner
  says: setSignOwner changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  fn: signOwner()(address)
  is: '0xa2ac222c491a8af5c3d3db3ae075a4e9b0b90e2d'
  says: The signer it keeps in storage is 0xa2ac222c491a8af5c3d3db3ae075a4e9b0b90e2d at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xa2ac222c491a8af5c3d3db3ae075a4e9b0b90e2d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: lock
  source: '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  file: EthTeleportAgent.sol
  line: 600
  has: IERC20(_tokenAddr).safeTransferFrom(msgSender, address(this), _amount);
  says: teleport-out locks the user's original tokens in the agent
  for:
  - whose
  - what
  - evidence-3
- id: pay
  source: '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  file: EthTeleportAgent.sol
  line: 723
  has: IERC20(_originalTokenAddr).safeTransfer(_recipient, _amount);
  says: a signed teleport-in unfreezes the original token to the recipient
  for:
  - what
  - evidence-2
- id: mint
  source: '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  file: EthTeleportAgent.sol
  line: 737
  has: require(IWrappedToken(tokenAddr).mintTo(_recipient, _amount), ERROR_MINT_FAILED);
  says: a signed teleport-in mints the wrapped token instead when the original is elsewhere
  for:
  - what
- id: owner-finish
  source: '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  file: EthTeleportAgent.sol
  lines:
  - 636
  - 645
  has: onlyOwner external {
  says: an owner-only teleportFinish overload needs no signature and can move any held balance out
  for:
  - action
  - notes
- id: held-1
  call: '0xdd2a36ae937bc134ea694d77fc7e2e36f5d86de0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  is: 91609914844029946960000000
  says: 'The agent holds about 91,609,915 of the token 0xdd2a36ae at the block'
  for:
  - what
  - notes
- id: held-2
  call: '0xe16fcd560313a735fbf254773db81e7b21785cfe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  is: 25000000000000000000000000
  says: 'The agent holds 25,000,000 of the token 0xe16fcd56 at the block'
  for:
  - what
  - notes
- id: held-3
  call: '0xe082d80f7e44be96849133b07b8d39b380d8ffa1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe48537a24c42b7a9ddc67beea9e95b44f8515417'
  is: 400000000000000000000000000000
  says: 'The agent holds 400,000,000,000 of the token 0xe082d80f at the block'
  for:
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
  claims: "76964385a32ebbda1093971e48795fa4035cea04499df414ef0234ac0bf79881"
related: []
---

## What happens

The agent holds tokens locked for teleport and pays them out, or mints wrapped tokens, on its oracle key's ECDSA signature. It holds about 117 million of two tokens now, which have no on-chain price. Forging the oracle key drains the locked tokens and mints unbacked wrapped ones.

## Evidence

- [teleportFinish](https://etherscan.io/address/0xe48537a24c42b7a9ddc67beea9e95b44f8515417#code) recovers the signature with ECDSA and requires the stored signOwner.
- A signed finish [unfreezes](https://etherscan.io/address/0xe48537a24c42b7a9ddc67beea9e95b44f8515417#code) the original token to the recipient, or mints the wrapped one.
- [teleportStart](https://etherscan.io/address/0xe48537a24c42b7a9ddc67beea9e95b44f8515417#code) locks the user's own tokens in the agent.

## Reviewer notes

### Mechanism

teleportStart (EthTeleportAgent.sol 584-630) locks the user's original tokens in the agent (600) or burns the wrapped ones (618), forwarding the fee to feeOwner (591). teleportFinish (665-701) is open to any caller holding the oracle's signature: _verify (786-812) recovers it with ecrecover (812) and requires the stored signOwner (0xa2ac222c, a plain account) (790); _teleportFinish (703-748) then unfreezes the original token to the recipient (723) or mints the wrapped one (737), refusing a replayed teleport id (717). setSignOwner (466-471) is onlyOwner and installs another ECDSA key. The owner-only teleportFinish overload (636-657) needs no signature and can move any held balance out — the way to fund a new agent. At block 26,600,000 the agent holds no ETH, about 91,609,915 of 0xdd2a36ae and 25,000,000 of 0xe16fcd56 (both named Weld Money), and 400,000,000,000 of a test token, 0xe082d80f; none is priced, so value.usd stays 0. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): a new deployment, the owner acting.

### Checks

- eth_getCode at block 26,600,000: 11,206 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xe97f919722226076442bd53a8c19825d179a5985
- Sourcify/Blockscout for 0xe48537a24c42b7a9ddc67beea9e95b44f8515417: verified, name EthTeleportAgent
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Holds no ETH and no priced token at block 26,600,000; balanceOf on the three tokens XATU transfer logs show sent to it gives the amounts above.
- setSignOwner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; corrected the holdings (about 117 million of two unpriced tokens, not about $0); the owner's exit re-checked.
