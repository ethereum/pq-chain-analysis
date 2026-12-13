---
id: permissionedtoken-f05f7ab9-signed-shortcut-lost
format: 2
title: CARRY holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf05f7ab9b05d9dcf99b8e9bbae8e5e4a3201d004'
  name: PermissionedToken
  code: verified
  code_url: https://etherscan.io/address/0x29636ea7fc6f7024839e98b721b01c0d652ea03c#code
  proxy_of: '0x29636ea7fc6f7024839e98b721b01c0d652ea03c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe83ae629136b8faf856e8aa294b45d407462d51b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders: approve spenders with a direct approve call before or after moving the account to real code.'
evidence_level: source
checks:
- id: permit-recover
  source: '0x29636ea7fc6f7024839e98b721b01c0d652ea03c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x29636ea7fc6f7024839e98b721b01c0d652ea03c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit approves a spender for the owner's tokens
  for:
  - what
  - whose
- id: ecrecover
  source: '0x29636ea7fc6f7024839e98b721b01c0d652ea03c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0x29636ea7fc6f7024839e98b721b01c0d652ea03c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xf05f7ab9b05d9dcf99b8e9bbae8e5e4a3201d004'
  fn: name()(string)
  is: Vault Street Carry
  says: the token at this address is named Vault Street Carry
  for:
  - what
- id: supply
  call: '0xf05f7ab9b05d9dcf99b8e9bbae8e5e4a3201d004'
  fn: totalSupply()(uint256)
  is: '3616783862066'
  says: holders hold 3,616,783.862066 CARRY (6 decimals) at the block
  for:
  - whose
- id: not-paused
  call: '0xf05f7ab9b05d9dcf99b8e9bbae8e5e4a3201d004'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f05f7ab9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault Street Carry: ECDSA-only permit, direct approve stays. PQ-19 migration notice, INFORMATIONAL
    (was LOW): nothing breaks unless a holder moves its account to real code; the direct call stays. Refuter agreed;
    check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner with no ERC-1271 path, approve is direct; whitelist and pause do not guard permit or approve"
  claims: "d1672016d1f0993d916aeb372ae109a0b9a4423646c59cc2693508761c84f3b3"
related: []
---

## What happens

The Vault Street Carry token lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. A direct approve call from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x29636ea7fc6f7024839e98b721b01c0d652ea03c#code) recovers the signer with ECDSA and requires it to equal the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x29636ea7fc6f7024839e98b721b01c0d652ea03c#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to PermissionedToken, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 47-70) checks the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (line 64), which calls the ecrecover precompile (ECDSA.sol line 190), and reverts unless the recovered address equals owner; it then calls _approve. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner. approve (ERC20Upgradeable lines 143-147) sets the caller's own allowance without a signature, so the same act stays open. Transfers are gated by a whitelist of addresses (_update, lines 119-131), which does not depend on the signature. At the block the token is not paused and has a supply of about 3.6 million CARRY.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable lines 47-70), and no other source file asks isValidSignature.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover as a Solidity builtin, forwarding all gas (line 190).
- Ruled out: a signature another party already holds and acts on later: a permit is used once when submitted and consumes the nonce; the owner can approve directly, so this is a notice, not a rated finding.
- Ruled out: an unused address: the proxy holds a supply of 3,616,783.862066 CARRY and is not paused at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
