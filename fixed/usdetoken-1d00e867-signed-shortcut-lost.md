---
id: usdetoken-1d00e867-signed-shortcut-lost
format: 2
title: USDE holders whose accounts take real code lose permit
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
  address: '0x1d00e86748573c322f4cc41518aa0e77bd912eb4'
  name: USDEToken
  code: verified
  code_url: https://etherscan.io/address/0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c#code
  proxy_of: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x568eb25919ffe14bb17565cf1b9d13bc8a714bca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
- id: permit-body
  source: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  file: contracts/USDEToken.sol
  line: 216
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: permit-recover
  source: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  file: contracts/USDEToken.sol
  lines:
  - 242
  - 243
  has: 'require(recoveredAddress == owner, "USDE: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-precompile
  source: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, which EIP-8151 changes
  for:
  - justification
  - what
- id: ecdsa-zero
  source: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 153
  - 155
  has: if (signer == address(0))
  says: a recovery that comes back empty is treated as an invalid signature, so the permit reverts
  for:
  - what
- id: approve-body
  source: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: 'approve takes the caller as owner and sets that allowance: a direct call without a signature'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, in either compiled form
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x1d00e86748573c322f4cc41518aa0e77bd912eb4'
  fn: totalSupply()(uint256)
  is: 62330557121300139557909
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: symbol
  call: '0x1d00e86748573c322f4cc41518aa0e77bd912eb4'
  fn: symbol()(string)
  is: USDE
  says: the token's symbol is USDE
  for:
  - what
- id: name
  call: '0x1d00e86748573c322f4cc41518aa0e77bd912eb4'
  fn: name()(string)
  is: USDE Stablecoin
  says: the token's name is USDE Stablecoin
  for:
  - notes
- id: decimals
  call: '0x1d00e86748573c322f4cc41518aa0e77bd912eb4'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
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
- who: r-1d00e867, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDE: transparent upgradeable proxy of the verified USDEToken implementation 0x10963dea (the row''s
    ''account that runs the locked implementation 0x10963dea and holds the most''). permit (USDEToken.sol 216-245)
    builds the EIP-712 digest, recovers the signer with the ecrecover precompile and requires it to equal the owner
    named in the call, with no ERC-1271 selector in the 7,778-byte code; approve is the direct ungated path. A holder
    whose account takes real code loses only permit. A migration notice: PQ-19, INFORMATIONAL, liveness. Fix: tell
    holders that permit stops once their account takes real code and a direct approve call keeps working. The team
    is not named on chain or in source, so the card addresses holders and leaves project empty. Refuter agreed on
    every part; no corrections.'
- who: "reader-81"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the transparent proxy's implementation permit recovers the holder with one ecrecover-precompile call and requires it to equal the owner named in the call, both ERC-1271 selectors are absent from the deployed code, and approve is the direct ungated path."
  claims: "43d7a68d3eaf8d6b6223e0534c55494c59e51d16379c5bc4b47280efc0254e81"
related: []
---

## What happens

The USDE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is a transparent upgradeable proxy; permit and approve run in its implementation 0x10963dea0a7bae56cd4c822bd2a58dace5a88e7c. permit (contracts/USDEToken.sol, lines 216-245) builds the EIP-712 digest, recovers with ECDSAUpgradeable.recover(digest, v, r, s) and requires the recovered address to equal the permit's owner (line 243) before _approve sets the allowance. The library's tryRecover calls the ecrecover precompile (ECDSAUpgradeable.sol, line 152) and treats an empty result as an invalid signature (lines 153-155), which reverts. approve (ERC20Upgradeable.sol, lines 141-145) takes the caller as the owner and sets that allowance, with no signature. No other function in the verified source recovers a signature, and no isValidSignature selector is in the code, so a holder with real code has no signed path left but keeps approve. Under EIP-8151 the precompile returns no address for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither the final nor the legacy isValidSignature selector is in the code, and permit's source has no such branch.
- Ruled out: another signed function left out of this card: permit is the only function in the verified source that recovers a signature.
- Ruled out: an unused copy: totalSupply() at this address is 62,330,557,121,300,139,557,909 base units at the block.
- Ruled out: a rated issue beside the notice: the code has no gas amount fixed for the recovery, and permit is checked on arrival, so nothing here fails with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
