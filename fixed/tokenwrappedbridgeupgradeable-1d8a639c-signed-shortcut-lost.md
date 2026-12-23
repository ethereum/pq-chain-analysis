---
id: tokenwrappedbridgeupgradeable-1d8a639c-signed-shortcut-lost
format: 2
title: AUSD bridged token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only for a holder who moves its account to real code; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d8a639cdcd6b2511f2bb16011da21da82d44a8e'
  name: TokenWrappedBridgeUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x83d7b775de608e6e5566e86a307ae65548f341f4#code
  proxy_of: '0x83d7b775de608e6e5566e86a307ae65548f341f4'
  copies: 9
  family: d7b4050c45d17e027a608f000b9556af
  upgradeable: 'yes'
  admin: '0xef1462451c30ea7ad8555386226059fe837ca4ef'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that permit stops once their accounts take real code, and that approve by a direct call keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0x83d7b775de608e6e5566e86a307ae65548f341f4'
  file: '@openzeppelin/contracts-upgradeable5/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x83d7b775de608e6e5566e86a307ae65548f341f4'
  file: '@openzeppelin/contracts-upgradeable5/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 69
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x83d7b775de608e6e5566e86a307ae65548f341f4'
  file: '@openzeppelin/contracts-upgradeable5/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x83d7b775de608e6e5566e86a307ae65548f341f4'
  file: contracts/v2/lib/TokenWrappedBridgeUpgradeable.sol
  lines:
  - 84
  - 86
  has: _mint(to, value);
  says: the bridge mints tokens to recipients, whose balances they are
  for:
  - whose
- id: supply
  call: '0x1d8a639cdcd6b2511f2bb16011da21da82d44a8e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens are outstanding at the block
  for:
  - what
- id: no-1271
  bytecode: '0x83d7b775de608e6e5566e86a307ae65548f341f4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: no-1271-shifted
  bytecode: '0x83d7b775de608e6e5566e86a307ae65548f341f4'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d8a639c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AUSD wrapped token proxy of the agglayer bridge (TokenWrappedBridgeUpgradeable): permit accepts only
    the owner''s ECDSA signature, no ERC-1271 in either selector form; approve works by direct call. PQ-19, INFORMATIONAL.
    Supply is 0 at the block; the live bridge can mint. No project: the source does not name the team well enough.
    Kept; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and compares to owner (ERC20PermitUpgradeable.sol:66-69), approve stays open (ERC20Upgradeable.sol:155-159); no ERC-1271; name AUSD read on node"
  claims: "686e320f98289e4e6b74274d19338ea9490e17cc2fa85d2188e182c07e888b7d"
related: []
---

## What happens

This bridged AUSD token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Permit requires the recovered address to equal the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Its supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0x83d7b775de608e6e5566e86a307ae65548f341f4#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x83d7b775de608e6e5566e86a307ae65548f341f4#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is TokenWrappedBridgeUpgradeable. permit (ERC20PermitUpgradeable, lines 49-72) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals owner (lines 67-69), then approves. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable, lines 155-159) sets the caller's allowance directly, so the act stays open. The bridge (bridgeAddress) mints and burns; totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f appears in the implementation's code.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover in OpenZeppelin ECDSA, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: an unused implementation: this address is an initialized proxy (name AUSD, bridge set), not the implementation itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
