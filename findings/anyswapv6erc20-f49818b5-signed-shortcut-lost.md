---
id: anyswapv6erc20-f49818b5-signed-shortcut-lost
format: 2
title: anyalUSD permit stops for holders whose accounts take real code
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
  address: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01#code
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
  source: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  file: AnyswapV6ERC20.sol
  line: 462
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  file: AnyswapV6ERC20.sol
  line: 481
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  file: AnyswapV6ERC20.sol
  lines:
  - 501
  - 502
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  file: AnyswapV6ERC20.sol
  lines:
  - 511
  - 512
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  file: AnyswapV6ERC20.sol
  lines:
  - 420
  - 422
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  file: AnyswapV6ERC20.sol
  lines:
  - 521
  - 526
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  file: AnyswapV6ERC20.sol
  lines:
  - 262
  - 263
  has: function mint(address to, uint256 amount) external onlyAuth returns (bool) {
  says: an authorised minter can mint new supply
  for:
  - what
- id: underlying
  call: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  fn: underlying()(address)
  is: '0xBC6DA0FE9aD5f3b0d58160288917AA56653660E9'
  says: the token wraps alUSD
  for:
  - what
- id: supply
  call: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anyalUSD is outstanding at the block
  for:
  - what
- id: supply-early
  call: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  fn: totalSupply()(uint256)
  is: '0'
  at: 22000000
  says: the supply was already zero at block 22,000,000
  for:
  - notes
- id: no-1271
  bytecode: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01'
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
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV6ERC20.sol:462,481,501-502); approve/transfer stay direct; no ERC-1271; matches PQ-19."
  claims: "bba1b0a13ef29d95a621975c5387d25d7a018c69fcccf216c4ea02e02b25b834"
related: []
---

## What happens

This token wraps alUSD one for one; none of it is outstanding at the block, and minters can create more. A holder approves or moves tokens by signature or by calling approve or transfer itself. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xf49818b5d7de5b0dbfccb3ddcd14e1f0aa1a6f01#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (AnyswapV6ERC20.sol lines 450-467) and transferWithPermit (469-493) hash a typed struct with the target's nonce and require verifyEIP712 or verifyPersonalSign (495-513) to pass. Both call ecrecover and require a non-zero result equal to the target, then set the allowance or move the target's balance. Under EIP-8151 ecrecover returns nothing for a target whose account has real code, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. approve (420-426) and transfer (521-530) act for msg.sender with no signature, so the same acts stay open by a direct call. At the block the token has no supply (it was already zero at block 22,000,000), so no holder is affected today; a minter (mint, line 262) could create supply again. This address differs from the parent card's token: it wraps alUSD and holds no anyalUSD supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: verifyEIP712 and verifyPersonalSign call only ecrecover, and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable.
- Ruled out: the other addresses with this code: each has its own token and holders; this card is about anyalUSD alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
