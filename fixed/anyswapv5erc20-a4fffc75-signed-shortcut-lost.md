---
id: anyswapv5erc20-a4fffc75-signed-shortcut-lost
format: 2
title: anySCLP permit and transferWithPermit stop for holders with real code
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
  address: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0xa4fffc757e8c4f24e7b209c033c123d20983ad40#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
  upgradeable: 'no'
  admin: '0x765277eebeca2e31912c9946eae1021199b39c61'
value:
  usd: 109
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  file: AnyswapV5ERC20.sol
  line: 473
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  file: AnyswapV5ERC20.sol
  line: 476
  has: allowance[target][spender] = value;
  says: a valid permit sets the target's allowance for the spender
  for:
  - what
- id: twp-req
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  file: AnyswapV5ERC20.sol
  line: 492
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-move
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  file: AnyswapV5ERC20.sol
  lines:
  - 499
  - 500
  has: balanceOf[target] = balance - value;
  says: a valid transferWithPermit moves the target's tokens
  for:
  - what
- id: verify712
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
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
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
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
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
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
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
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
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  file: AnyswapV5ERC20.sol
  lines:
  - 374
  - 376
  has: return _withdraw(msg.sender, amount, msg.sender);
  says: withdraw burns the caller's tokens and returns the underlying with no signature
  for:
  - what
- id: deposit-mint
  source: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  file: AnyswapV5ERC20.sol
  lines:
  - 350
  - 353
  has: IERC20(underlying).safeTransferFrom(msg.sender, address(this), amount);
  says: deposit takes the caller's underlying and mints the same amount to it
  for:
  - what
- id: symbol
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: symbol()(string)
  is: anySCLP
  says: the token's symbol at the block
  for:
  - what
- id: underlying
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: underlying()(address)
  is: '0x3F6D1649A1366b0E82173D33e365953f9F1Cc84C'
  says: the token wraps 0x3f6d1649...c84c
  for:
  - what
- id: underlying-symbol
  call: '0x3f6d1649a1366b0e82173d33e365953f9f1cc84c'
  fn: symbol()(string)
  is: SCLP
  says: the wrapped token is SCLP
  for:
  - what
- id: supply
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 1,000,000 anySCLP are outstanding at the block
  for:
  - evidence-2
  - what
- id: self-bal
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  is: '0'
  says: the token holds none of its own supply
  for:
  - evidence-2
  - what
- id: vault-bal
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: balanceOf(address)(uint256)
  args:
  - '0x765277eebeca2e31912c9946eae1021199b39c61'
  is: '0'
  says: the vault holds none of the supply
  for:
  - evidence-2
- id: backing
  call: '0x3f6d1649a1366b0e82173d33e365953f9f1cc84c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  is: '139837992733824226013118'
  says: the token holds 139,837.99 SCLP, which holders can withdraw
  for:
  - evidence-2
  - what
- id: vault
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: mpc()(address)
  is: '0x765277EebeCA2e31912C9946eAe1021199B39C61'
  says: the token's vault at the block
  for:
  - notes
- id: minters
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: minters(uint256)(address)
  args:
  - 0
  is: '0x765277EebeCA2e31912C9946eAe1021199B39C61'
  says: the first listed minter is the vault
  for:
  - notes
- id: minters-end
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: minters(uint256)(address)
  args:
  - 1
  reverts: true
  says: no second minter is listed
  for:
  - notes
- id: vault-code
  code: '0x765277eebeca2e31912c9946eae1021199b39c61'
  is: contract
  says: the vault is a contract
  for:
  - notes
- id: no-1271
  bytecode: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: supply-before
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: totalSupply()(uint256)
  is: '0'
  at: 13980524
  says: no supply before the Safe's deposit
  for:
  - notes
- id: safe-mint
  logs: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 13980525
  to: 13980525
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000009385a56ef0121a72ee10a3523ebc5fccba57674'
  count: 1
  says: at block 13,980,525 the token minted the 1,000,000 anySCLP to the Safe
  for:
  - what
  - whose
- id: safe-bal
  call: '0xa4fffc757e8c4f24e7b209c033c123d20983ad40'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09385a56ef0121a72ee10a3523ebc5fccba57674'
  is: '1000000000000000000000000'
  says: the Safe holds the whole supply at the block
  for:
  - evidence-2
  - what
  - whose
