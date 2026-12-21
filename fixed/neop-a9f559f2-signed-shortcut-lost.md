---
id: neop-a9f559f2-signed-shortcut-lost
format: 2
title: Neo Pepe holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way is lost, and only by moving to real code; direct approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  name: NEOP
  code: verified
  code_url: https://etherscan.io/address/0xa9f559f2aacdc29ee168ca47f16083fdc399488a#code
  copies: 2
  family: efd419a90f1d7e50b7168071f1add8ef
  admin: '0xe47a6ce7287eb4c60c52e213c889c76fd1a99669'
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
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 64
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 161
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-recovery
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  has: 1626ba7e
  absent: true
  says: the token's code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  has: 20c13b0b
  absent: true
  says: the token's code holds no legacy isValidSignature selector
  for:
  - what
- id: symbol
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: symbol()(string)
  is: $NEOP
  says: the token's symbol is $NEOP
  for:
  - what
- id: supply
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 NEOP exist
  for:
  - what
  - whose
- id: trading-off
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: tradingEnabled()(bool)
  is: 'false'
  says: trading is not enabled at the block
  for:
  - what
- id: trading-guard
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: contracts/NeoPepe.sol
  lines:
  - 101
  - 105
  has: revert TradingNotEnabled();
  says: while trading is off, a transfer reverts unless the sender or the receiver is excluded from fees
  for:
  - notes
