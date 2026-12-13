---
id: catpoundvault-650afd1c-signed-shortcut-lost
format: 2
title: Catpound vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder still approves by calling approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x650afd1cf96cd239b8b130934910887422e3613c'
  name: CatpoundVault
  code: verified
  code_url: https://etherscan.io/address/0x650afd1cf96cd239b8b130934910887422e3613c#code
  copies: 7
  family: b4ec37a83df8a11e0dbcd653be877571
  upgradeable: 'no'
  admin: '0xcc4c23ede685a5576c6090e454ffb28dc87abd61'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve by a direct call, not a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x650afd1cf96cd239b8b130934910887422e3613c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x650afd1cf96cd239b8b130934910887422e3613c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x650afd1cf96cd239b8b130934910887422e3613c'
  file: src/CatpoundVault.sol
  lines:
  - 585
  - 594
  has: return super.deposit(assets, receiver);
  says: deposits mint shares to the depositor's receiver, so shares are users' claims
  for:
  - whose
- id: supply
  call: '0x650afd1cf96cd239b8b130934910887422e3613c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: unpaused
  call: '0x650afd1cf96cd239b8b130934910887422e3613c'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - what
- id: open
  call: '0x650afd1cf96cd239b8b130934910887422e3613c'
  fn: depositsClosed()(bool)
  is: 'false'
  says: deposits are open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-650afd1c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CatPound vault shares use an ECDSA-only permit and approve works directly: INFORMATIONAL under
    PQ-19 (was LOW). Empty but open for deposits at the block. Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (ERC20Permit.sol:61-62), no ERC-1271; approve (ERC20.sol:127-129) not overridden in CatpoundVault keeps the act"
  claims: "498b3d24b060a70e7d7748f1fb43b8e16f2ec517880e0a3559437af2d400518b"
related: []
---

## What happens

This Catpound vault's share token takes approvals by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer sign a permit; approve still works, and an EIP-7702 delegation keeps permits working. No shares exist at the block, and deposits are open.

## Evidence

- [permit](https://etherscan.io/address/0x650afd1cf96cd239b8b130934910887422e3613c#code) recovers the signer with ECDSA and requires it to equal the share owner.
- [approve](https://etherscan.io/address/0x650afd1cf96cd239b8b130934910887422e3613c#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

CatpoundVault is an ERC-4626 vault whose shares inherit OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 44-67) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 61) and reverts unless it equals the owner (line 62), then calls _approve. There is no ERC-1271 branch. ERC20.approve (lines 127-131) sets the same allowance for msg.sender without a signature, so a holder whose account takes real code keeps the act through a direct call. Allowances matter for transferFrom and for withdraw/redeem on behalf of an owner. At block 26,438,999 totalSupply is 0, paused() is false and depositsClosed() is false: the vault is open for deposits but has no shares outstanding.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit.sol, lines 61-63).
- Ruled out: a fault that breaks by itself under the change: permit forwards all gas to the recovery, and the dossier lists no replay for this code.
- Ruled out: an implementation used only behind proxies: the address is not a proxy and runs its own state (owner set, deposits open).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