- id: safe-code
  code: '0x09385a56ef0121a72ee10a3523ebc5fccba57674'
  is: contract
  bytes: 170
  says: the sole holder already has real code (a Safe proxy)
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
- who: r-a4fffc75, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: not users but operator. The whole 1,000,000 anySCLP supply is held by one account, 0x09385a56ef0121a72ee10a3523ebc5fccba57674,
    a 2-of-4 Safe that is owner() of the SCLP token and deposited 1,000,000 SCLP at block 13,980,525. The 278 mints
    cited are router bridge-ins burned in the same transaction (e.g. block 20,337,481). The $109 is ETH and LINK
    stuck in the token, nobody''s funds.; what-1 / what-3 / evidence-2: name the holder, as the anySLEEPEE card
    does: the sole holder already has real (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AnyswapV5ERC20 anySCLP (wraps SCLP; not upgradeable; vault 0x7652...9c61). permit and transferWithPermit
    accept only an ecrecover equal to the named holder, no ERC-1271; approve, transfer and withdraw work directly.
    Re-rated LOW -> INFORMATIONAL PQ-19 notice, impact liveness, whose operator: the whole 1,000,000 supply was
    minted by the deposit of the SCLP owner''s 2-of-4 Safe 0x0938...7674 at block 13,980,525 and is held by it;
    it already has code; the notice applies to a future key holder. Reader corrections: (1) after the refuter, the
    reader''s mistaken ''users'' answer (the 278 mints are router bridge-ins minted and burned at once) was replaced
    by operator and the Safe named as sole holder; (2) after PR #124''s verifier, the author''s mechanism sentence
    ''most of the supply was minted by the minter, not by deposit'' was replaced by ''the whole supply was minted
    to the Safe by its deposit at block 13,980,525''. Resubmitted ACCEPTED.'
related: []
---

## What happens

This token wraps SCLP; one Safe that deposited SCLP holds its whole 1,000,000 supply, and it holds 139,837.99 SCLP. A holder approves or moves tokens with an ECDSA signature, or by calling approve, transfer or withdraw directly. A holder whose account takes real code loses only the signed paths.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xa4fffc757e8c4f24e7b209c033c123d20983ad40#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.
- [The token](https://etherscan.io/address/0xa4fffc757e8c4f24e7b209c033c123d20983ad40#readContract) has 1,000,000 anySCLP outstanding, all held by a Safe that already has code, and holds 139,837.99 SCLP.

## Reviewer notes

### Mechanism

permit (AnyswapV5ERC20.sol lines 461-478) and transferWithPermit (lines 480-504) require verifyEIP712 or verifyPersonalSign (lines 506-520): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (431-437), transfer (533-543) and withdraw (370-380, burns the caller's anySCLP and pays SCLP) act for msg.sender unsigned. The token is anySCLP (ScallopX) over SCLP 0x3f6d1649a1366b0e82173d33e365953f9f1cc84c; its vault and only minter 0x765277eebeca2e31912c9946eae1021199b39c61 is a contract that can change minters and the vault, not the permit check. The whole supply was minted to the Safe by its deposit at block 13,980,525.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an unused copy: no call in 90 days and about 109 USD held, but 1,000,000 anySCLP are outstanding, none with this address or its vault, so others hold the supply and can withdraw the SCLP here; who holds it is the open question.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: depositWithPermit and depositWithTransferPermit (lines 333-342) check a permit on the SCLP token, not here.
- Ruled out: a proxy or upgrade: none read; not upgradeable.
- Ruled out: the 136 other addresses with this code are their own rows if in use (richest in the dossier: 0x8dfdc61c7c7551d0deec950a2822eb59cddb8f59). Consistent with findings/anyswapv6erc20-b7250314-signed-shortcut-lost.md (INFORMATIONAL PQ-19); the old card here said LOW before the ruling that makes such notices INFORMATIONAL.
- Ruled out: holders (refuter, reader's correction): the sole holder is the SCLP owner's 2-of-4 Safe 0x0938...7674 (deposit at block 13,980,525), which already has code and acts directly; the 278 mints since deployment are router bridge-ins minted and burned in the same transaction. The notice applies to a future key holder (the Safe can transfer, anyone can deposit).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
