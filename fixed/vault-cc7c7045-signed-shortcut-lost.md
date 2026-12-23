---
id: vault-cc7c7045-signed-shortcut-lost
format: 2
title: Unagii uUSDCv3 holders whose accounts take real code lose permit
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
  address: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  name: Vault
  project: unagii
  code: verified
  code_url: https://etherscan.io/address/0xcc7c704514198e379884b0ccf1a604219cc1c03c#code
  copies: 3
  family: 0f0cede849c698f5e2e1e2ca77e93acb
  upgradeable: 'no'
  admin: '0x0a1f3a2c20a7e8e4470ffa52c01646e1ff4c759a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  is: contract
  bytes: 16352
  says: the address holds its own contract code (16,352 bytes), not a delegation
  for:
  - notes
- id: permit-fn
  selector: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined in the verified source of this address
  for:
  - evidence-1
- id: recover
  source: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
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
  source: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance, without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: rejects
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 9999999999
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature does not match the named owner reverts at the block
  for:
  - what
- id: not-paused
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: paused()(bool)
  is: false
  says: deposits are not paused at the block
  for:
  - notes
- id: cap
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the deposit cap is unset (the maximum uint256)
  for:
  - notes
- id: queue
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: queue()(address[])
  is:
  - '0xd309ecfecffa7abd83a6c34483ac474bf04e5ff8'
  says: the strategy queue holds this one strategy
  for:
  - notes
- id: name
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: name()(string)
  is: Unagii USD Coin Vault v3
  says: the share token names the Unagii team in its own name
  for:
  - project
  - what
- id: symbol
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: symbol()(string)
  is: uUSDCv3
  says: the share token's symbol is uUSDCv3
  for:
  - what
- id: asset
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's deposit asset is the USDC token
  for:
  - what
- id: team-src
  source: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  file: src/Vault.sol
  line: 88
  has: '''Unagii '''
  says: the verified source hard-codes the Unagii name the vault is deployed with
  for:
  - project
- id: supply
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: totalSupply()(uint256)
  is: 157377344
  says: '157,377,344 shares exist at the block: the vault has holders'
  for:
  - evidence-3
  - what
  - whose
- id: backing
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: convertToAssets(uint256)(uint256)
  args:
  - 157377344
  is: 157755736
  says: the outstanding shares convert to 157,755,736 USDC units
  for:
  - evidence-3
  - what
- id: asset-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  is: 0
  says: the vault holds none of its USDC deposit asset at the block
  for:
  - evidence-3
- id: strat-debt
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: strategies(address)(bool,uint256,uint256)
  args:
  - '0xd309ecfecffa7abd83a6c34483ac474bf04e5ff8'
  is:
  - true
  - 157755734
  - 100
  says: the strategy is added and owes 157,755,734 USDC units, the shares' backing
  for:
  - evidence-3
  - what
- id: strategy-total
  call: '0xd309ecfecffa7abd83a6c34483ac474bf04e5ff8'
  fn: totalAssets()(uint256)
  is: 157762809
  says: the strategy still values its position at 157,762,809 USDC units
  for:
  - evidence-3
- id: lastreport
  call: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  fn: lastReport()(uint256)
  is: 1669334411
  says: the last keeper report timestamp is 25 November 2022 (1,669,334,411)
  for:
  - what
- id: deposit-body
  source: '0xcc7c704514198e379884b0ccf1a604219cc1c03c'
  file: src/Vault.sol
  line: 440
  has: asset.safeTransferFrom(msg.sender, address(this), _assets);
  says: a deposit pulls the depositor's own USDC and mints shares for it
  for:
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
- who: r-cc7c7045, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unagii-style uUSDCv3 vault: Solmate permit recovers the holder beside a direct approve; unlike its
    empty sibling 0xdedb8bcb (already filed), this vault has holders — 157,377,344 shares backed 1:1.02 and recorded
    entirely as debt of its one Stargate LP strategy, which values the position above the debt; the vault itself
    holds no USDC and keepers last reported in November 2022. PQ-19 migration notice, INFORMATIONAL, confirmed,
    no open questions (project name rests on name() and the verified constructor, as the sibling card states). Refuter
    agreed (13 checks: live permit reverts INVALID_SIGNER, no ERC-1271, both EIP-1967 slots zero, supply/debt arithmetic
    re-read).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "7b49a1d7b9609f726c9000fff77e3f75c58d981d1b484fd294a8c106a39c2011"
related: []
---

## What happens

This Unagii USDC vault lets a holder approve a spender by permit or a direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its 157.4 outstanding shares convert to 157.8 USDC lent to its strategy; keepers last reported on 25 November 2022.

## Evidence

- [permit](https://etherscan.io/address/0xcc7c704514198e379884b0ccf1a604219cc1c03c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xcc7c704514198e379884b0ccf1a604219cc1c03c#code) sets the caller's own allowance without a signature.
- At this block [the vault](https://etherscan.io/address/0xcc7c704514198e379884b0ccf1a604219cc1c03c) holds no USDC: its 157.4 shares convert to 157.8 USDC recorded as its strategy's debt, which the strategy's position still covers.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) builds the EIP-712 digest and recovers the signer with ecrecover (line 130); the recovered address must equal the holder named in the call (line 154) before that holder's allowance is set (line 156). approve (line 69) sets the caller's own allowance with no signature. The Vault inherits this permit from solmate's ERC20 and overrides none of it; its deposit, mint, withdraw and redeem functions (src/Vault.sol) move shares and the USDC asset with no signature, and permit is the only recovery in this address's verified source. Nothing in the code asks the holder's account: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns nothing for an account with real code, so that holder's permit reverts with INVALID_SIGNER; an account that only carries an EIP-7702 delegation still recovers. At block 26,438,999 the vault owes its holders 157,377,344 shares (six decimals), which convert to 157,755,736 USDC units recorded as the debt of its one strategy (0xd309ecfecffa7abd83a6c34483ac474bf04e5ff8, a UsdcStrategyStargate staking LP tokens in Stargate); the strategy values that position at 157,762,809 units, and the vault itself holds no USDC. Keepers last reported on 25 November 2022 (lastReport 1,669,334,411); deposits are not paused and the deposit cap is unset, so the vault is live and its holders can deposit, redeem, transfer and approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and the source of permit (lines 116-156) has no such branch.
- Ruled out: another signed function left out of this card: the only function in this address's verified source that calls ecrecover is the inherited permit; the Vault's own functions recover none.
- Ruled out: a recheck of a signature another party holds first: permit is checked in the same call that sets the allowance, so no party relies on a permit this contract verifies later.
- Ruled out: a gas issue beside the notice: permit calls the ecrecover precompile the way Solidity compiles the builtin, forwarding all its gas; no fixed gas amount is set in the source, and no replay of this address exists in the dossier's tables.
- Ruled out: a path closed for good: deposits are not paused at the block and the deposit cap is unset, so the vault is a live product; its holders' shares and the strategy's position remain, and the signed path is open.
- Ruled out: a copy not in use: the share supply is 157,377,344 at the block and the shares convert to 157,755,736 USDC units, so holders exist here; the row counts 3 addresses on this code and names none, and this card covers only this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
