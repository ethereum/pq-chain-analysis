---
id: franklinforwarder-051f13ca-signed-shortcut-lost
format: 2
title: Franklin relay stops accepting users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user's account takes real code; that user can still call Franklin's payroll contract
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  name: FranklinForwarder
  project: franklin
  code: verified
  code_url: https://etherscan.io/address/0x051f13caa2f757164ced1f73d52a984495cf9ac0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Have users whose accounts take real code call Franklin's payroll contract directly; this relay stops accepting
  their signatures.
evidence_level: source
checks:
- id: recover
  source: '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  file: src/FranklinForwarder.sol
  lines:
  - 68
  - 69
  has: return _nonces[req.from] == req.nonce && signer == req.from;
  says: a request counts only if its ECDSA signature recovers to the sender it names
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: forward
  source: '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  file: src/FranklinForwarder.sol
  line: 86
  has: '}(abi.encodePacked(req.data, req.from));'
  says: the forwarder calls the target with the signer appended, as ERC-2771
  for:
  - what
- id: zero-revert
  source: '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 171
  - 173
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is an invalid signature, and recover reverts
  for:
  - justification
  - what
- id: team
  source: '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  file: src/FranklinForwarder.sol
  line: 42
  has: __EIP712_init_unchained("Franklin", "0.0.1");
  says: the verified source names the forwarder Franklin's
  for:
  - project
  - what
- id: trusted
  call: '0x981f95440ef180031c7891478287953bf154179d'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  is: true
  says: Franklin's payroll contract trusts this forwarder at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: impl
  storage: '0x981f95440ef180031c7891478287953bf154179d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c38987465240217f8d89fa4cc902133404789370'
  says: the payroll proxy runs the verified Franklin implementation
  for:
  - notes
- id: fallback
  source: '0xc38987465240217f8d89fa4cc902133404789370'
  file: ERC2771ContextUpgradeable.sol
  lines:
  - 43
  - 50
  has: return super._msgSender();
  says: for a direct call the payroll contract takes msg.sender as the user
  for:
  - action
  - evidence-3
  - justification
  - what
- id: notpaused
  call: '0x981f95440ef180031c7891478287953bf154179d'
  fn: paused()(bool)
  is: false
  says: the payroll contract is not paused at the block
  for:
  - notes
- id: relayed
  tx: '0x2017f71a69061befa64797c2e1a9d9efbc87db962afd86669cbb0d69f8d2a080'
  to: '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  ok: true
  says: a signed request relayed through this forwarder succeeded
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  is: 0
  says: the forwarder holds no ETH
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f13caa2f757164ced1f73d52a984495cf9ac0'
  is: 0
  says: the forwarder holds no USDC
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-051f13ca, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; FranklinForwarder relays only when ECDSA recovers req.from; the
    payroll proxy accepts the same call directly (_msgSender falls back to msg.sender). Live, 21 calls in 90 days.
    Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FranklinForwarder recovers req.from, no 1271; payroll proxy trusts it and accepts the direct call (_msgSender); live"
  claims: "a0872512673427f06cd564389afc0f803c2a3bf114a752cd3b21340c97d249a0"
related: []
---

## What happens

This forwarder relays a call to Franklin's payroll contract when the user named in the request signs it with ECDSA. A user whose account takes real code loses this relay; an EIP-7702 delegation keeps working. The payroll contract still accepts the same call sent directly by the user.

## Evidence

- [verify](https://etherscan.io/address/0x051f13caa2f757164ced1f73d52a984495cf9ac0#code) recovers the request's signature with ECDSA and requires it to match the request's sender.
- [A signed request](https://etherscan.io/tx/0x2017f71a69061befa64797c2e1a9d9efbc87db962afd86669cbb0d69f8d2a080) was relayed through this forwarder to the payroll contract successfully.
- [The payroll contract](https://etherscan.io/address/0x981f95440ef180031c7891478287953bf154179d#code) trusts this forwarder and takes the caller as the user when called directly.

## Reviewer notes

### Mechanism

execute (FranklinForwarder.sol, lines 72-102) is open to any relayer. It requires verify (lines 51-70): the EIP-712 hash of the request recovers with OpenZeppelin ECDSA.recover to req.from, and the nonce matches. ECDSA.recover reverts when ecrecover returns address(0) (ECDSAUpgradeable.sol lines 171-173, 26), which is what EIP-8151 returns for a signer with real code. On success it calls req.to with req.from appended (ERC-2771, line 86). The target in use, the Franklin payroll proxy 0x981f95440ef1..., runs implementation 0xc38987465240... (EIP-1967 slot), names this forwarder as trusted at the block, is not paused, and its ERC2771ContextUpgradeable._msgSender falls back to msg.sender for a direct call (line 50), so a user (worker, admin or owner) can send the same call itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify (lines 51-70) only recovers with ECDSA.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards the gas it needs; the dossier lists no replay.
- Ruled out: funds at stake in the forwarder: it holds no ETH and no USDC at the block; it moves users' own calls.
- Ruled out: an upgrade or setter: the forwarder is not a proxy and has no owner; nothing in it can be changed.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
