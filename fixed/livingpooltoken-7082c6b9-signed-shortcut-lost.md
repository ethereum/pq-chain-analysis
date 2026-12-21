---
id: livingpooltoken-7082c6b9-signed-shortcut-lost
format: 2
title: LivingPoolToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  name: LivingPoolToken
  code: verified
  code_url: https://etherscan.io/address/0x7082c6b98937bfac108bbd1d6b16c0026904b18f#code
  copies: 2
  family: 8683a030cb9277968086273408cb7406
  upgradeable: 'no'
  admin: '0xa006bb6fcf3c2b06fa5ec21395b0fe80a4fa9d41'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: token
  source: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  file: src/LivingPoolToken.sol
  line: 12
  has: contract LivingPoolToken is ERC20, ERC20Permit, Ownable {
  says: the token is OpenZeppelin ERC20 with ERC20Permit
  for:
  - notes
- id: permit-body
  source: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 42
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 61
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: zero-reverts
  source: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is reported as an invalid signature, which recover turns into a revert
  for:
  - what
- id: approve-body
  source: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  fn: totalSupply()(uint256)
  is: 21000000000000000000000000
  says: the token has a supply of 21,000,000 tokens (18 decimals) at this address
  for:
  - what
- id: symbol
  call: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  fn: symbol()(string)
  is: LP
  says: the token's symbol is LP
  for:
  - what
- id: code
  code: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  is: contract
  says: the address holds contract code and is not a delegation
  for:
  - notes
- id: max-supply
  call: '0x7082c6b98937bfac108bbd1d6b16c0026904b18f'
  fn: MAX_SUPPLY()(uint256)
  is: 21000000000000000000000000
  says: the whole fixed supply has been minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7082c6b9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. LivingPoolToken (verified OZ5): the full supply is minted. Refuter agreed after a live redo of the
    ETH balance; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20Permit.sol:59-61), no 1271 path; direct approve (ERC20.sol:120-122) remains; no overrides in LivingPoolToken.sol"
  claims: "e6045e1203db58c9602de7286e38ba7fd4ad7912bef54db8e4a90be4a63da852"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7082c6b98937bfac108bbd1d6b16c0026904b18f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7082c6b98937bfac108bbd1d6b16c0026904b18f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

LivingPoolToken (src/LivingPoolToken.sol) is OpenZeppelin 5.5 ERC20 + ERC20Permit + Ownable with no overrides; its only own function is mintFullSupply (owner, once). permit (ERC20Permit.sol, line 42) checks the deadline, builds the EIP-712 digest with the holder's next nonce, recovers the signer with ECDSA.recover on line 59 and reverts unless it equals the holder (line 60) before _approve. ECDSA.tryRecover calls the ecrecover precompile (ECDSA.sol, line 190) and reports InvalidSignature when it returns zero, which recover turns into a revert (line 202-205). Under EIP-8151 the precompile returns nothing for an account with real code, so that holder's permit always reverts; an EIP-7702 delegated account still recovers. approve (ERC20.sol, line 120) sets the caller's own allowance with no signature, so the act stays open by a direct call. Nothing in the source calls the holder's account (no isValidSignature). The address holds plain contract code, not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: the source of permit has no such branch; the bytecode checks for both isValidSignature selectors are re-run at the block.
- Ruled out: another signed function: no function in the verified source recovers a signature except permit (through OpenZeppelin ECDSA).
- Ruled out: an approve override that changes the direct path: LivingPoolToken.sol overrides nothing; approve is OpenZeppelin ERC20's only body.
- Ruled out: the old LOW rating: a holder must move its own account to real code before anything breaks, so this is a migration notice, INFORMATIONAL.
- Ruled out: an unused token: totalSupply() equals MAX_SUPPLY() at 21,000,000 tokens, so the one-time mint ran and holders exist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
