---
id: erc4626wrapperstrategy-8fc7719e-signed-shortcut-lost
format: 2
title: sLP-ynRWAx-USDx holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fc7719e56497fce51ccc0d1d5a9bb626a9ab45e'
  name: ERC4626WrapperStrategy
  code: verified
  code_url: https://etherscan.io/address/0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef#code
  proxy_of: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0915f16bcd594418ed1b29a724dd323e0bab4da1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  file: lib/yieldnest-vault/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 71
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance after the signature check
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  file: lib/yieldnest-vault/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  file: lib/yieldnest-vault/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-body
  source: '0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef'
  file: lib/yieldnest-vault/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: symbol
  call: '0x8fc7719e56497fce51ccc0d1d5a9bb626a9ab45e'
  fn: symbol()(string)
  is: sLP-ynRWAx-USDx
  says: the share's symbol is sLP-ynRWAx-USDx
  for:
  - what
- id: supply
  call: '0x8fc7719e56497fce51ccc0d1d5a9bb626a9ab45e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: unpaused
  call: '0x8fc7719e56497fce51ccc0d1d5a9bb626a9ab45e'
  fn: paused()(bool)
  is: 'false'
  says: the strategy is not paused
  for:
  - what
- id: init
  storage: '0x8fc7719e56497fce51ccc0d1d5a9bb626a9ab45e'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized (OpenZeppelin Initializable slot is 1)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8fc7719e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC4626WrapperStrategy share: ECDSA-only permit, direct approve stays, no shares issued. PQ-19
    migration notice, INFORMATIONAL (was LOW): nothing breaks unless a holder moves its account to real code; the
    direct call stays. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ecrecover against the holder with no ERC-1271 branch, approve is direct; the card states it is initialized, unpaused, with no shares"
  claims: "4445a3dae9258403ab0cddf1298448b59c48d84f22179d630fd6f757327440de"
related: []
---

## What happens

The sLP-ynRWAx-USDx share lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this block it is initialized and not paused, with no shares issued.

## Evidence

- [permit](https://etherscan.io/address/0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1bfe4583598e5e76cfb1c98be5d6b88adcd5d6ef#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs ERC4626WrapperStrategy, which inherits BaseStrategy and BaseVault; BaseVault inherits ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, line 49) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA on line 66 and requires it to equal the holder on line 67 before setting the allowance. approve (ERC20Upgradeable.sol, line 155) sets the caller's own allowance; BaseVault does not override it. Neither isValidSignature selector is in the implementation's code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The vault storage's initialized slot is 1, paused() is false and totalSupply() is 0 at block 26,438,999: the strategy is live but no shares exist yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit's source has no such branch.
- Ruled out: another signed function: the only ECDSA.recover call in the verified source outside the ECDSA library and comments is in permit (ERC20PermitUpgradeable.sol, line 66).
- Ruled out: an unused, never-initialized address: the proxy's OpenZeppelin Initializable slot holds 1, its name and symbol are set and it is not paused; it holds nothing and has issued no shares at the block.
- Ruled out: a rated issue that breaks by itself: OpenZeppelin ECDSA.recover calls the precompile with all remaining gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
