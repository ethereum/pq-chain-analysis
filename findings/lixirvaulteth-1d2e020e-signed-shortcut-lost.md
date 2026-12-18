---
id: lixirvaulteth-1d2e020e-signed-shortcut-lost
format: 2
title: Signed permit approvals stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until an account takes real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  name: LixirVaultETH
  code: verified
  code_url: https://etherscan.io/address/0xb1cb74190446568a0d8476bd5a5d939d224fdc8a#code
  proxy_of: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  copies: 7
  family: a3a18de7e71ea747bdbd92386c5e20a8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their account to real code.
evidence_level: source
checks:
- id: clone
  code: '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  is: contract
  bytes: 45
  says: the address is a 45-byte contract at the block
  for:
  - notes
- id: clone-code
  bytecode: '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  has: 363d3d373d3d3d363d73b1cb74190446568a0d8476bd5a5d939d224fdc8a5af43d82803e903d91602b57fd5bf3
  says: the clone delegates every call to 0xb1cb74190446568a0d8476bd5a5d939d224fdc8a
  for:
  - evidence-3
- id: permit-fn
  selector: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation exposes permit
  for:
  - notes
- id: approve-fn
  selector: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  fn: approve(address,uint256)
  says: the implementation exposes approve
  for:
  - notes
- id: permit-recover
  source: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  file: LixirVaultETH.sol
  line: 3205
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  file: LixirVaultETH.sol
  line: 3206
  has: LixirErrors.require_INVALID_SIGNATURE(signer != address(0));
  says: permit reverts when the recovery returns the zero address
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  file: LixirVaultETH.sol
  line: 3209
  has: _setAllowance(owner, spender, value);
  says: a permit that passes its checks sets the allowance for the named owner
  for:
  - what
- id: approve
  source: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  file: LixirVaultETH.sol
  lines:
  - 3117
  - 3124
  has: _setAllowance(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-allowance
  source: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  file: LixirVaultETH.sol
  line: 3284
  has: _allowance[owner][spender] = amount;
  says: the allowance is stored for the owner and spender named
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb1cb74190446568a0d8476bd5a5d939d224fdc8a'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  fn: totalSupply()(uint256)
  is: 0
  says: the share token has zero supply at the block
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - evidence-3
- id: token0
  call: '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  is: 0
  says: the vault holds no WETH at the block
  for:
  - evidence-3
- id: token1
  call: '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  fn: token1()(address)
  is: '0xd0345D30FD918D7682398ACbCdf139C808998709'
  says: token1 is 0xd0345D30FD918D7682398ACbCdf139C808998709
  for:
  - evidence-3
- id: token1-bal
  call: '0xd0345d30fd918d7682398acbcdf139c808998709'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  is: 0
  says: the vault holds no token1 at the block
  for:
  - evidence-3
- id: paused
  call: '0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1d2e020e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LixirVaultETH clone at 0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5: permit recovers the signer
    with ecrecover and reverts when the recovery returns zero (LixirVaultETH.sol lines 3205-3206); approve (lines
    3117-3124) sets the caller''s own allowance. LOW -> INFORMATIONAL PQ-19, liveness: an account whose address
    takes real code loses the signed permit path; direct approve still works. At block 26,438,999 totalSupply is
    0, ETH/WETH/token1 balances are 0, paused is false. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone delegates to LixirVaultETH, whose permit recovers a signer with ecrecover and reverts when it recovers zero (lines 3205-3206), while approve sets the caller's own allowance; the PQ-19 notice holds."
  claims: "72c972c2ceb94c6acc2cc158927deda2ad5092af30288c10317389637d78347c"
related: []
---

## What happens

LixirVaultETH's permit sets the named owner's allowance from an ECDSA signature and reverts when it recovers no address. Under EIP-8151 ecrecover returns no address for an account with real code, so permit reverts; an EIP-7702 delegation keeps working, and approve sets the caller's own allowance.

## Evidence

- The [verified source](https://etherscan.io/address/0xb1cb74190446568a0d8476bd5a5d939d224fdc8a#code) recovers a signer in permit with ecrecover and reverts when it recovers no address.
- [approve](https://etherscan.io/address/0xb1cb74190446568a0d8476bd5a5d939d224fdc8a#code) sets the caller's own allowance with no signature.
- The [clone](https://etherscan.io/address/0x1d2e020e6eee9702e5a0a976ca1c62ab4cd8dbb5#code) delegates to that implementation; its share supply and ETH, WETH and token1 balances are zero at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone that delegates every call to 0xb1cb74190446568a0d8476bd5a5d939d224fdc8a. In the implementation's LixirVaultToken, permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest, recovers address signer = ecrecover(hash, v, r, s) (LixirVaultETH.sol line 3205), and reverts with LixirErrors.require_INVALID_SIGNATURE(signer != address(0)) when the recovery returns the zero address (line 3206); when that check passes it increments the owner's nonce and calls _setAllowance(owner, spender, value) (line 3209). approve(spender, amount) (lines 3117-3124) calls _setAllowance(msg.sender, spender, amount), which writes _allowance[owner][spender] = amount (line 3284). Under EIP-8151 ecrecover returns empty output when the recovered account has real code, so permit reverts for an account that takes real code; approve needs no signature and still sets the caller's own allowance. At block 26,438,999 the clone's totalSupply() is 0, its ETH, WETH (token0) and token1 balances are 0, and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: No ERC-1271 fallback: the implementation's bytecode holds neither the 0x1626ba7e nor the legacy 0x20c13b0b selector, and permit calls only the ecrecover precompile (no-1271, no-1271-legacy, permit-recover).
- Ruled out: No fixed gas amount and no replay failure: permit calls the precompile directly at line 3205 and forwards all gas; the dossier lists no scan entry, replay or use for this code.
- Ruled out: The direct path stays open: approve calls _setAllowance(msg.sender, spender, amount) with no signature (lines 3117-3124).
- Ruled out: The vault is not paused at the block (paused() returns false), and its share supply and ETH, WETH and token1 balances are zero; the lost signed path locks nothing here.
- Ruled out: No other contract checks a signature for this clone: the recovery sits in this implementation's own permit, and the dossier's dependents list is empty.
- Ruled out: The dossier's scan, use and copies lists are empty; the row's seven code copies are other addresses and this card states this clone's own state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
