---
id: token-7fg9u-f6ba88de-signed-shortcut-lost
format: 2
title: e1 token holders whose accounts take real code lose permit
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
  address: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  name: Token_7FG9U
  code: verified
  code_url: https://etherscan.io/address/0xf6ba88de6bdeb13ad28aa06241037b63740903f9#code
  copies: 2
  family: 1752fbb88e9836a538c3b9865975337a
  admin: '0x6be6cceab976493d661ab7c19820e1003c6c4c6f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  fn: symbol()(string)
  is: e1
  says: the token's symbol is e1
  for:
  - what
- id: supply
  call: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  fn: totalSupply()(uint256)
  is: '9000000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: owner
  call: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  fn: owner()(address)
  is: '0x6be6cCEaB976493D661ab7c19820e1003C6C4C6f'
  says: the token's owner
  for:
  - notes
- id: owner-live
  nonce: '0x6be6cceab976493d661ab7c19820e1003c6c4c6f'
  min: 27
  says: the owner has sent at least 27 transactions
  for:
  - notes
- id: permit-fn
  selector: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  fn: approve(address,uint256)
  says: the contract has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  file: Token_7FG9U.sol
  line: 4845
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  file: Token_7FG9U.sol
  line: 4862
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  file: Token_7FG9U.sol
  lines:
  - 4863
  - 4865
  has: revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf6ba88de6bdeb13ad28aa06241037b63740903f9'
  file: Token_7FG9U.sol
  lines:
  - 3660
  - 3663
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f6ba88de, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token permit accepts only an ECDSA signature recovered to the holder, and approve works directly:
    INFORMATIONAL under PQ-19 (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (Token_7FG9U.sol:4862-4865), no 1271 selector in code; approve (3660) remains as the direct path"
  claims: "cc4cae25ce73813921cca2298ada91530aa4d412ff2395b316dd76758dba5b95"
related: []
---

## What happens

The e1 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf6ba88de6bdeb13ad28aa06241037b63740903f9#code) recovers the signer with ECDSA and reverts unless it is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf6ba88de6bdeb13ad28aa06241037b63740903f9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Token_7FG9U is an OpenZeppelin ERC20 with ERC20Permit, ERC20Burnable and Ownable2Step. permit (line 4845) checks the deadline, builds the EIP-712 digest with the holder's next nonce, recovers the signer with ECDSA.recover (line 4862), which calls the ecrecover precompile through Solidity with all gas, and reverts with ERC2612InvalidSigner unless the result equals the holder (line 4863); only then is the allowance set. approve (line 3660) sets the caller's own allowance. Neither isValidSignature selector is in the runtime code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers. The recovery forwards all gas, so the higher price breaks nothing by itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit's source has no such branch.
- Ruled out: another signed function: no other function of the contract recovers a signature; the owner functions (locks, vesting, bot locks) are plain onlyOwner calls.
- Ruled out: an unused address: totalSupply() is 9,000,000,000,000 tokens (18 decimals) and the owner 0x6be6ccea has sent 27 transactions; the dossier counts 8 calls to the token in the 90 days to the block.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: the owner's bot lock blocks transfers to accounts by code hash (isBotLocked); it does not touch permit or approve and does not depend on EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
