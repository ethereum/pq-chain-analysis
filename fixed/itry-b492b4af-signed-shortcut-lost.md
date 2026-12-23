---
id: itry-b492b4af-signed-shortcut-lost
format: 2
title: iTry holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb492b4afd9658093694cf9452d5c272e8230f3b0'
  name: iTry
  code: verified
  code_url: https://etherscan.io/address/0x0679eaa2443e5fea70eea7ac9508fd357406fdad#code
  proxy_of: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 56
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  fn: approve(address,uint256)
  says: the running code has a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb492b4afd9658093694cf9452d5c272e8230f3b0'
  fn: totalSupply()(uint256)
  is: '105474709454682242903903853'
  says: the token has holders' supply at this address
  for:
  - what
  - whose
- id: state
  call: '0xb492b4afd9658093694cf9452d5c272e8230f3b0'
  fn: transferState()(uint8)
  is: '1'
  says: the transfer state at the block is 1
  for:
  - what
- id: state-enum
  source: '0x0679eaa2443e5fea70eea7ac9508fd357406fdad'
  file: src/token/iTRY/IiTryDefinitions.sol
  lines:
  - 6
  - 7
  has: WHITELIST_ENABLED
  says: 'transfer state 1 is WHITELIST_ENABLED: transfers only between whitelisted addresses'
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
- who: r-b492b4af, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: iTry: ECDSA-only permit, direct approve stays; transfers whitelisted only. PQ-19 migration notice,
    INFORMATIONAL (was LOW): nothing breaks unless a holder moves its account to real code; the direct call stays.
    Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the holder, no ERC-1271 selector, approve is direct; the whitelist limits transfers, not permit, as the card says"
  claims: "06e216ab59e1117436ad37bb71d6ce257d18b78698715c9ab5bea1e12563fe06"
related: []
---

## What happens

The iTry token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call; at this block transfers are open to whitelisted addresses only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0679eaa2443e5fea70eea7ac9508fd357406fdad#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x0679eaa2443e5fea70eea7ac9508fd357406fdad#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running iTry. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (line 71), requires it to equal the holder (line 72) and sets the allowance. approve (ERC20Upgradeable.sol, line 141) sets the caller's own allowance with no signature. Neither path is gated by transferState, which only guards transfers in _beforeTokenTransfer. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: another signed function: iTry.sol and its bases recover a signature only in permit.
- Ruled out: an unused address: totalSupply() through the proxy is 105,474,709 iTry and transferState is 1 (whitelist only), so the token is initialized and in use.
- Ruled out: a rated issue: permit checks the signature in the same call that uses it and forwards all gas to the recovery; nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
