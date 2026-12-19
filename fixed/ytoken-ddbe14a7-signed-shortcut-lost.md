---
id: ytoken-ddbe14a7-signed-shortcut-lost
format: 2
title: yUSDC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddbe14a7cd032e58368cf9db59b89d0ba8663703'
  name: YToken
  code: verified
  code_url: https://etherscan.io/address/0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1#code
  proxy_of: '0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd7b1c5afc105e0e70f78b66cdfe977aef80540ba'
value:
  usd: 72
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell yUSDC holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xddbe14a7cd032e58368cf9db59b89d0ba8663703'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  says: the proxy runs the YToken code at 0x017c7f16
  for:
  - what
- id: name
  call: '0xddbe14a7cd032e58368cf9db59b89d0ba8663703'
  fn: name()(string)
  is: YLDR Interest bearing USDC
  says: the proxy is YLDR's yUSDC token
  for:
  - what
- id: supply
  call: '0xddbe14a7cd032e58368cf9db59b89d0ba8663703'
  fn: totalSupply()(uint256)
  is: '473464986'
  says: holders hold yUSDC at this address
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xddbe14a7cd032e58368cf9db59b89d0ba8663703'
  is: '71975210'
  says: the proxy holds 71.975210 USDC
  for:
  - notes
- id: permit-guards
  source: '0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  file: src/protocol/tokenization/YToken.sol
  lines:
  - 141
  - 159
  has: require(block.timestamp <= deadline, Errors.INVALID_EXPIRATION);
  says: permit checks the deadline, the zero owner and the nonce, then sets the allowance
  for:
  - what
- id: recover
  source: '0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  file: src/protocol/tokenization/YToken.sol
  line: 156
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  file: src/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 134
  - 137
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve
  for:
  - evidence-2
  - justification
- id: mint-body
  source: '0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  file: src/protocol/tokenization/YToken.sol
  lines:
  - 66
  - 73
  has: return _mintScaled(caller, onBehalfOf, amount, index);
  says: yUSDC is minted by the pool to depositors
  for:
  - whose
- id: no-1271
  bytecode: '0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ddbe14a7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: YLDR yUSDC proxy (verified YToken): permit (line 156) accepts only the owner''s ECDSA signature,
    no ERC-1271; direct approve (IncentivizedERC20.sol 134-137) stays open; nothing closes permit. Live: 71.98 USDC
    of users'' money, supply 473.46. Copy in use of the removed implementation 0x017c7f16; the other five proxies
    are in ruled_out (ywstETH 0x2be2140b holds 0.0224 wstETH, possibly a little more in USD; every copy gets this
    family''s card). PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: YLDR yUSDC proxy (verified YToken): permit (line 156) accepts only the owner's ECDSA signature, no ERC-1271; direct approve (IncentivizedERC20.sol 134-137) stays open; nothing closes permit. Live: ..."
  claims: "96ec520c56b8688e77a2f51dc74035ced65c506bd642a64354d924b0ee18103e"
related: []
---

## What happens

YLDR's yUSDC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x017c7f16e21a7c801377a8383fe20f7a7f97f6d1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to YToken 0x017c7f16 (EIP-1967 slot). permit (YToken.sol, lines 141-159) requires owner != 0 and block.timestamp <= deadline, builds the EIP-712 digest with the owner's nonce, requires ecrecover(digest) == owner (line 156), bumps the nonce and calls _approve. These are the only guards: no pause flag, window or cap applies to permit, so the path is open at the block. approve (IncentivizedERC20.sol, lines 134-137) is the only approve and _approve (lines 197-200) the only _approve in the source, and YToken overrides neither, so they are the ones that run. Nothing calls isValidSignature (neither selector is in the implementation's code). Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Balances are minted only by the pool on behalf of depositors (mint, onlyPool, lines 66-73).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code and permit has no such branch (lines 141-159).
- Ruled out: a closed or dormant path: permit checks only the zero owner, the deadline and the nonce (lines 145-157); nothing pauses it.
- Ruled out: another signed function: ecrecover appears only in permit (line 156) in the verified source.
- Ruled out: an unused copy: name() is YLDR Interest bearing USDC, totalSupply() is 473,464,986 base units and the proxy holds 71,975,210 base units of USDC at the block.
- Ruled out: other copies of this YToken code, each an EIP-1967 proxy whose implementation slot is 0x017c7f16 at the block: yUSDT 0x6a03202ca61f6a756c97f23eddfbf93d69d7baa1 (holds 70,466 base units of USDT), yWETH 0xb2de9be4b2ac812b69974521fb6a0f983aade16e (no WETH), ywstETH 0x2be2140b3692b150aba5969dad174c7af35714f4 (0.022432 wstETH), ycbETH 0xec2e11a95fb96783ccbbae27a04219738dcde36b (0.010881 cbETH) and yrETH 0xbab39ac382396c6763db5047f0b41175feae65ef (0.009108 rETH); the implementation itself was never initialized.
- Ruled out: a project slug: the source names YLDR only in a contract title, not an author or copyright line, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
