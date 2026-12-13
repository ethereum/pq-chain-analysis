---
id: anyswapv6erc20-944a05c5-signed-shortcut-lost
format: 2
title: anyORBS permit and transferWithPermit stop for holders with real code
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
  address: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0#code
  copies: 137
  family: f343f39931a385ea2f8888ac184cf1d1
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  file: AnyswapV6ERC20.sol
  line: 434
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  file: AnyswapV6ERC20.sol
  line: 453
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  file: AnyswapV6ERC20.sol
  lines:
  - 473
  - 474
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  file: AnyswapV6ERC20.sol
  lines:
  - 483
  - 484
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  file: AnyswapV6ERC20.sol
  lines:
  - 392
  - 394
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  file: AnyswapV6ERC20.sol
  lines:
  - 493
  - 498
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  file: AnyswapV6ERC20.sol
  lines:
  - 335
  - 336
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: mint-src
  source: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  file: AnyswapV6ERC20.sol
  lines:
  - 234
  - 235
  has: function mint(address to, uint256 amount) external onlyAuth returns (bool) {
  says: a minter can mint tokens to any address
  for:
  - what
- id: supply
  call: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens are outstanding at the block
  for:
  - what
- id: supply-2023
  call: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  fn: totalSupply()(uint256)
  is: '0'
  at: 20000000
  says: the supply was also zero at block 20,000,000
  for:
  - what
- id: supply-2022
  call: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  fn: totalSupply()(uint256)
  is: '0'
  at: 15000000
  says: the supply was also zero at block 15,000,000
  for:
  - what
- id: vault-minter
  call: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  fn: isMinter(address)(bool)
  args:
  - '0x765277EebeCA2e31912C9946eAe1021199B39C61'
  is: 'true'
  says: the token's vault is a minter at the block
  for:
  - what
- id: no-1271
  bytecode: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:434,453,473,483) while approve/transfer/withdraw act for msg.sender; no ERC-1271 path."
  claims: "74ae787f35acb6bf695f7700eefeab76246b91e0a4a64e4bf8709c19dad45d52"
related: []
---

## What happens

This token has no supply outstanding; its vault can mint it. A holder approves or moves tokens by ECDSA signature, or by calling approve, transfer or withdraw itself. A holder whose account takes real code would lose only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x944a05c5acc46c9777aca7d8dd92b048b1b6d3e0#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (lines 422-439) and transferWithPermit (lines 441-465) hash a typed struct with the holder's nonce and require verifyEIP712 or verifyPersonalSign (lines 467-485) to pass; both call ecrecover and require a non-zero result equal to the target named in the call, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (line 392), transfer (line 493) and withdraw (line 335) act for msg.sender with no signature. The supply is zero at the block, so no holder exists yet; the vault is a minter (mint, line 234) and could create holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: verifyEIP712 and verifyPersonalSign call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: not a proxy and not upgradeable; the vault changes minters and vault, not the permit check.
- Ruled out: the 136 other addresses with this code: each has its own state; this card is about this address alone. It holds ORBS (the underlying) although no supply is outstanding; whose that is is not established.
- Ruled out: the parent card anyswapv6erc20-b7250314: a different token (anySLEEPEE) with a holder; here the supply is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
