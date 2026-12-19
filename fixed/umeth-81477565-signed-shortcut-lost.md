---
id: umeth-81477565-signed-shortcut-lost
format: 2
title: UMETH holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x814775659dc0e677b517c74ac235a76c3bfb2b1a"
  name: "UMETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9e10dc5db5217bf39220ace580e61a9ff496a5d8#code
  proxy_of: "0x9e10dc5db5217bf39220ace580e61a9ff496a5d8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb5930682007e1536ca6c53cd05fed06aa4359c09"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x814775659dc0e677b517c74ac235a76c3bfb2b1a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009e10dc5db5217bf39220ace580e61a9ff496a5d8'
  says: the proxy's EIP-1967 implementation slot holds the UMETH implementation 0x9e10dc5d
  for:
  - what
  - notes
- id: permit-recover
  source: '0x9e10dc5db5217bf39220ace580e61a9ff496a5d8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x9e10dc5db5217bf39220ace580e61a9ff496a5d8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-guard
  source: '0x9e10dc5db5217bf39220ace580e61a9ff496a5d8'
  file: contracts/UMETH.sol
  lines:
  - 255
  - 259
  has: _requireNotBlacklisted(owner);
  says: UMETH's _approve, used by approve and permit alike, checks only the blacklist, not the pause
  for:
  - notes
- id: upgrade-auth
  source: '0x9e10dc5db5217bf39220ace580e61a9ff496a5d8'
  file: contracts/UMETH.sol
  line: 242
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner authorises upgrades
  for:
  - notes
- id: permit-sel
  selector: '0x9e10dc5db5217bf39220ace580e61a9ff496a5d8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x9e10dc5db5217bf39220ace580e61a9ff496a5d8'
  fn: approve(address,uint256)
  says: the implementation has approve
  for:
  - what
  - action
- id: no-1271
  bytecode: '0x9e10dc5db5217bf39220ace580e61a9ff496a5d8'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-oz56
  bytecode: '0x9e10dc5db5217bf39220ace580e61a9ff496a5d8'
  has: 0b135d3f
  absent: true
  says: the implementation has no shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x814775659dc0e677b517c74ac235a76c3bfb2b1a'
  fn: symbol()(string)
  args: []
  is: UMETH
  says: the proxy's token symbol is UMETH
  for:
  - what
- id: token-name
  call: '0x814775659dc0e677b517c74ac235a76c3bfb2b1a'
  fn: name()(string)
  args: []
  is: UMX Staked ETH
  says: the proxy's token name is UMX Staked ETH
  for:
  - what
  - notes
- id: supply
  call: '0x814775659dc0e677b517c74ac235a76c3bfb2b1a'
  fn: totalSupply()(uint256)
  args: []
  is: '35198202851830000000000'
  says: about 35,198 UMETH exist at the block
  for:
  - what
  - whose
  - notes
- id: not-paused
  call: '0x814775659dc0e677b517c74ac235a76c3bfb2b1a'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0x814775659dc0e677b517c74ac235a76c3bfb2b1a'
  fn: owner()(address)
  args: []
  is: '0xb5930682007e1536ca6c53cd05fed06aa4359c09'
  says: the owner, who can upgrade, is 0xb5930682
  for:
  - notes
- id: owner-threshold
  call: '0xb5930682007e1536ca6c53cd05fed06aa4359c09'
  fn: getThreshold()(uint256)
  args: []
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - notes
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a262f8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer==owner (ERC20PermitUpgradeable.sol:64-66), no ERC-1271 selector, direct approve stays (ERC20Upgradeable.sol:143-145); all checks ok"
  claims: "1202ae25eeac8f3c793011901b105d75f4e22821b0c584b346ba6c31daaa95c4"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer==owner (ERC20PermitUpgradeable.sol:64-66), no ERC-1271 selector, direct approve stays (ERC20Upgradeable.sol:143-145); not paused, so permit is live."
  claims: "5d1ddf0eb97f9833c5290835374e4fd26a984adf412a117893a0209b0bcb72ed"
related:
- umeth-7b6b5fdd-signed-shortcut-lost
---

## What happens

UMETH (UMX Staked ETH) is a token whose permit sets an allowance when the holder signs it with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works. About 35,198 UMETH exist.

## Evidence

- [permit](https://etherscan.io/address/0x9e10dc5db5217bf39220ace580e61a9ff496a5d8#code) recovers the signer with ECDSA and requires it to equal the owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x9e10dc5db5217bf39220ace580e61a9ff496a5d8#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to UMETH (implementation 0x9e10dc5d…a5d8). permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 hash, calls ECDSA.recover(hash, v, r, s) and reverts unless the recovered address equals owner, then calls _approve. Under EIP-8151 recovery returns nothing for an owner whose account has real code, so its permit reverts. approve (ERC20Upgradeable, lines 143-145) sets the allowance of msg.sender without a signature, so the same act stays open. UMETH's _approve (lines 255-260) checks only the blacklist, for approve and permit alike; pause does not gate either. At the block the token is not paused, its name is UMX Staked ETH, totalSupply is 35,198.20285183 UMETH, and the owner, which also authorises upgrades (_authorizeUpgrade, line 242), is a Safe with threshold 3.

### Checks

- At block 26,438,999 the proxy's implementation slot holds 0x9e10dc5d, whose code has the permit and approve selectors and no ERC-1271 selector in either form.
- Source read for 0x9e10dc5d on Etherscan and Sourcify (exact match).
- Ruled out: a rated issue: OpenZeppelin ECDSA forwards all gas to the precompile.
- Value: the scaffold read no ETH and no priced token at the proxy; the UMETH supply belongs to its holders.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written, every fact re-read at this address.
- 2026-12-12: #2043: second reading by another reader: every check re-run at block 26438999; text reduced to what the checks show.
