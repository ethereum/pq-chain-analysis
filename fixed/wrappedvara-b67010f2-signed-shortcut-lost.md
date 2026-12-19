---
id: wrappedvara-b67010f2-signed-shortcut-lost
format: 2
title: Vara token permits fail once a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve still works by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb67010f2246814e5c39593ac23a925d9e9d7e5ad'
  name: WrappedVara
  code: verified
  code_url: https://etherscan.io/address/0x0dcf2f47a99b09f4489166e8278e830b9800ac05#code
  proxy_of: '0x0dcf2f47a99b09f4489166e8278e830b9800ac05'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders: approve spenders with a normal approve transaction, not a permit signature, before moving the
  account to real code.'
evidence_level: source
checks:
- id: permit
  source: '0x0dcf2f47a99b09f4489166e8278e830b9800ac05'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x0dcf2f47a99b09f4489166e8278e830b9800ac05'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: function approve(address spender, uint256 value)
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: nocode1271
  source: '0x0dcf2f47a99b09f4489166e8278e830b9800ac05'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: if (signer != owner) {
  says: the signer is compared directly with the owner; no ERC-1271 path
  for:
  - justification
  - what
- id: name
  call: '0xb67010f2246814e5c39593ac23a925d9e9d7e5ad'
  fn: name()(string)
  is: Bridged Wrapped Vara
  says: the address is a token called Bridged Wrapped Vara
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
- who: r-b67010f2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit recovers the signer with ECDSA only, no ERC-1271 branch;
    approve stays a direct call.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ECDSA.recover signer with owner (ERC20PermitUpgradeable.sol:64-67), no ERC-1271 anywhere in source; approve is the direct path (ERC20Upgradeable.sol:143); fits PQ-19."
  claims: "6b6cd31cf0c10d4474057c26890870daef16da4c17a515030267724f41228538"
related: []
---

## What happens

This token accepts an off-chain permit signature from a holder and sets the allowance if the recovered ECDSA signer is the holder. A holder whose account takes real code stops being recovered, so its permits fail; an EIP-7702 delegation keeps working. A direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x0dcf2f47a99b09f4489166e8278e830b9800ac05#code) compares the ECDSA-recovered signer with the owner and reverts otherwise.

## Reviewer notes

### Mechanism

The proxy runs the WrappedVara implementation, which inherits OpenZeppelin's ERC20PermitUpgradeable. permit() recovers the signer with ECDSA.recover (ecrecover) and requires it to equal the owner; there is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permit reverts. approve() is a direct call by the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the permit lines (64-65) compare only the recovered signer with the owner; no isValidSignature call in the token's source.
- Ruled out: Direct path: approve (ERC20Upgradeable line 143) sets an allowance without a signature.
- Ruled out: This is a migration notice only: nothing here breaks with nobody migrating; no fixed gas amount is given to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
