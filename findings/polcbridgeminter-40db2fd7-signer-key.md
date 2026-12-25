---
id: polcbridgeminter-40db2fd7-signer-key
format: 2
title: "POLC bridge pays withdrawals on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key pulls POLC from the vault that approved the bridge; a manager can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  name: "POLCBridgeMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40db2fd7d8501667029466ec93149cc45dc7a0fb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Withdraw the vault's approval and move to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "rec"
  source: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  file: "POLCBridgeMinter.sol"
  line: 101
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the ECDSA library recovers with the ecrecover builtin"
  for:
  - evidence-1
- id: "cmp"
  source: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  file: "POLCBridgeMinter.sol"
  lines: [138, 139]
  has: "if (mSigner == signer) {"
  says: "verifyTXCall compares the recovered address with the stored signer"
  for:
  - evidence-1
  - what
- id: "req"
  source: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  file: "POLCBridgeMinter.sol"
  lines: [154, 155]
  has: "require (txv == true, \"Invalid signature\");"
  says: "withdraw requires the signature to match"
  for:
  - evidence-1
- id: "setsigner"
  source: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  file: "POLCBridgeMinter.sol"
  lines: [183, 186]
  has: "function setSigner (address _signer) public onlyManagers {"
  says: "a manager can replace the signer"
  for:
  - evidence-2
- id: "mgrok"
  call: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  data: "0x6c19e7830000000000000000000000001111111111111111111111111111111111111111"
  from: "0x00d6e1038564047244ad37080e2d695924f8515b"
  is: "0x"
  says: "setSigner succeeds from the manager"
  for:
  - evidence-2
  - justification
  - action
- id: "otherno"
  call: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  data: "0x6c19e7830000000000000000000000001111111111111111111111111111111111111111"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Caller is not manager"
  says: "setSigner reverts from anyone else"
  for:
  - evidence-2
- id: "pay"
  source: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  file: "POLCBridgeMinter.sol"
  line: 169
  has: "polcToken.transferFrom(polcVault, _wallet, (_amount - _fee))"
  says: "in transfer mode the user is paid from the vault"
  for:
  - what
- id: "allow"
  call: "0xaa8330fb2b4d5d07abfe7a72262752a8505c6b37"
  fn: "allowance(address,address)(uint256)"
  args: ["0xf7a9f6001ff8b499149569c54852226d719f2d76", "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"]
  is: "50000000000000000000000000"
  says: "the vault has approved this contract for 50 million POLC"
  for:
  - what
- id: "vbal"
  call: "0xaa8330fb2b4d5d07abfe7a72262752a8505c6b37"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf7a9f6001ff8b499149569c54852226d719f2d76"]
  is: "475431729471532173506444"
  says: "0xf7a9f600 holds 475,431.73 POLCToken at the block"
  for:
  - what
- id: "not-paused"
  storage: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  slot: "0x9"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the paused flag is false at the block"
  for:
  - notes
- id: "mgr"
  call: "0x40db2fd7d8501667029466ec93149cc45dc7a0fb"
  fn: "managers(address)(bool)"
  args: ["0x00d6e1038564047244ad37080e2d695924f8515b"]
  is: "true"
  says: "the platform wallet 0x00d6...515b is a manager"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires the ecrecover match (101, 138-155) then pays from a vault that approved 50M POLC (169); a manager can replace the signer"
  claims: "e365c0826ecb6ba4121c13552681e50eaef2d206a193c2d91cccebb7555772cc"
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires the ecrecover match (101, 138-155) then pays from a vault that approved 50M POLC (169); not paused; a manager can replace the signer"
  claims: "f9733d83673d3d59229c9ee88c0025c7be25c815eef2ca1a2a72dca7cf79e0a5"
related:
- polcbridgeminter-40db2fd7-rotate-signer-before-migrating
---

## What happens

This bridge pays a POLC withdrawal when one stored key has signed it with ECDSA. The tokens come from a vault that approved the bridge. A quantum attacker who derives that key can withdraw POLC up to what the vault holds and allows.

## Evidence

- [withdraw](https://etherscan.io/address/0x40db2fd7d8501667029466ec93149cc45dc7a0fb#code) recovers the signature with ecrecover and requires it to match the stored signer.
- [setSigner](https://etherscan.io/address/0x40db2fd7d8501667029466ec93149cc45dc7a0fb#code) lets any manager replace the signer key.

## Reviewer notes

### Mechanism

withdraw refuses while paused, which it is not at the block, and requires a match (155), then calls the logger (which accepts this contract as caller) and, since txMode is 1 (slot 8), transfers POLC from the vault 0xf7a9...2d76 to the user and fee wallets. setSigner (183-186, onlyManagers) replaces the signer; the platform wallet 0x00d6...515b is a manager, an EOA with nonce 607, and a simulated setSigner from it succeeds. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 5,167 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x40db2fd7d8501667029466ec93149cc45dc7a0fb: verified, name POLCBridgeMinter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
