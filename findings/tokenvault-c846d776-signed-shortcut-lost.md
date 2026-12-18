---
id: tokenvault-c846d776-signed-shortcut-lost
format: 2
title: Holders of these vault shares whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  name: TokenVault
  code: verified
  code_url: https://etherscan.io/address/0xc846d7765d96fd93fa3efe54aeebc84cb842cc57#code
  copies: 3
  family: 4ceac9e6fced0268a0e1d2f97a545a2d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set allowances with approve before an address holding these shares takes real code; permit then stops working
  for it.
evidence_level: source
checks:
- id: permit-selector
  selector: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed runtime code contains the permit function
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  file: https://github.com/transmissions11/solmate/blob/main/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the EIP-712 permit message with ecrecover
  for:
  - evidence-1
- id: permit-owner
  source: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  file: https://github.com/transmissions11/solmate/blob/main/src/tokens/ERC20.sol
  lines:
  - 154
  - 156
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit reverts unless the recovered address is the owner named in the call, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  file: https://github.com/transmissions11/solmate/blob/main/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - notes
- id: no-1271-legacy
  selector: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - notes
- id: name
  call: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  fn: name()(string)
  is: ETHEREUM
  says: the share token is named ETHEREUM at the block
  for:
  - notes
- id: symbol
  call: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  fn: symbol()(string)
  is: ETH
  says: the share token's symbol is ETH at the block
  for:
  - notes
- id: asset
  call: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  fn: asset()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the vault takes deposits of the WETH token
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: the asset's symbol is WETH
  for:
  - what
- id: supply
  call: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  is: 0
  says: the vault holds no WETH at the block
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  is: 0
  says: the vault holds no ether at the block
  for:
  - evidence-3
- id: owner-reverts
  call: '0xc846d7765d96fd93fa3efe54aeebc84cb842cc57'
  fn: owner()(address)
  reverts: true
  says: 'there is no owner function: nothing can reconfigure the contract or pause its paths'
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
- who: r-c846d776, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TokenVault: a Solmate-style ERC-4626 vault whose share token keeps EIP-2612 permit beside a direct
    approve — permit''s only recovery is ecrecover requiring recovered == named owner (ERC20.sol 130-156, no ERC-1271
    selector in the 12,602-byte code), approve is permissionless (68-74). Kept as a PQ-19 migration notice, INFORMATIONAL:
    a holder whose account takes real code loses only the signed path; at the block no shares exist, the vault holds
    no WETH and no ether, asset is WETH, and nothing can reconfigure it (no admin, not an implementation). Fix:
    tell future holders permit stops once their account takes real code; approve stays. No corrections: author and
    refuter agreed; 13 refuter checks re-ran. The row''s copies:3 claim stays off the card — the study''s copies
    table lists no second address, and each copy would be its own row.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 14 checks re-ran ok; source shows ecrecover-only permit requiring the named owner (ERC20.sol 130) with permissionless approve (68-74), no ERC-1271 selector; no shares, no WETH, no ether at the block, no admin \u2014 the refuter's independent reads agree"
  claims: "048661b9a196d40508c9631234ad0d164cbd6d9aad41fed0139bae05d2265907"
related: []
---

## What happens

The vault issues a share token for WETH deposits; its permit sets a holder's allowance from a signed message. approve sets the same allowance by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xc846d7765d96fd93fa3efe54aeebc84cb842cc57#code) sets the allowance only when ecrecover recovers the owner named in the call.
- [approve](https://etherscan.io/address/0xc846d7765d96fd93fa3efe54aeebc84cb842cc57#code) sets the caller's own allowance with no signature.
- [The vault](https://etherscan.io/address/0xc846d7765d96fd93fa3efe54aeebc84cb842cc57#readContract) holds no WETH and no ether, and no shares exist at the block.

## Reviewer notes

### Mechanism

TokenVault is a Solmate ERC-4626 vault; its share token is Solmate's ERC-20 with EIP-2612 permit. permit (ERC20.sol, lines 116-160) requires the deadline not to have passed, hashes the EIP-712 permit message with the holder's next nonce, recovers the signer with ecrecover (line 130), reverts unless the recovered address equals the owner named in the call (line 154), and sets that owner's allowance (line 156). approve (lines 68-74) sets the caller's own allowance with no signature, so the same act stays open to a holder whose account takes real code. There is no ERC-1271 branch, and permit's ecrecover is the only recovery in the verified source. The vault's own functions (_deposit, _withdraw) and the inherited vault functions are direct calls. At block 26,438,999 the share token is named ETHEREUM with symbol ETH and 18 decimals, the asset is WETH, total supply is 0, and the vault holds no WETH and no ether; owner() reverts, so there is no owner and nothing can pause or reconfigure the contract. The study's scan counts three addresses running this code; this card describes this address alone.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20.sol lines 116-160) and the runtime code holds neither isValidSignature selector.
- Ruled out: a second signed path: the verified source has one ecrecover, inside permit; the vault's own functions and the inherited vault functions take no signature.
- Ruled out: a failure with nobody migrating: permit gives ecrecover all remaining gas, so no fixed gas amount fails, and nothing here can pause or close the paths; the row's data records no calls in the 90 days to the block.
- Ruled out: an unused implementation behind a proxy: the address is not a proxy or a delegate and not upgradeable; it is the vault users would call.
- Ruled out: a dependent contract or holder: the row's data lists no address whose code references or calls this one, and no shares exist at the block.
- Ruled out: the other two addresses that run this code: the row's data does not name them, so the card reads and claims nothing about their state, use or holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
