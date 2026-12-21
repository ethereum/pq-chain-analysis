---
id: anyswapv6erc20-b7250314-signed-shortcut-lost
format: 2
title: anySLEEPEE permit and transferWithPermit stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0xb7250314b8ed131dd7e07c097da42adfcd1895e5#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  line: 474
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  line: 477
  has: allowance[target][spender] = value;
  says: a valid permit sets the target's allowance for the spender
  for:
  - what
- id: twp-req
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  line: 493
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-move
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  lines:
  - 500
  - 501
  has: balanceOf[target] = balance - value;
  says: a valid transferWithPermit moves the target's tokens
  for:
  - what
- id: verify712
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  lines:
  - 513
  - 514
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  lines:
  - 523
  - 524
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  lines:
  - 432
  - 434
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  lines:
  - 533
  - 540
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  lines:
  - 375
  - 377
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: deposit-mint
  source: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  file: AnyswapV6ERC20.sol
  lines:
  - 351
  - 354
  has: IERC20(underlying).safeTransferFrom(msg.sender, address(this), amount);
  says: deposit takes the caller's underlying and mints the same amount to it
  for:
  - what
- id: symbol
  call: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  fn: symbol()(string)
  is: anySLEEPEE
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  fn: underlying()(address)
  is: '0x80CD73baDb406eA36B9a7CDeb8df06AeFa7E12d9'
  says: the token wraps 0x80cd73ba…12d9
  for:
  - what
- id: underlying-symbol
  call: '0x80cd73badb406ea36b9a7cdeb8df06aefa7e12d9'
  fn: symbol()(string)
  is: SLEEPEE
  says: the wrapped token is SLEEPEE
  for:
  - what
- id: supply
  call: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: 1,000 anySLEEPEE are outstanding at the block
  for:
  - evidence-2
  - what
  - whose
- id: holder-bal
  call: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6e95020b2ed37323633c1cb394ca396cd2020941'
  is: '1000000000000000000000'
  says: one account holds the whole supply at the block
  for:
  - evidence-2
  - what
  - whose
- id: holder-eoa
  code: '0x6e95020b2ed37323633c1cb394ca396cd2020941'
  is: empty
  says: the holder is an account without code
  for:
  - whose
- id: holder-nonce
  nonce: '0x6e95020b2ed37323633c1cb394ca396cd2020941'
  is: 152
  says: the holder has nonce 152
  for:
  - notes
- id: backing
  call: '0x80cd73badb406ea36b9a7cdeb8df06aefa7e12d9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  is: '1000000000000000000000'
  says: the token holds the 1,000 SLEEPEE that back the supply
  for:
  - what
- id: mint-tx
  tx: '0x38eacf7e5ca4cc46a00cc28d648ae1119322d7baa16db6a34e728836f7229920'
  to: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  ok: true
  says: the holder's deposit transaction to this token succeeded
  for:
  - evidence-2
  - what
- id: supply-before
  call: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  fn: totalSupply()(uint256)
  is: '0'
  at: 14709000
  says: the supply was zero just before that mint
  for:
  - notes
- id: mint-logs
  logs: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 14709001
  to: 14709001
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000006e95020b2ed37323633c1cb394ca396cd2020941'
  count: 1
  says: at block 14,709,001 the token minted 1,000 anySLEEPEE to the holder
  for:
  - evidence-2
  - what
  - whose
- id: vault
  call: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  fn: mpc()(address)
  is: '0x765277EebeCA2e31912C9946eAe1021199B39C61'
  says: the token's vault at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb7250314b8ed131dd7e07c097da42adfcd1895e5'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b7250314, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AnyswapV6ERC20 anySLEEPEE (wraps SLEEPEE 0x80cd...12d9; not upgradeable). In use as a token supply:
    1,000 anySLEEPEE held by one EOA (from its deposit at block 14,709,001), backed by 1,000 SLEEPEE held here;
    nothing priced and no calls in 90 days, but AGENTS.md does not drop a token-supply finding on that ground. permit
    and transferWithPermit accept only an ecrecover equal to the named holder, no ERC-1271; approve, transfer and
    withdraw work directly from the holder. Re-rated LOW -> INFORMATIONAL PQ-19 notice, impact liveness. Richest
    family copy 0xee97...457d left to review.rows copies. Refuter agreed with no objection.'
related: []
---

## What happens

This token wraps SLEEPEE one for one; one account deposited 1,000 SLEEPEE and holds the whole supply of 1,000 anySLEEPEE. A holder approves or moves tokens with an ECDSA signature, or by calling approve, transfer or withdraw itself. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xb7250314b8ed131dd7e07c097da42adfcd1895e5#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [A deposit](https://etherscan.io/tx/0x38eacf7e5ca4cc46a00cc28d648ae1119322d7baa16db6a34e728836f7229920) of 1,000 SLEEPEE minted the whole supply to an account that still holds it.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 462-479) and transferWithPermit (lines 481-505) hash a typed struct with the holder's nonce and require verifyEIP712 or verifyPersonalSign (lines 507-525) to pass; both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (lines 432-438), transfer (lines 533-543) and withdraw (lines 371-381) act for msg.sender with no signature, so the same acts stay open by a direct call. The token is anySLEEPEE (Sleep Future) over the SLEEPEE token 0x80cd73badb406ea36b9a7cdeb8df06aefa7e12d9; deposit(uint256) (lines 351-354) took 1,000 SLEEPEE from 0x6e95020b2ed37323633c1cb394ca396cd2020941 at block 14,709,001 and minted 1,000 anySLEEPEE to it (the supply was zero one block before); that account (no code, nonce 152) holds the whole supply at the block, and the contract holds the 1,000 SLEEPEE that back it. The code is not a proxy and cannot be upgraded; its vault (mpc) 0x765277eebeca2e31912c9946eae1021199b39c61 manages minters and the vault, not the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: verifyEIP712 and verifyPersonalSign call only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: an unused copy: the address had no call in the 90 days before the block and holds no ETH or priced token, but its whole supply of 1,000 anySLEEPEE sits with a user account, backed by 1,000 SLEEPEE held here, so the holder's signed paths still apply.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable; the vault can change minters and the vault, not the permit check.
- Ruled out: the 136 other addresses with this code: each has its own token and holders and is its own row if in use (the study's richest is 0xee9762352f63f4387af40d58291612067727457d); this card is about anySLEEPEE alone. The filed AnyswapV5ERC20 card (findings/anyswapv5erc20-a4fffc75-signed-shortcut-lost.md) places the same permit under the same pattern; its LOW rating predates the ruling that makes such notices INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
