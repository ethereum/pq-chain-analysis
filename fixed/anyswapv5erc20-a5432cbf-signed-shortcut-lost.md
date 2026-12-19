---
id: anyswapv5erc20-a5432cbf-signed-shortcut-lost
format: 2
title: anySUSHI signed approvals stop for holders whose accounts take real code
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
  address: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0xa5432cbf7097c4e3536731dec837e3fa676b38c3#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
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
  source: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  line: 477
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  file: AnyswapV5ERC20.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  line: 496
  for:
  - evidence-1
  - what
- id: verify712
  source: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  line: 517
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  file: AnyswapV5ERC20.sol
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  line: 523
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  file: AnyswapV5ERC20.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  line: 437
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  file: AnyswapV5ERC20.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  line: 542
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-direct
  source: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  file: AnyswapV5ERC20.sol
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  line: 379
  for:
  - what
- id: underlying
  call: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  fn: underlying()(address)
  is: '0x6B3595068778DD592e39A122f4f5a5cF09C90fE2'
  says: the token wraps 0x6b359506...0fe2
  for:
  - what
- id: underlying-symbol
  call: '0x6b3595068778dd592e39a122f4f5a5cf09c90fe2'
  fn: symbol()(string)
  is: SUSHI
  says: the wrapped token is SUSHI
  for:
  - what
- id: supply
  call: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  fn: totalSupply()(uint256)
  is: '8460206575920315786'
  says: 8.46 anySUSHI are outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-old
  call: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  fn: totalSupply()(uint256)
  is: '8460206575920315786'
  at: 20000000
  says: the supply was the same at block 20,000,000
  for:
  - what
- id: backing
  call: '0x6b3595068778dd592e39a122f4f5a5cf09c90fe2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  is: '34814217918295028493703'
  says: the token holds 34,814.22 SUSHI
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa5432cbf7097c4e3536731dec837e3fa676b38c3'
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
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover to equal target (AnyswapV5ERC20.sol:477,496,517,523) while approve/transfer/withdraw act unsigned; no ERC-1271; fits PQ-19."
  claims: "79ed18319b43d469e472283b622ef1586afbbcd8fe5672d860836185095b9b94"
related: []
---

## What happens

This token wraps SUSHI and holds 34,814.22 SUSHI; its 8.46 anySUSHI supply is unchanged from block 20,000,000. Holders approve or move tokens by ECDSA signature, or directly with approve, transfer or withdraw. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xa5432cbf7097c4e3536731dec837e3fa676b38c3#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0xa5432cbf7097c4e3536731dec837e3fa676b38c3#readContract) has 8.46 anySUSHI outstanding and holds 34,814.22 SUSHI.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 465-481) and transferWithPermit (484-508) require verifyEIP712 or verifyPersonalSign (lines 510-524): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (435-440), transfer (533-545) and withdraw (378-380) act for msg.sender unsigned. The token is anySUSHI over SUSHI; its vault and only minter is the contract 0x7652...9c61.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: none read; not upgradeable.
- Ruled out: holders: who holds the 8.46 anySUSHI is not read here (needs logs); the vault and the token itself hold none.
- Ruled out: same code as the card for anySCLP (0xa4fffc75...): this address differs in token, supply and backing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
