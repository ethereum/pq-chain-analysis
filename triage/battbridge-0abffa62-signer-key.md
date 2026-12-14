---
id: battbridge-0abffa62-signer-key
format: 2
title: BattBridge mints BATT on its admin key's ECDSA signature
status: candidate
severity: LOW
justification: A forged signer key mints BATT, but it has never signed on chain; the token's owner can switch the bridge off.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x0abffa6201ec261ec8aac0704e0a7f7c288df676"
  name: "BattBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0abffa6201ec261ec8aac0704e0a7f7c288df676#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5d77d9841612b499f012b683e1447a10c9b72919"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Remove the bridge from BATT's managers, or replace it with a bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x0abffa6201ec261ec8aac0704e0a7f7c288df676'
  file: contracts/BattBridge.sol
  line: 36
  has: address signatory = ecrecover(digest, v, r, s);
  says: claim recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x0abffa6201ec261ec8aac0704e0a7f7c288df676'
  file: contracts/BattBridge.sol
  line: 37
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
- id: setter
  source: '0x0abffa6201ec261ec8aac0704e0a7f7c288df676'
  file: contracts/BattBridge.sol
  line: 24
  has: function setAdmin
  says: setAdmin changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0x0abffa6201ec261ec8aac0704e0a7f7c288df676'
  fn: admin()(address)
  is: '0xf287c5566bf2cbcba93c5ce123c54a1c02c64fe4'
  says: The signer it keeps in storage is 0xf287c5566bf2cbcba93c5ce123c54a1c02c64fe4 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xf287c5566bf2cbcba93c5ce123c54a1c02c64fe4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: mint
  source: '0x0abffa6201ec261ec8aac0704e0a7f7c288df676'
  file: contracts/BattBridge.sol
  line: 39
  has: batt.mint(to, amount);
  says: a claim mints BATT to the named address
  for:
  - what
  - evidence-1
- id: manager
  call: '0x7e32e468fbca1bbc85736028c284968f391adbac'
  fn: managers(address)(bool)
  args: ['0x0abffa6201ec261ec8aac0704e0a7f7c288df676']
  is: true
  says: BATT lists the bridge as a manager, so the bridge's mint calls succeed
  for:
  - what
  - evidence-3
- id: batt-set
  call: '0x0abffa6201ec261ec8aac0704e0a7f7c288df676'
  fn: batt()(address)
  is: '0x7e32e468fbca1bbc85736028c284968f391adbac'
  says: the bridge mints on this BATT token at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xf287c5566bf2cbcba93c5ce123c54a1c02c64fe4'
  is: 0
  says: the signer account has sent no transaction, so its public key is not on chain
  for:
  - what
  - justification
  - notes
- id: batt-owner
  call: '0x7e32e468fbca1bbc85736028c284968f391adbac'
  fn: owner()(address)
  is: '0x5d77d9841612b499f012b683e1447a10c9b72919'
  says: the BATT owner is the bridge's owner, a single account
  for:
  - what
  - justification
  - notes
- id: owner-nonce
  nonce: '0x5d77d9841612b499f012b683e1447a10c9b72919'
  min: 74
  says: the owner account has sent 74 transactions, so a key signs for it
  for:
  - justification
  - notes
- id: remove-manager
  source: '0x7e32e468fbca1bbc85736028c284968f391adbac'
  file: contracts/Batt.sol
  line: 17
  has: function removeManager(address _address) external onlyOwner
  says: the BATT owner removes a manager in one call
  for:
  - what
  - justification
  - action
- id: set-batt
  source: '0x0abffa6201ec261ec8aac0704e0a7f7c288df676'
  file: contracts/BattBridge.sol
  line: 28
  has: function setBatt(address _batt) external onlyOwner
  says: the bridge's owner can point it at another token
  for:
  - action
  - notes
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The bridge mints Battle Token to any address once its admin key signs the claim with ECDSA. That key has sent no transaction, so its public key is not on chain; forging it needs that key to be public elsewhere. The token's owner can switch the bridge off in one call.

## Evidence

- [claim](https://etherscan.io/address/0x0abffa6201ec261ec8aac0704e0a7f7c288df676#code) recovers the signature with ecrecover, requires the stored admin key and mints BATT to the named address.
- [setAdmin](https://etherscan.io/address/0x0abffa6201ec261ec8aac0704e0a7f7c288df676#code) is onlyOwner, so only the current key rotates.
- The [BATT token](https://etherscan.io/address/0x7e32E468fBCa1BbC85736028c284968f391Adbac#code) lists the bridge as a manager, and its owner can remove a manager.

## Reviewer notes

### Mechanism

claim (contracts/BattBridge.sol 32-41) is open to any caller: it builds the EIP-712 digest over (to, amount), recovers the signature with ecrecover (36) and requires the stored admin key (37), then mints BATT to to (39). setAdmin (24-26) is onlyOwner (0x5d77d984) and installs another ECDSA key. The signer 0xf287c556 has sent no transaction at the block, so no on-chain signature gives its public key; a quantum computer needs that key to be public elsewhere, for example in a signed claim handed to a user. The BATT owner is the same account as the bridge's owner; it can remove the bridge from BATT's managers (Batt.sol 17) or point the bridge at another token (BattBridge.sol 28). The code is immutable: no proxy, no upgrade selector. Rated LOW (exposure rubric, step 3): one known operator changes a setting.

### Checks

- eth_getCode at block 26,600,000: 1,963 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x5d77d9841612b499f012b683e1447a10c9b72919
- Sourcify/Blockscout for 0x0abffa6201ec261ec8aac0704e0a7f7c288df676: verified, name BattBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The exposure is the unbacked minting of BATT, not held funds.
- setAdmin installs another ECDSA key; it does not end the exposure. removeManager and setBatt do.
- Project left empty: no check names the team.

### Questions

- Has the signer key 0xf287c556 signed anything off chain that reached a user, such as a claim? A signature gives its public key; no check can settle this. If it has, the exposure is real and stays LOW only because the owner can switch the bridge off; if not, the bridge is not exposed.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: #1732: second reading: the question a check cannot settle written down; rated LOW (the BATT owner can switch the bridge off); "holds nothing" dropped, it needed token balances.
