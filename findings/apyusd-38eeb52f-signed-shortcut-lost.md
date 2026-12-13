---
id: apyusd-38eeb52f-signed-shortcut-lost
format: 2
title: apyUSD permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder who moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a'
  name: ApyUSD
  label: 'Apyx: apyUSD Token'
  code: verified
  code_url: https://etherscan.io/address/0xfd616567ecc1607f61073951a1e822f7315bb112#code
  proxy_of: '0xfd616567ecc1607f61073951a1e822f7315bb112'
  copies: 2
  family: 8d3cdf4d76d9ec1dad2e4f18be258c90
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19989
impact: liveness
action: Tell holders who plan to move their accounts to real code to approve spenders with a direct approve call,
  not permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xfd616567ecc1607f61073951a1e822f7315bb112'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xfd616567ecc1607f61073951a1e822f7315bb112'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the holder's own tokens
  for:
  - what
  - whose
- id: ecrecover
  source: '0xfd616567ecc1607f61073951a1e822f7315bb112'
  file: dependencies/@openzeppelin-contracts-5.5.0/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and asks no ERC-1271 contract
  for:
  - what
- id: approve
  source: '0xfd616567ecc1607f61073951a1e822f7315bb112'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38eeb52f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: apyUSD proxy (verified OpenZeppelin 5.5 implementation): permit accepts only the holder''s ECDSA
    signature, with no ERC-1271 path, and approve stays open by a direct call; not paused at the block. Re-rated
    from LOW to INFORMATIONAL PQ-19, a migration notice. The family''s replay is a CoW settlement that bundles other
    signed steps, so it is not cited; evidence is source. No project named. Refuter agreed; no correction by the
    reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses plain ECDSA.recover/ecrecover with no ERC-1271 (ERC20PermitUpgradeable.sol:64-69, ECDSA.sol:190), not overridden in ApyUSD; approve stays open by msg.sender (ERC20Upgradeable.sol:143-146)"
  claims: "e09e5516bae5d16a0cbfce8bc475a5580616b6e6435b6acd3c41d5e772d8c68b"
related: []
---

## What happens

apyUSD lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xfd616567ecc1607f61073951a1e822f7315bb112#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0xfd616567ecc1607f61073951a1e822f7315bb112#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy at 0x38eeb52f runs ApyUSD (implementation 0xfd616567), which inherits OpenZeppelin 5.5 ERC20PermitUpgradeable without overriding permit. permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 digest with the owner's nonce, calls ECDSA.recover (ECDSA.sol line 190, plain ecrecover, no ERC-1271), reverts with ERC2612InvalidSigner unless the recovered address equals owner, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable.sol, lines 143-146) sets the allowance of msg.sender directly, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: ECDSA.recover calls ecrecover only (ECDSA.sol line 190); ApyUSD does not override permit (it inherits ERC20PermitUpgradeable, ApyUSD.sol line 98).
- Ruled out: a dormant path: paused() is false at the block, and the study's window shows 77 recoveries in real transactions.
- Ruled out: a break with nobody migrating: the family's replay of tx 0xb3cbf622 passes under EIP-8151 alone and fails only with code at the signer; it is a CoW settlement that bundles other signed steps, so it is not cited.
- Ruled out: other signed paths: no other ecrecover, ECDSA or isValidSignature use in the ApyUSD sources.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
