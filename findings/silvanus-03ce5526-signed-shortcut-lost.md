---
id: silvanus-03ce5526-signed-shortcut-lost
format: 2
title: SVN holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way is lost, and only by moving to real code; direct approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03ce5526f52b45af8febef98db229d65f097d4dd'
  name: Silvanus
  code: verified
  code_url: https://etherscan.io/address/0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522#code
  proxy_of: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  copies: 12
  family: d511676a593b8e03ace6af997469276d
  upgradeable: 'yes'
  admin: '0x0b5059636cec2fc2148a78e2e93bf135edfb02ad'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 69
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 184
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 161
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-recovery
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: symbol
  call: '0x03ce5526f52b45af8febef98db229d65f097d4dd'
  fn: symbol()(string)
  is: SVN
  says: the token's symbol is SVN
  for:
  - what
- id: supply
  call: '0x03ce5526f52b45af8febef98db229d65f097d4dd'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 SVN exist
  for:
  - what
  - whose
- id: owner
  call: '0x03ce5526f52b45af8febef98db229d65f097d4dd'
  fn: owner()(address)
  is: '0x0B5059636CeC2Fc2148a78e2E93bF135eDfb02Ad'
  says: the token's owner is 0x0b50...02ad
  for:
  - what
  - whose
- id: owner-code
  code: '0x0b5059636cec2fc2148a78e2e93bf135edfb02ad'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: bal-owner
  call: '0x03ce5526f52b45af8febef98db229d65f097d4dd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b5059636cec2fc2148a78e2e93bf135edfb02ad'
  is: '100000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-03ce5526, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Silvanus (SVN) proxy 0x03ce5526 runs implementation 0xf01b2d93 (OZ upgradeable ERC20 with permit
    and votes, UUPS, onlyOwner upgrade). permit recovers the signer with ECDSA and requires it to equal the holder;
    delegateBySig delegates the votes of the recovered signer. Neither asks the account through ERC-1271, so a holder
    whose account takes real code loses both signed paths. Direct approve and delegate do the same acts with no
    signature. Live at block 26438999: no pause; only the deadline and nonce guard the paths. totalSupply 1e26 (100M
    SVN), all held by owner 0x0b50...02ad, an account without code; pendingOwner unset, burnRate 0. Rated INFORMATIONAL,
    PQ-19 signed-shortcut-lost, whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks support live ECDSA permit/delegateBySig paths, surviving direct calls, and the owner's full SVN balance; PQ-19 fits and no duplicate exists."
  claims: "fc5561305877922fbac6136b191ebf2c85dd468978d5790605e3e506dbb81272"
related: []
---

## What happens

The Silvanus (SVN) token lets a holder approve a spender and delegate votes by ECDSA signature or by direct approve and delegate calls. A holder whose account takes real code loses permit and delegateBySig; an EIP-7702 delegation keeps working. Its owner's account, without code, holds all SVN.

## Evidence

- [permit](https://etherscan.io/address/0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522#code) sets an allowance only when ECDSA recovery returns the holder; approve sets the caller's own allowance with no signature.
- [delegateBySig](https://etherscan.io/address/0xf01b2d93d4e32bc0acfaf5e3a3d20bb07e4d9522#code) delegates the votes of the ECDSA-recovered signer; delegate does the same for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs Silvanus, an OpenZeppelin upgradeable ERC20 with permit and votes. permit (ERC20PermitUpgradeable, lines 49-72) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals the holder (lines 67-69) before setting the allowance. delegateBySig (VotesUpgradeable, lines 166-185) recovers the signer (line 177), consumes its nonce and delegates that signer's votes (line 184). Under EIP-8151 ecrecover returns zero for an account with real code; tryRecover reports a zero result as InvalidSignature (ECDSA lines 148-151) and recover reverts with ECDSAInvalidSignature (line 173), so neither function accepts such a holder's signature. Neither isValidSignature selector is in the implementation's code. approve (ERC20Upgradeable, lines 149-153) and delegate (VotesUpgradeable, lines 158-161) do the same acts for the caller with no signature. Neither signed function has a guard beyond the deadline and nonce. At the block totalSupply is 100,000,000 SVN, all held by the owner 0x0b50...02ad, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit and delegateBySig recover with ECDSA only.
- Ruled out: a rated issue: the recovery forwards all gas to the precompile, and no other party holds a signature this token checks later.
- Ruled out: an unused implementation: this address is the initialized proxy; its owner is set and its supply is minted.
- Ruled out: a closed path: permit and delegateBySig have no pause or switch; only the deadline and the per-holder nonce guard them.
- Ruled out: another signed function: the Silvanus source adds only setGrantWallet, setBurnRate, the transfer hook, nonces and the upgrade check, none of which recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
