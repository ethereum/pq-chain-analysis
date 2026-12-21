---
id: borrowwrappertoken-0d87d714-signed-shortcut-lost
format: 2
title: BorrowWrapperToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval path, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  name: BorrowWrapperToken
  code: verified
  code_url: https://etherscan.io/address/0x7b2252a202100ba332e9bc242f1650c518ecb47c#code
  proxy_of: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  copies: 11
  family: 9bc2c1f5d7384dbd8271534ec5f7a170
  upgradeable: 'no'
  admin: '0xca415cca0b7144badbb3fa88c92eb572bf0d4a6f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone-code
  code: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  is: contract
  bytes: 45
  says: this address is a 45-byte contract, an EIP-1167 clone
  for:
  - evidence-3
  - what
- id: clone-target
  bytecode: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  has: 7b2252a202100ba332e9bc242f1650c518ecb47c
  says: the clone forwards its calls to the implementation at 0x7b2252a202100ba332e9bc242f1650c518ecb47c
  for:
  - evidence-3
  - what
- id: impl-name
  source: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  file: contracts/BorrowWrapperToken.sol
  line: 10
  has: contract BorrowWrapperToken is WrapperToken {}
  says: the implementation's verified source names the contract BorrowWrapperToken
  for:
  - what
- id: erc20
  source: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  file: contracts/token/ERC20Permit.sol
  line: 19
  has: abstract contract ERC20Permit is ERC20, IERC20Permit, EIP712 {
  says: the wrapper token inherits an ERC-20 implementation with permit
  for:
  - notes
- id: name
  call: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  fn: name()(string)
  is: YVUSDC-USDC-PAIR-BOR
  says: the clone is initialized with the token name YVUSDC-USDC-PAIR-BOR
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  fn: symbol()(string)
  is: YVUSDC-USDC-PAIR-BORBOR
  says: the clone's token symbol is YVUSDC-USDC-PAIR-BORBOR
  for:
  - notes
- id: supply
  call: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  fn: totalSupply()(uint256)
  is: 57998029
  says: the clone has a nonzero total supply at the block
  for:
  - evidence-3
  - what
- id: underlying
  call: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  fn: underlying()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the wrapper's underlying token is USDC
  for:
  - notes
- id: owner
  call: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  fn: owner()(address)
  is: '0xca415cca0b7144badbb3fa88c92eb572bf0d4a6f'
  says: the clone's owner is 0xca415cca0b7144badbb3fa88c92eb572bf0d4a6f
  for:
  - notes
- id: pair-owner
  source: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  file: contracts/WrapperToken.sol
  lines:
  - 27
  - 37
  has: require(address(_owner) == msg.sender, "ONLY_LENDING_PAIR");
  says: the wrapper's owner is checked as the lending pair by the onlyLendingPair guard
  for:
  - notes
- id: mint-burn
  source: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  file: contracts/WrapperToken.sol
  lines:
  - 72
  - 86
  has: function mint(address _to, uint256 _amount) external virtual override onlyLendingPair {
  says: mint and burn of the wrapper token are guarded by onlyLendingPair
  for:
  - notes
- id: permit-fn
  selector: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  file: contracts/token/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  file: contracts/token/ERC20Permit.sol
  lines:
  - 59
  - 60
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-recover
  source: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 67
  - 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns no address reverts, so a signature of an account with real code fails
  for:
  - action
  - justification
  - what
- id: approve-body
  source: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  file: contracts/token/ERC20.sol
  lines:
  - 76
  - 77
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
- id: no-1271-legacy
  bytecode: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy isValidSignature selector
  for:
  - evidence-1
- id: ecrecover-gas
  bytecode: '0x7b2252a202100ba332e9bc242f1650c518ecb47c'
  has: 60018686868660405160008152602001604052604051610c889493929190611248565b6020604051602081039080840390855afa
  says: the ecrecover call pushes 0x01 and forwards GAS to STATICCALL, not a fixed amount
  for:
  - notes
- id: permit-bad
  call: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000beef'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: permit on this clone reverts when the recovery returns no address
  for:
  - what
- id: permit-ok
  call: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c758a757645a39510b5b9fcb7974d807ca66c25bae4d10bff4b721d66d1a6999778ae63ef75ec2b917969fb5bec172094b1cae2798250a0d850a0f77b65d8f370'
  is: 0x
  says: a valid ECDSA permit signature from a fresh key succeeds on this clone at the block
  for:
  - what
- id: approve-ok
  call: '0x0d87d71463ae0afba0add192a207112a6d89626f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: approve succeeds by a direct call without a signature
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0d87d714, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: initialized BorrowWrapperToken clone (implementation 0x7b2252a2)
    permit uses ECDSA against holder with no ERC-1271, direct approve stays open; valid permit from fresh key succeeds
    at block; ecrecover forwards all gas'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; BorrowWrapperToken clone permit uses ECDSA.recover against holder with no ERC-1271 selectors, approve is direct; clone initialized with name and supply 57,998,029 base units."
  claims: "dee83f460eaca70086a66550b550d25f2e0c6483ba5fc312e0e127c1a31d7d59"
related: []
---

## What happens

This address is an initialized clone of BorrowWrapperToken, with holders and a nonzero total supply. A holder can approve a spender with an ECDSA-signed permit or by calling approve directly. Under EIP-8151 a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7b2252a202100ba332e9bc242f1650c518ecb47c#code) recovers the signer with ECDSA and requires it to equal the named holder; no ERC-1271 path exists.
- [approve](https://etherscan.io/address/0x7b2252a202100ba332e9bc242f1650c518ecb47c#code) sets the caller's own allowance without a signature.
- [This clone](https://etherscan.io/address/0x0d87d71463ae0afba0add192a207112a6d89626f#code) has a nonzero total supply, so it is initialized and in use.

## Reviewer notes

### Mechanism

permit (contracts/token/ERC20Permit.sol lines 40-64) hashes the EIP-712 Permit struct with the holder's nonce, calls ECDSA.recover(hash, v, r, s) (line 59) and requires the result to equal the holder named in the call (line 60) before setting the allowance. ECDSA.recover (ECDSA.sol lines 53-71) calls ecrecover (line 67) and reverts with 'ECDSA: invalid signature' when it returns address(0) (line 68). approve (ERC20.sol lines 76-79) sets msg.sender's allowance directly. This address is a 45-byte EIP-1167 clone of 0x7b2252a202100ba332e9bc242f1650c518ecb47c (BorrowWrapperToken), initialized with name YVUSDC-USDC-PAIR-BOR, totalSupply 57,998,029 base units, underlying USDC and owner 0xca415cca0b7144badbb3fa88c92eb572bf0d4a6f (the lending pair that may mint and burn). Neither ERC-1271 selector is in the implementation code. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve remains open.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation bytecode, and permit has no such branch (checks no-1271, no-1271-legacy).
- Ruled out: a fixed gas amount on the recovery: the implementation's ecrecover call pushes 0x01 and forwards GAS to STATICCALL (bytecode 0xc66-0xc99; check ecrecover-gas), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: another signed function left out: the only ecrecover call in the verified source is inside ECDSA.recover, reached only from permit; the source has no other signature function.
- Ruled out: the signed path closed: a valid ECDSA permit signature from a fresh key succeeds on this clone at the block (check permit-ok).
- Ruled out: an unused clone: name() is YVUSDC-USDC-PAIR-BOR and totalSupply() is 57,998,029 base units at the block (checks name, supply).
- Ruled out: other copies: the header counts 11 addresses running this code; this card is about 0x0d87d71463ae0afba0add192a207112a6d89626f alone, and the copies are their own rows.
- Ruled out: a real transaction or replay: the dossier has no scan, use or replay leads for this row; the finding rests on verified source and calls at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
