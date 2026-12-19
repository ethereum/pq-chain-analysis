---
id: singleassetvaultv2-00169d5d-signed-shortcut-lost
format: 2
title: Dummy vault shareholders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00169d5d83433e11c3fd70cabf7e40d85a0f63f3'
  name: SingleAssetVaultV2
  code: verified
  code_url: https://etherscan.io/address/0x5766c392ecc8deef0a1fad6286591d67414a58e2#code
  proxy_of: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  copies: 7
  family: 6ace8150b13e537cfbfef5762319f37a
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 64
  has: require(signer == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 139
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0x5766c392ecc8deef0a1fad6286591d67414a58e2'
  file: contracts/vaults/SingleAssetVault.sol
  lines:
  - 99
  - 101
  has: _onlyGovernance();
  says: unpause is governance-only
  for:
  - what
- id: gov
  call: '0x00169d5d83433e11c3fd70cabf7e40d85a0f63f3'
  fn: governance()(address)
  is: '0x457a60065050050b3e64fcd96cfb973123d38338'
  says: the vault's governance is this address
  for:
  - what
- id: gov-code
  code: '0x457a60065050050b3e64fcd96cfb973123d38338'
  is: contract
  says: the governance address holds contract code
  for:
  - what
- id: paused
  call: '0x00169d5d83433e11c3fd70cabf7e40d85a0f63f3'
  fn: paused()(bool)
  is: 'true'
  says: the vault is paused at the block
  for:
  - what
- id: paused-old
  call: '0x00169d5d83433e11c3fd70cabf7e40d85a0f63f3'
  fn: paused()(bool)
  is: 'true'
  at: 22000000
  says: it was already paused at block 22,000,000
  for:
  - what
- id: supply
  call: '0x00169d5d83433e11c3fd70cabf7e40d85a0f63f3'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: supply-old
  call: '0x00169d5d83433e11c3fd70cabf7e40d85a0f63f3'
  fn: totalSupply()(uint256)
  is: '0'
  at: 22000000
  says: none existed at block 22,000,000 either
  for:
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
- who: r-00169d5d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dummy vault shareholders whose accounts take real code lose permit. The Dummy vault lets a holder
    approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code
    can no longer use permit; an EIP-7702 delegation keeps working. The vault is paused with no shares issued; only
    its governance can unpause it. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None.
    Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer==owner (draft-ERC20PermitUpgradeable.sol:63-64), no 1271 selector, direct approve remains; PQ-19 fits."
  claims: "0526dc3cc0611d46ff185ae0d1c9c91ab77fab63f5c52d442feeb2883599b8fd"
related: []
---

## What happens

The Dummy vault lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The vault is paused with no shares issued; only its governance can unpause it.

## Evidence

- [permit](https://etherscan.io/address/0x5766c392ecc8deef0a1fad6286591d67414a58e2#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5766c392ecc8deef0a1fad6286591d67414a58e2#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs SingleAssetVaultV2 (ERC20PermitUpgradeable). permit (draft-ERC20PermitUpgradeable.sol, line 48) recovers the signer on line 63 and requires it to equal the holder on line 64 before _approve. approve (ERC20Upgradeable.sol, line 138) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. At the block the vault is paused (deposit and withdraw need whenNotPaused) and its supply is zero; unpause (SingleAssetVault.sol, lines 99-101) is governance-only, so it is dormant but restartable.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: the vault's own source has no recovery; only permit (through the ECDSA library) recovers.
- Ruled out: other copies of this code: they are other addresses with their own state; this card is about this address alone, which has no shares and is paused at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
