---
id: lonstaking-f88506b0-signed-shortcut-lost
format: 2
title: xLON holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf88506b0f1d30056b9e5580668d5875b9cd30f23'
  name: LONStaking
  code: verified
  code_url: https://etherscan.io/address/0x413ecce5d56204962090eef1dead4c0a247e289b#code
  proxy_of: '0x413ecce5d56204962090eef1dead4c0a247e289b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x74c3ca9431c009dc35587591dc90780078174f8a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell xLON holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x413ecce5d56204962090eef1dead4c0a247e289b'
  file: contracts/implements/stage2/LONStaking.sol
  line: 223
  has: require(_owner == ecrecover(digest, _v, _r, _s), "invalid signature");
  says: permit requires the recovered address to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x413ecce5d56204962090eef1dead4c0a247e289b'
  file: contracts/implements/stage2/LONStaking.sol
  line: 211
  has: function permit(address _owner, address _spender, uint256 _value, uint256 _deadline, uint8 _v, bytes32 _r,
    bytes32 _s) external {
  says: the staking share has an EIP-2612 permit
  for:
  - what
- id: approve-body
  source: '0x413ecce5d56204962090eef1dead4c0a247e289b'
  file: contracts/upgrade_proxy/ERC20ForUpgradeable.sol
  lines:
  - 144
  - 145
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stake-body
  source: '0x413ecce5d56204962090eef1dead4c0a247e289b'
  file: contracts/implements/stage2/LONStaking.sol
  line: 253
  has: lonToken.transferFrom(msg.sender, address(this), _amount);
  says: the LON the contract holds is staked by its users
  for:
  - whose
- id: no-1271
  bytecode: '0x413ecce5d56204962090eef1dead4c0a247e289b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x413ecce5d56204962090eef1dead4c0a247e289b'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x413ecce5d56204962090eef1dead4c0a247e289b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0xf88506b0f1d30056b9e5580668d5875b9cd30f23'
  fn: name()(string)
  is: Wrapped Tokenlon
  says: the proxy's token is Wrapped Tokenlon
  for:
  - what
- id: supply
  call: '0xf88506b0f1d30056b9e5580668d5875b9cd30f23'
  fn: totalSupply()(uint256)
  is: '41879766796029410011739991'
  says: 'xLON has holders at this address: it is in use'
  for:
  - what
  - whose
- id: lon-held
  call: '0x0000000000095413afc295d19edeb1ad7b71c952'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf88506b0f1d30056b9e5580668d5875b9cd30f23'
  is: '85839752870057253636686767'
  says: the proxy holds staked LON
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f88506b0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapped Tokenlon (xLON) proxy running LONStaking 0x413ecce5: permit checks only an ECDSA signature
    against the holder (no ERC-1271); a holder whose account takes real code loses permit but can still approve
    directly. The stakers'' LON (unpriced) is held here. PQ-19, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover to equal the holder (LONStaking.sol:223), no ERC-1271 selector in code, and approve stays a direct call (ERC20ForUpgradeable.sol:144-145)"
  claims: "7c1af92c50b7f90292a1e70e699a6918d33915a193e346580dbce7ea624d06a9"
related: []
---

## What happens

Wrapped Tokenlon (xLON) is the staking share of LON, and lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x413ecce5d56204962090eef1dead4c0a247e289b#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x413ecce5d56204962090eef1dead4c0a247e289b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to LONStaking. permit (LONStaking.sol, lines 211-225) builds an EIP-712 digest with the holder's nonce, and line 223 requires ecrecover(digest, v, r, s) to equal the holder before _approve. approve (ERC20ForUpgradeable.sol, lines 144-145) sets the caller's own allowance. Under EIP-8151 ecrecover returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Nothing is locked: stake, unstake, redeem, rageExit, transfer and approve are all direct calls of the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e, its shifted form 0b135d3f, nor the legacy 20c13b0b is in the implementation's code.
- Ruled out: an unused address: totalSupply() through the proxy is 41,879,766,796,029,410,011,739,991 and the proxy holds 85,839,752,870,057,253,636,686,767 base units of LON, which is unpriced, so value.usd is 0.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: stakeWithPermit (lines 256-261) recovers nothing here; it calls the LON token's own permit, which belongs to the LON token's card. stake (lines 251-254) is the direct path beside it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
