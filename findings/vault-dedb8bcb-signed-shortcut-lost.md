---
id: vault-dedb8bcb-signed-shortcut-lost
format: 2
title: uUSDCv3 holders whose accounts take real code lose permit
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
  address: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  name: Vault
  project: unagii
  code: verified
  code_url: https://etherscan.io/address/0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4#code
  copies: 5
  family: 387b06b64b7b68a60bfa23497767ca13
  upgradeable: 'no'
  admin: '0x0a1f3a2c20a7e8e4470ffa52c01646e1ff4c759a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  is: contract
  bytes: 16763
  says: the address holds its own contract code (16,763 bytes), not a delegation
  for:
  - notes
- id: permit-fn
  selector: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined in the verified source of this address
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance, without a signature
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the share supply is 0 at the block: nobody holds shares'
  for:
  - what
- id: asset
  call: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's deposit asset is the USDC token
  for:
  - what
- id: asset-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  is: 0
  says: the vault holds none of its USDC deposit asset at the block
  for:
  - what
- id: not-paused
  call: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  fn: paused()(bool)
  is: false
  says: deposits are not paused at the block
  for:
  - what
- id: cap
  call: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000000000000
  says: the deposit cap is 1,000,000 USDC (6 decimals), set by the operator
  for:
  - notes
- id: name
  call: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  fn: name()(string)
  is: Unagii USD Coin Vault v3
  says: the share token names the Unagii team in its own name
  for:
  - project
  - what
- id: symbol
  call: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  fn: symbol()(string)
  is: uUSDCv3
  says: the share token's symbol is uUSDCv3
  for:
  - what
- id: team-src
  source: '0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4'
  file: src/Vault.sol
  line: 90
  has: '''Unagii '''
  says: the verified source hard-codes the Unagii name the vault is deployed with
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xdedb8bcb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An Unagii USD Coin vault (uUSDCv3, verified Vault) inheriting solmate''s ERC20 permit: permit
    recovers the holder''s ECDSA signature and requires it to equal the holder, while direct approve needs no signature.
    PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice: a holder loses only permit,
    and only once its own account takes real code; the vault is empty at the block (supply 0, no USDC held) with
    deposits unpaused and capped at 1,000,000 USDC, so the notice is for whoever deposits next, and the card stands
    per the owner''s file-everything rule. Fix: tell depositors that permit stops once their account takes real
    code. Author and refuter agree; no correction was needed. The row''s family counts 5 copies that no table here
    names, so the card covers this address alone; the copies go to the lead''s copies pass; the unagii project name
    rests on the verified constructor and name() only.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks in brief.md all pass and the source confirms them: permit (ERC20.sol:116-156) requires the recovered signer to be the holder; approve (line 69) needs no signature; no duplicate filed."
  claims: "b779f13ec74635d35ef6efd0e0ce9a3a60126857f741cf776d77393b3c262db4"
related: []
---

## What happens

This Unagii USDC vault issues uUSDCv3 shares; a holder approves a spender by signed permit or by a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block the supply is 0, the vault holds no USDC, and deposits are not paused.

## Evidence

- [permit](https://etherscan.io/address/0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdedb8bcba06f1fd96955f990de865cfd7d2f6cc4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) builds the EIP-712 digest and recovers the signer with ecrecover (line 130); the recovered address must equal the holder named in the call (line 154) before that holder's allowance is set (line 156). approve (line 68) sets the caller's own allowance with no signature. The Vault inherits this permit from solmate's ERC20 and overrides none of it; its own deposit (src/Vault.sol, line 220, gated only by whenNotPaused at line 585) pulls the asset with an allowance and needs no signature. permit is the only function in this address's verified source that recovers a signature. Nothing in the code asks the holder's account: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns nothing for an account with real code, so that holder's permit is refused; an account that only carries an EIP-7702 delegation still recovers. At block 26,438,999 the share supply is 0 and the vault holds no USDC: it has no holders, while deposits are open (not paused, cap 1,000,000 USDC), so the notice is for whoever deposits next.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and the source of permit (lines 116-156) has no such branch.
- Ruled out: another signed function left out of this card: the only function in this address's verified source that calls ecrecover is the inherited permit; the Vault's own functions recover none.
- Ruled out: a path closed for good: deposits are not paused at the block and the deposit cap is 1,000,000 USDC, set through setMaxDeposit, so the vault is a live, configured product with no depositors yet.
- Ruled out: a PQ-15 recheck of a signature another party holds: permit is checked in the same call that sets the allowance, so no party relies on a permit this contract verifies later.
- Ruled out: a gas issue beside the notice (PQ-14, PQ-18): permit calls the ecrecover precompile directly and forwards all its gas, no fixed gas amount is set anywhere in the source, and the study's tables hold no replay of this address.
- Ruled out: use at the block: totalSupply is 0 and the vault holds no USDC, so nobody holds shares today; the notice stands for whoever deposits next.
- Ruled out: other copies of this code: the row counts 5 addresses on it and names none of them; this card covers only this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
