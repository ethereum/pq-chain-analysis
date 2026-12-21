---
id: anyswapv5erc20-58c1bbb5-signed-shortcut-lost
format: 2
title: anyMYST permit and transferWithPermit stop for holders with real code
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
  address: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x58c1bbb508e96cfec1787acf6afe1c7008a5b064#code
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
  source: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  file: AnyswapV5ERC20.sol
  line: 473
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  file: AnyswapV5ERC20.sol
  line: 492
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  file: AnyswapV5ERC20.sol
  lines:
  - 512
  - 513
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  file: AnyswapV5ERC20.sol
  lines:
  - 518
  - 519
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  file: AnyswapV5ERC20.sol
  lines:
  - 431
  - 433
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  file: AnyswapV5ERC20.sol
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
  source: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  file: AnyswapV5ERC20.sol
  lines:
  - 374
  - 376
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: symbol
  call: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  fn: symbol()(string)
  is: anyMYST
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  fn: underlying()(address)
  is: '0x4Cf89ca06ad997bC732Dc876ed2A7F26a9E7f361'
  says: the token wraps 0x4cf89ca0...f361
  for:
  - what
- id: supply
  call: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  fn: totalSupply()(uint256)
  is: '0'
  says: no anyMYST is outstanding at the block
  for:
  - evidence-2
  - what
- id: supply-14m
  call: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  fn: totalSupply()(uint256)
  is: '0'
  at: 14000000
  says: no supply at block 14,000,000
  for:
  - evidence-2
- id: supply-18m
  call: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  fn: totalSupply()(uint256)
  is: '0'
  at: 18000000
  says: no supply at block 18,000,000
  for:
  - evidence-2
- id: supply-22m
  call: '0x58c1bbb508e96cfec1787acf6afe1c7008a5b064'
  fn: totalSupply()(uint256)
  is: '0'
  at: 22000000
  says: no supply at block 22,000,000
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV5ERC20.sol:473,492,512,518); approve/transfer at 431/533 stay direct; no ERC-1271 path; PQ-19 fits."
  claims: "93cb9fbbd6ab73856db84367eeb05f040ecf3fb0fc5d623bfd4857e2176bbbb2"
related: []
---

## What happens

This token wraps MYST and has no supply at the block. A holder approves or moves tokens with an ECDSA signature, or by calling approve, transfer or withdraw directly. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x58c1bbb508e96cfec1787acf6afe1c7008a5b064#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0x58c1bbb508e96cfec1787acf6afe1c7008a5b064#readContract) has no anyMYST outstanding at the block, nor at three earlier blocks.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 461-478) and transferWithPermit (480-504) require verifyEIP712 or verifyPersonalSign (506-520): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target with real code; an EIP-7702 delegation still recovers. approve (431), transfer (533) and withdraw (374) act for msg.sender unsigned. The token is anyMYST (Mysterium) over MYST 0x4cf89ca0...f361; the vault 0x765277ee...9c61 is its mpc and only listed minter. This address has no supply: dormant, but a minter can mint again.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: none; not upgradeable.
- Ruled out: the parent card's holder facts (a Safe holding the supply of anySCLP) do not apply: this token has no supply; the code hash differs from the parent's (the underlying token is baked into the code) while the signed paths are at the same source lines.
- Ruled out: MYST held by the token (underlying balanceOf) is not claimable through withdraw while no anyMYST exists; whose it is is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
