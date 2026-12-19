---
id: staticatokenlm-03bf3b40-signed-shortcut-lost
format: 2
title: saUSDC holders that move to real code lose signed permits and meta-calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; approve, deposit and withdraw by direct call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  name: StaticATokenLM
  code: verified
  code_url: https://etherscan.io/address/0x03bf3b408045e4268afae9e2d1513b8132c8a8c1#code
  copies: 21
  family: 798d71b412a99113959b0cc9347fadd4
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to use approve, deposit and withdraw directly, not signatures.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  file: contracts/plugins/aave/StaticATokenLM.sol
  line: 155
  has: require(owner == ecrecover(digest, v, r, s), StaticATokenErrors.INVALID_SIGNATURE);
  says: permit accepts only an ECDSA signature recovering to the owner
  for:
  - evidence-1
  - justification
  - what
- id: metadeposit-ecdsa
  source: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  file: contracts/plugins/aave/StaticATokenLM.sol
  line: 193
  has: depositor == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s),
  says: metaDeposit accepts only an ECDSA signature recovering to the depositor
  for:
  - evidence-1
  - what
- id: metawithdraw-ecdsa
  source: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  file: contracts/plugins/aave/StaticATokenLM.sol
  line: 234
  has: owner == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s),
  says: metaWithdraw accepts only an ECDSA signature recovering to the owner
  for:
  - evidence-1
  - what
- id: approve
  source: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  file: contracts/plugins/aave/ERC20.sol
  lines:
  - 142
  - 143
  has: _approve(_msgSender(), spender, amount);
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-direct
  source: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  file: contracts/plugins/aave/StaticATokenLM.sol
  line: 111
  has: return _deposit(msg.sender, recipient, amount, referralCode, fromUnderlying);
  says: deposit acts for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-direct
  source: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  file: contracts/plugins/aave/StaticATokenLM.sol
  line: 120
  has: return _withdraw(msg.sender, recipient, amount, 0, toUnderlying);
  says: withdraw acts for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-pull
  source: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  file: contracts/plugins/aave/StaticATokenLM.sol
  line: 301
  has: ATOKEN.safeTransferFrom(depositor, address(this), amount);
  says: deposits pull the depositor's own aTokens
  for:
  - whose
- id: deposit-mint
  source: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  file: contracts/plugins/aave/StaticATokenLM.sol
  line: 305
  has: _mint(recipient, amountToMint);
  says: each deposit mints shares to the user it is for, so the holdings are users'
  for:
  - whose
- id: atoken
  call: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  fn: ATOKEN()(address)
  is: '0xBcca60bB61934080951369a648Fb03DF4F96263C'
  says: the wrapped token is Aave v2 aUSDC
  for:
  - what
- id: supply
  call: '0x03bf3b408045e4268afae9e2d1513b8132c8a8c1'
  fn: totalSupply()(uint256)
  is: '0'
  says: no wrapper shares exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03bf3b40, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StaticATokenLM (saUSDC over Aave v2 aUSDC): permit, metaDeposit and metaWithdraw accept only
    ECDSA (lines 155, 193, 234), no ERC-1271 path; approve, deposit and withdraw act for the caller directly. Supply
    0 at the block. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed
    by the deposit code. Refuter agreed. 20 copies, each its own row.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "871af49cbac5f1880cef9b697a974d87da761040b56b3ab001176f44dad7348d"
related: []
---

## What happens

This wrapper of Aave's aUSDC accepts ECDSA-signed permits, deposits and withdrawals. An account that moves to real code can no longer sign them, but can still call approve, deposit and withdraw itself. No saUSDC is in circulation at the block.

## Evidence

- [permit, metaDeposit and metaWithdraw](https://etherscan.io/address/0x03bf3b408045e4268afae9e2d1513b8132c8a8c1#code) require the named owner to equal the ECDSA-recovered address; no ERC-1271 path.
- [approve, deposit and withdraw](https://etherscan.io/address/0x03bf3b408045e4268afae9e2d1513b8132c8a8c1#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 133-158), metaDeposit (161-198) and metaWithdraw (201-239) build an EIP-712 digest and require owner/depositor == ecrecover(digest, v, r, s); there is no ERC-1271 call. Under EIP-8151 ecrecover returns nothing for an account with real code, so those three functions revert for it; an EIP-7702 delegation still recovers. The same acts are open by direct call: ERC20.approve (line 143) approves for msg.sender, deposit (line 111) and withdraw/withdrawDynamicAmount (lines 120, 129) act for msg.sender. _deposit pulls the depositor's USDC or aUSDC (lines 298, 301) and mints wrapper shares to the recipient (line 305), so what it holds belongs to its holders. The contract has no owner, no proxy and no upgrade function in its source. At block 26,438,999 totalSupply is 0 and it holds no aUSDC, USDC or stkAAVE.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 path: none in the source; the three signed functions compare with ecrecover only (lines 155, 193, 234).
- Ruled out: a rated issue: nothing fails with nobody migrating; ecrecover is called through Solidity with all gas, and no other party holds a signature checked later.
- Ruled out: the 20 other addresses running this code: each is its own row; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
