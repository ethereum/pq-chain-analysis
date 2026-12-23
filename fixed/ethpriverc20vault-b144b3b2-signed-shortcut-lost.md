---
id: ethpriverc20vault-b144b3b2-signed-shortcut-lost
format: 2
title: ccmETH vault share holders whose accounts take real code lose permit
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
  address: '0xb144b3b2d2a7d82e53bc70659be03bcd21cd94e8'
  name: EthPrivErc20Vault
  code: verified
  code_url: https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code
  proxy_of: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 845
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 81
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 91
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  line: 104
  has: recoveredAddress != owner
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 54
  - 56
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sigcheck
  source: '0x52f109e42b4f762b361e67a30ce07615f981677e'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 23
  - 28
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: a validators manager with code is asked through ERC-1271
  for:
  - notes
- id: supply
  call: '0xb144b3b2d2a7d82e53bc70659be03bcd21cd94e8'
  fn: totalSupply()(uint256)
  is: '5483103134351838437726'
  says: 'the share token has a supply at this address: it is in use'
  for:
  - what
- id: symbol
  call: '0xb144b3b2d2a7d82e53bc70659be03bcd21cd94e8'
  fn: symbol()(string)
  is: ccmETH
  says: the share token's symbol is ccmETH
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
- who: r-b144b3b2-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs implementation 0x52f109e42b4f762b361e67a30ce07615f981677e. permit (contracts/base/ERC20Upgradeable.sol,
    line 81) recovers the signer with ecrecover (line 91), forwarding all gas, and reverts unless the recovered
    address equals the holder (line 104). approve (line 54) sets the caller''s own allowance. Under EIP-8151 the
    recovery returns no address for an account with real code, so its permits are refused; a delegated account still
    recovers. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The permit check, which recovers the signer with ecrecover and requires the holder, and the direct approve both pass on the node, so this fits PQ-19 as an INFORMATIONAL migration notice with liveness impact. Every claim is backed by a check that passed."
  claims: "a5482d83c555e5a3bd42b610842e49e998d024a89e64b2bec2e01bedf8e43bcc"
related: []
---

## What happens

This vault's ccmETH share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x52f109e42b4f762b361e67a30ce07615f981677e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x52f109e42b4f762b361e67a30ce07615f981677e. permit (contracts/base/ERC20Upgradeable.sol, line 81) recovers the signer with ecrecover (line 91), forwarding all gas, and reverts unless the recovered address equals the holder (line 104). approve (line 54) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: permit uses the ecrecover builtin, which forwards all gas (line 91).
- Ruled out: the validators manager's signature: ValidatorUtils uses SignatureChecker.isValidSignatureNow, which asks a signer with code through ERC-1271 with the full signature, so it is not affected.
- Ruled out: an unused address: totalSupply() through the proxy is 5,483,103,134,351,838,437,726 base units.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
