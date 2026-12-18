---
id: fractionaltokenv2-50b4dc15-signed-shortcut-lost
format: 2
title: fezETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50b4dc15b34e31671c9ca40f9eb05d7ebd6b13f9'
  name: FractionalTokenV2
  code: verified
  code_url: https://etherscan.io/address/0xc0e93ac461c377f96486445cb16169fd09c9ccc0#code
  proxy_of: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  copies: 12
  family: d59b3ae476f0b784e9ba245411f3ba43
  upgradeable: 'yes'
  admin: '0x9b54b7703551d9d0ced177a78367560a8b2edda4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  source: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  file: contracts/f(x)/v2/FractionalTokenV2.sol
  line: 10
  has: contract FractionalTokenV2 is ERC20PermitUpgradeable, IFxFractionalTokenV2 {
  says: the verified contract is FractionalTokenV2
  for:
  - name
- id: recover
  source: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-fn
  selector: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: mint
  source: '0xc0e93ac461c377f96486445cb16169fd09c9ccc0'
  file: contracts/f(x)/v2/FractionalTokenV2.sol
  lines:
  - 70
  - 72
  has: function mint(address _to, uint256 _amount) external override onlyTreasury {
  says: only the treasury mints the token
  for:
  - what
- id: treasury
  call: '0x50b4dc15b34e31671c9ca40f9eb05d7ebd6b13f9'
  fn: treasury()(address)
  is: '0x38965311507D4E54973F81475a149c09376e241e'
  says: the token's treasury
  for:
  - what
- id: treasury-ftoken
  call: '0x38965311507d4e54973f81475a149c09376e241e'
  fn: fToken()(address)
  is: '0x50B4DC15b34E31671c9cA40F9eb05D7eBd6b13f9'
  says: the treasury names this address as its fractional token
  for:
  - what
- id: symbol
  call: '0x50b4dc15b34e31671c9ca40f9eb05d7ebd6b13f9'
  fn: symbol()(string)
  is: fezETH
  says: the token's symbol is fezETH
  for:
  - what
- id: supply
  call: '0x50b4dc15b34e31671c9ca40f9eb05d7ebd6b13f9'
  fn: totalSupply()(uint256)
  is: '0'
  says: no fezETH is in circulation at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-50b4dc15, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: fezETH (FractionalTokenV2 proxy): permit ECDSA only, approve direct; zero supply but the treasury
    can mint (dormant). PQ-19 INFORMATIONAL. 11 other copies not judged here. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified fezETH: permit ECDSA only, no 1271; approve direct; zero supply with a treasury that can mint, stated as dormant. PQ-19 INFORMATIONAL fits."
  claims: "debfcb20912fb89206fe647019ee6b4141b55a6a0ea1568906a9501f0f30b4f5"
related: []
---

## What happens

The fezETH token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call; its treasury mints and burns it. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No fezETH is in circulation at this block.

## Evidence

- [permit](https://etherscan.io/address/0xc0e93ac461c377f96486445cb16169fd09c9ccc0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc0e93ac461c377f96486445cb16169fd09c9ccc0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running FractionalTokenV2 (0xc0e93ac4...). permit (ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSA on line 71 and requires it to equal the holder on line 72 before setting the allowance. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance without a signature. Neither isValidSignature selector is in the implementation's runtime code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegation still recovers. mint and burn (FractionalTokenV2.sol, lines 70-77) are open only to the immutable treasury 0x38965311..., which names this address as its fToken and ezETH as its base token. totalSupply is 0 at the block; permit has no pause and stays callable.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: another signed function: FractionalTokenV2.sol has no recovery of its own; mint and burn check msg.sender against the treasury.
- Ruled out: a rated issue: permit forwards all gas to the recovery through the OpenZeppelin ECDSA library; no fixed gas amount, and the dossier lists no replays.
- Ruled out: not in use: the address is a deployed proxy, not an implementation; its treasury names it as fToken, though totalSupply is 0 at the block, so no holder can lose anything today.
- Ruled out: copies: 11 other addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
