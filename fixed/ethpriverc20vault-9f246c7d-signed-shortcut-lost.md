---
id: ethpriverc20vault-9f246c7d-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only ECDSA; a holder whose account takes real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f246c7d0ef39fffaf4101c073d3a3615e80e842'
  name: EthPrivErc20Vault
  code: verified
  code_url: https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code
  proxy_of: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 16
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, once your account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 91
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 104
  has: recoveredAddress != owner
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - what
- id: approve
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 54
  - 56
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: manager
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/libraries/ValidatorUtils.sol
  line: 61
  has: SignatureChecker.isValidSignatureNow(validatorsManager, messageHash, signature)
  says: manager signatures are checked through SignatureChecker, with ERC-1271 for signers with code
  for:
  - notes
- id: supply
  call: '0x9f246c7d0ef39fffaf4101c073d3a3615e80e842'
  fn: totalSupply()(uint256)
  is: '163995348180203007496'
  says: the vault has shares outstanding at the block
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
- who: r-9f246c7d-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (ERC20Upgradeable.sol, lines 81-110) recovers the signer of the EIP-712 Permit message
    with ecrecover and requires it to equal the named owner, then sets the allowance. approve (lines 54-61) sets
    the same allowance for msg.sender directly. The vault''s validators-manager signatures go through OpenZeppelin
    SignatureChecker, which asks ERC-1271 for a signer with code, so they are not affected. INFORMATIONAL PQ-19
    (was LOW), as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that passed on the node: permit accepts only an ecrecover signer equal to the owner, and approve sets the caller's allowance directly. That fits PQ-19, and INFORMATIONAL/liveness follow the migration-notice rules."
  claims: "81459c6e3a76d7d788b43603d12d9feb5f69190728decc4feb4c8c7f10d5bd46"
related: []
---

## What happens

This StakeWise vault's share token lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Upgradeable.sol, lines 81-110) recovers the signer of the EIP-712 Permit message with ecrecover and requires it to equal the named owner, then sets the allowance. approve (lines 54-61) sets the same allowance for msg.sender directly. The vault's validators-manager signatures go through OpenZeppelin SignatureChecker, which asks ERC-1271 for a signer with code, so they are not affected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: validators manager signatures: checked with SignatureChecker.isValidSignatureNow, which falls back to ERC-1271 (ValidatorUtils.sol line 61).
- Ruled out: address in use: totalSupply is about 164 shares at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