- id: enable
  source: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  file: contracts/NeoPepe.sol
  lines:
  - 118
  - 131
  has: function enableTrading(address _treasury) external onlyOwner {
  says: only the owner can enable trading
  for:
  - notes
- id: owner
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: owner()(address)
  is: '0xE47A6CE7287eB4C60c52e213c889C76fd1a99669'
  says: the token's owner is 0xe47a...9669
  for:
  - notes
- id: owner-code
  code: '0xe47a6ce7287eb4c60c52e213c889c76fd1a99669'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: owner-delay
  call: '0xe47a6ce7287eb4c60c52e213c889c76fd1a99669'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: the owner is a timelock with a 172,800-second minimum delay
  for:
  - notes
- id: owner-admin
  call: '0xe47a6ce7287eb4c60c52e213c889c76fd1a99669'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6cb1dbe8f1e494cca7436e54863997e1bc3b1712'
  is: 'true'
  says: the presale Safe holds the timelock's admin role
  for:
  - notes
- id: presale-excluded
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: isExcludedFromFees(address)(bool)
  args:
  - '0x6cb1dbe8f1e494cca7436e54863997e1bc3b1712'
  is: 'true'
  says: the presale Safe is excluded from fees, so it can transfer while trading is off
  for:
  - notes
- id: bal-presale
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6cb1dbe8f1e494cca7436e54863997e1bc3b1712'
  is: '450000000000000000000000000'
  says: the presale Safe 0x6cb1...1712 holds 450,000,000 NEOP
  for:
  - what
  - whose
- id: code-presale
  code: '0x6cb1dbe8f1e494cca7436e54863997e1bc3b1712'
  is: contract
  says: the presale Safe's account has code
  for:
  - what
- id: ver-presale
  call: '0x6cb1dbe8f1e494cca7436e54863997e1bc3b1712'
  fn: VERSION()(string)
  is: 1.3.0
  says: the presale account is a Safe 1.3.0
  for:
  - what
  - whose
- id: bal-liquidity
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2fcbca283f054952657ab9ff308b396b51f4d07'
  is: '100000000000000000000000000'
  says: the liquidity Safe 0xe2fc...4d07 holds 100,000,000 NEOP
  for:
  - what
  - whose
- id: code-liquidity
  code: '0xe2fcbca283f054952657ab9ff308b396b51f4d07'
  is: contract
  says: the liquidity Safe's account has code
  for:
  - what
- id: ver-liquidity
  call: '0xe2fcbca283f054952657ab9ff308b396b51f4d07'
  fn: VERSION()(string)
  is: 1.3.0
  says: the liquidity account is a Safe 1.3.0
  for:
  - what
  - whose
- id: bal-marketing
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a618d6ee35645f7254ec0a5151fc0bdad50cd0c'
  is: '250000000000000000000000000'
  says: the marketing Safe 0x3a61...cd0c holds 250,000,000 NEOP
  for:
  - what
  - whose
- id: code-marketing
  code: '0x3a618d6ee35645f7254ec0a5151fc0bdad50cd0c'
  is: contract
  says: the marketing Safe's account has code
  for:
  - what
- id: ver-marketing
  call: '0x3a618d6ee35645f7254ec0a5151fc0bdad50cd0c'
  fn: VERSION()(string)
  is: 1.3.0
  says: the marketing account is a Safe 1.3.0
  for:
  - what
  - whose
- id: bal-dev
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaab5a6b97b2f190c6de99789449e03b090a99fda'
  is: '100000000000000000000000000'
  says: the dev Safe 0xaab5...9fda holds 100,000,000 NEOP
  for:
  - what
  - whose
- id: code-dev
  code: '0xaab5a6b97b2f190c6de99789449e03b090a99fda'
  is: contract
  says: the dev Safe's account has code
  for:
  - what
- id: ver-dev
  call: '0xaab5a6b97b2f190c6de99789449e03b090a99fda'
  fn: VERSION()(string)
  is: 1.3.0
  says: the dev account is a Safe 1.3.0
  for:
  - what
  - whose
- id: bal-giveaway
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5b5ee08980f151340950e962d36565e99fb6b51c'
  is: '50000000000000000000000000'
  says: the giveaway Safe 0x5b5e...b51c holds 50,000,000 NEOP
  for:
  - what
  - whose
- id: code-giveaway
  code: '0x5b5ee08980f151340950e962d36565e99fb6b51c'
  is: contract
  says: the giveaway Safe's account has code
  for:
  - what
- id: ver-giveaway
  call: '0x5b5ee08980f151340950e962d36565e99fb6b51c'
  fn: VERSION()(string)
  is: 1.3.0
  says: the giveaway account is a Safe 1.3.0
  for:
  - what
  - whose
- id: bal-ecosystem
  call: '0xa9f559f2aacdc29ee168ca47f16083fdc399488a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa74e4749ef85b24b51c6bb530dcf5640488fceeb'
  is: '50000000000000000000000000'
  says: the ecosystem Safe 0xa74e...ceeb holds 50,000,000 NEOP
  for:
  - what
  - whose
- id: code-ecosystem
  code: '0xa74e4749ef85b24b51c6bb530dcf5640488fceeb'
  is: contract
  says: the ecosystem Safe's account has code
  for:
  - what
- id: ver-ecosystem
  call: '0xa74e4749ef85b24b51c6bb530dcf5640488fceeb'
  fn: VERSION()(string)
  is: 1.3.0
  says: the ecosystem account is a Safe 1.3.0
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
- who: r-a9f559f2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NEOP (Neo Pepe, 0xa9f559f2), OZ 5 ERC20Permit+ERC20Votes, not a proxy. permit and delegateBySig
    recover with ECDSA.recover; a zero recovery reverts; no ERC-1271 selector in the code. approve and delegate
    do the same acts directly. At block 26,438,999 tradingEnabled is false and the whole 1e9 supply sits in six
    Safe 1.3.0 accounts. The presale Safe is excluded from fees and holds the admin role of the owner, a TimelockController
    0xe47a with a 172,800 s delay. Only the owner can enable trading. Dormant. Rated INFORMATIONAL PQ-19 notice,
    whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source confirms ECDSA-only permit and delegateBySig with direct equivalents; pinned checks establish trading and holdings, and no duplicate is filed."
  claims: "93fc95d5b9a6eece81a3fe97374238cd9ee4c87ce1eb23659a07d5131fde1b43"
related: []
---

## What happens

The Neo Pepe ($NEOP) token lets a holder approve a spender and delegate votes by ECDSA signature or by direct approve and delegate calls. A holder whose account takes real code loses permit and delegateBySig; an EIP-7702 delegation keeps working. Trading is off, and six team Safes hold all NEOP.

## Evidence

- [permit](https://etherscan.io/address/0xa9f559f2aacdc29ee168ca47f16083fdc399488a#code) sets an allowance only when ECDSA recovery returns the holder; approve sets the caller's own allowance with no signature.
- [delegateBySig](https://etherscan.io/address/0xa9f559f2aacdc29ee168ca47f16083fdc399488a#code) delegates the votes of the ECDSA-recovered signer; delegate does the same for the caller with no signature.

## Reviewer notes

### Mechanism

NEOP is an OpenZeppelin 5 ERC20 with ERC20Permit and ERC20Votes, not a proxy. permit (ERC20Permit, lines 44-67) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 61) and reverts unless it equals the holder (lines 62-64) before setting the allowance (line 66). delegateBySig (Votes, lines 143-162) recovers the signer (line 154), consumes its nonce and delegates that signer's votes (line 161). Under EIP-8151 ecrecover returns zero for an account with real code; tryRecover reports a zero result as InvalidSignature (ECDSA lines 149-150) and recover reverts (line 173), so neither function accepts such a holder's signature. approve (ERC20 lines 126-129) and delegate (Votes lines 135-138) do the same acts for the caller with no signature. At block 26,438,999 tradingEnabled is false: _update (NeoPepe lines 101-105) reverts a transfer unless the sender or receiver is excluded from fees. The whole 1,000,000,000 supply sits in six Safe 1.3.0 accounts; the presale Safe is excluded from fees and holds the admin role of the owner, a timelock with a 172,800-second delay, and only the owner can enable trading (lines 118-131).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the token's code, and permit and delegateBySig recover with ECDSA only.
- Ruled out: a rated issue: the recovery forwards all gas to the precompile, and no other party holds a signature this token checks later.
- Ruled out: a closed path: permit and delegateBySig have no pause or switch; only the deadline and the per-holder nonce guard them. Trading is off, but the Safes, excluded from fees, can transfer NEOP to other accounts, and only the owner timelock can enable trading.
- Ruled out: another signed function: the NeoPepe source adds only enableTrading, setFee, setBurnCap, excludeFromFees, burn, the transfer hook and nonces, none of which recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
