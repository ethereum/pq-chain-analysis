---
id: ethpriverc20vault-8004de45-signed-shortcut-lost
format: 2
title: StakeWise vault share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only ECDSA; a holder with real code keeps approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8004de45c63256873225f509d1a0cf6fecc4c5c3'
  name: EthPrivErc20Vault
  code: verified
  code_url: https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code
  proxy_of: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to use approve, or add an ERC-1271 path to permit.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 91
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 104
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 54
  - 56
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x8004de45c63256873225f509d1a0cf6fecc4c5c3'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the vault has 1e9 wei of shares in all
  for:
  - what
- id: self-balance
  call: '0x8004de45c63256873225f509d1a0cf6fecc4c5c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8004de45c63256873225f509d1a0cf6fecc4c5c3'
  is: '1000000000'
  says: the vault itself holds all 1e9 wei of shares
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
- who: r-8004de45-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs EthPrivErc20Vault. ERC20Upgradeable.permit (lines 81-112) recovers the EIP-712
    permit digest with ecrecover and reverts unless the recovered address equals owner; it then sets the allowance.
    approve (lines 54-60) sets the caller''s allowance directly. Under EIP-8151 ecrecover returns nothing for an
    account with real code, so such a holder can no longer use permit but can still call approve. INFORMATIONAL
    PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass on the node: permit accepts only an ecrecover result equal to the owner, and approve stays open by direct call, so it is a PQ-19 migration notice at INFORMATIONAL with liveness impact. The supply facts and the header match."
  claims: "23094e8ea17c68a30fda1285958b72d51b24f58c714f7599df30f3e9571c8c79"
related: []
---

## What happens

This StakeWise private vault lets a share holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Its only shares are the 1e9 wei the vault holds itself.

## Evidence

- [permit](https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code) recovers the signer with ecrecover and requires it to equal the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The proxy runs EthPrivErc20Vault. ERC20Upgradeable.permit (lines 81-112) recovers the EIP-712 permit digest with ecrecover and reverts unless the recovered address equals owner; it then sets the allowance. approve (lines 54-60) sets the caller's allowance directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder can no longer use permit but can still call approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the validators manager signature: ValidatorUtils.isValidManagerSignature uses SignatureChecker.isValidSignatureNow, which falls back to ERC-1271 with the full signature, so a manager with real code still works (line 61).
- Ruled out: a fixed gas amount: permit calls ecrecover as a Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
