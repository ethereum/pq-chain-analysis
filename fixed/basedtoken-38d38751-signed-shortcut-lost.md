---
id: basedtoken-38d38751-signed-shortcut-lost
format: 2
title: Test Hook holders whose accounts take real code lose permit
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
  address: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  name: BasedToken
  code: verified
  code_url: https://etherscan.io/address/0x38d38751a8cf3c219d00578119fe0d4b73613808#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc4af7042487e57e3329e4861fa6b17a81dd287a4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  file: MemeTokens/New/utils/BasedERC20.sol
  line: 78
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  file: MemeTokens/New/utils/BasedERC20.sol
  line: 94
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 120
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  file: MemeTokens/New/utils/BasedERC20.sol
  line: 95
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x38d38751a8cf3c219d00578119fe0d4b73613808'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-14"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit recovers with ECDSA at BasedERC20.sol:94 and requires signer == owner at line 95, with no ERC-1271 path. The OZ approve stays open as a direct call. All checks passed at the block."
  claims: "6e107f55c5e7037234dba7bb34be4d365f7ec280bef0f934ee639a786b7ae499"
related: []
---

## What happens

The Test Hook token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x38d38751a8cf3c219d00578119fe0d4b73613808#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x38d38751a8cf3c219d00578119fe0d4b73613808#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (MemeTokens/New/utils/BasedERC20.sol, line 78) builds its digest and recovers the signer on line 94; the recovered address must equal the holder (line 95) before the allowance is set. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 120) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
