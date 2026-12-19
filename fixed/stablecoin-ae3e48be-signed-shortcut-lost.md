---
id: stablecoin-ae3e48be-signed-shortcut-lost
format: 2
title: Forte AUD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae3e48be75859d75ab9af8677615e73202f0859b'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa#code
  proxy_of: '0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa'
  copies: 1
  upgradeable: 'yes'
  admin: '0x50dd17d437b0d6b3e8a46af61bbb5432aa8604d3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell Forte AUD holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: name
  call: '0xae3e48be75859d75ab9af8677615e73202f0859b'
  fn: name()(string)
  is: Forte AUD
  says: the token at this address is named Forte AUD
  for:
  - action
  - what
- id: supply
  call: '0xae3e48be75859d75ab9af8677615e73202f0859b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0xae3e48be75859d75ab9af8677615e73202f0859b'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: init
  storage: '0xae3e48be75859d75ab9af8677615e73202f0859b'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: recover
  source: '0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ae3e48be, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Forte AUD proxy running Stablecoin 0x598750d7: permit ECDSA-only, approve open; supply
    0, not paused. PQ-19 INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stablecoin-ae3e48be-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "5c54b310243029021d216b5782c32226986778b424cb1c85bc1f60d4e506f2c9"
related: []
---

## What happens

The Forte AUD token lets a holder set an allowance with a signed permit, checked with ECDSA against the named holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. No tokens are in circulation, and transfers are not paused.

## Evidence

- [permit](https://etherscan.io/address/0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa#code) recovers the signer with ECDSA and requires it to be the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x598750d7f46290dbe8247fd0fe4fdf71d7f798aa#code) sets the caller's own allowance with no signature.
- The [token](https://etherscan.io/address/0xae3e48be75859d75ab9af8677615e73202f0859b#readProxyContract) reports a total supply of zero.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is Stablecoin (0x598750d7). The proxy is initialized (slot 0 = 1) and name() returns Forte AUD. permit (ERC20PermitUpgradeable, lines 56-75) requires block.timestamp <= deadline, consumes the owner's nonce, hashes the EIP-712 message, recovers the signer with ECDSAUpgradeable.recover (plain ecrecover, line 139 of ECDSAUpgradeable) and requires signer == owner before _approve. There is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so recover reverts and permit fails for that owner. approve (ERC20Upgradeable, lines 141-145) sets the caller's allowance with no signature, so the same act stays open. Pause and blacklist guards sit in _beforeTokenTransfer and do not touch permit or approve. At the block the total supply is zero and the token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the implementation's code.
- Ruled out: unused implementation: this is the proxy, initialized (slot 0 = 1) and answering name() = Forte AUD; the implementation itself was removed as not in use in another row.
- Ruled out: a gas amount fixed in the code: the recovery is a Solidity ecrecover call that forwards all gas.
- Ruled out: a pause blocking permit: paused() is false at the block, and the pause guard applies only to transfers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
