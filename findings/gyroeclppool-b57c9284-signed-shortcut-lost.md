---
id: gyroeclppool-b57c9284-signed-shortcut-lost
format: 2
title: WETH-EIGEN pool token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  name: GyroECLPPool
  code: verified
  code_url: https://etherscan.io/address/0xb57c9284c615e4d3e3a26f418ab32836dce0133f#code
  copies: 1535
  family: 3633b56a8fc5b63623d04acea6f27ba0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  line: 127
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  line: 145
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 146
  - 150
  has: if (signer != owner) {
  says: the recovered address must equal the holder before the vault sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 94
  - 97
  has: _vault.approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  fn: totalSupply()(uint256)
  is: '200185503085968160'
  says: 'the pool token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  fn: symbol()(string)
  is: WETH-EIGEN
  says: the pool token's symbol is WETH-EIGEN
  for:
  - what
- id: vault
  call: '0xb57c9284c615e4d3e3a26f418ab32836dce0133f'
  fn: getVault()(address)
  is: '0xbA1333333333a1BA1108E8412f11850A5C319bA9'
  says: balances and allowances are kept by this Balancer vault
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b57c9284, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GyroECLPPool WETH-EIGEN (verified, rewritten from source after the first card was written from
    bytecode): permit inherits BalancerPoolToken''s ECDSA-only check (lines 145-148) with no ERC-1271 selector;
    approve stays open. A PQ-19 migration notice, INFORMATIONAL (was LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (BalancerPoolToken.sol:145-150), no 1271 selector; approve (lines 94-97) remains direct; supply nonzero"
  claims: "e53b6b15b00929715f53df418db0425b89e76d87e7f4fe0925503b9282119117"
related: []
---

## What happens

The WETH-EIGEN Balancer pool token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb57c9284c615e4d3e3a26f418ab32836dce0133f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb57c9284c615e4d3e3a26f418ab32836dce0133f#code) sets the caller's own allowance in the Balancer vault without a signature.

## Reviewer notes

### Mechanism

permit (@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol, lines 127-151) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 145), reverts unless the recovered address equals the holder (lines 146-148), then has the vault set the allowance (line 150). approve (lines 94-98) has the vault set the caller's own allowance with msg.sender as owner (line 96). Balances and allowances live in the Balancer V3 vault returned by getVault(). Neither isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Nothing is locked: transfer, transferFrom and approve need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,535 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code, and permit (lines 127-151) has no such branch.
- Ruled out: another signed function: no function in the pool's source recovers a signature except permit; incrementNonce only burns the caller's nonce.
- Ruled out: an unused address: totalSupply() at this address is 200,185,503,085,968,160 base units, and its symbol is WETH-EIGEN.
- Ruled out: a rated issue: the recovery uses ECDSA.recover with all gas forwarded, and the dossier lists no replay of this code family that fails under EIP-8151.
- Ruled out: copies: 1,535 addresses run this code family; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
