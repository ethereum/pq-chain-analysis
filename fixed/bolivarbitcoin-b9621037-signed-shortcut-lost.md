---
id: bolivarbitcoin-b9621037-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit on Bolivar Bitcoin
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  name: BolivarBitcoin
  code: verified
  code_url: https://etherscan.io/address/0xb96210371fb6c6d24065847ff40cc54d8f6aebb2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03269998a4383a5cff35ed484e41d21ddb9667f8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign permits, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  fn: name()(string)
  is: Bolivar Bitcoin
  says: the token's name at the block
  for:
  - what
- id: wbtc
  call: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  fn: WBTC()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the token's reserve asset is WBTC
  for:
  - what
- id: permit
  source: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permitcmp
  source: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 64
  has: if (signer != owner) {
  says: permit approves only when the recovered signer is the owner
  for:
  - evidence-1
  - what
- id: approve
  source: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: reserve
  call: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  fn: totalReserve()(uint256)
  is: '0'
  says: the recorded WBTC reserve is zero at the block
  for:
  - what
- id: wbtcbal
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  is: '0'
  says: the contract holds no WBTC at the block
  for:
  - what
- id: deposit
  source: '0xb96210371fb6c6d24065847ff40cc54d8f6aebb2'
  file: src/BolivarBitcoin.sol
  lines:
  - 106
  - 115
  has: _mint(msg.sender, tokenAmount);
  says: depositWBTC lets any caller mint against WBTC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b9621037, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bolivar Bitcoin: permit is ECDSA-only, approve stays open. Supply 0. PQ-19, INFORMATIONAL. The refuter
    agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only, approve stays open; supply, reserve and WBTC balance are 0 at the block and deposit is open, as the card says."
  claims: "7ef28113039cf947a8f1ef88461dbc8fc8f926367df2811038ab043967e0dfa5"
related: []
---

## What happens

This WBTC-backed token lets holders approve spenders by an ECDSA signature (permit) or by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No tokens and no WBTC exist here at this block; anyone can still deposit WBTC to mint.

## Evidence

- [permit](https://etherscan.io/address/0xb96210371fb6c6d24065847ff40cc54d8f6aebb2#code) recovers the signer with ECDSA and requires it to be the owner.
- [approve](https://etherscan.io/address/0xb96210371fb6c6d24065847ff40cc54d8f6aebb2#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-66) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 61) and reverts unless it equals owner (lines 62-64), then approves. Under EIP-8151 the recovery returns nothing for an account with real code, so permit fails for such a holder; an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 132-136) sets the allowance of msg.sender with no signature, so the holder keeps the act. Under the amended text a holder's wallet can vouch for its own signature in the transaction that uses it. At the block totalSupply and totalReserve are 0 and the contract's WBTC balance is 0; depositWBTC (BolivarBitcoin.sol, lines 106-119) lets anyone mint against WBTC, and the owner (an account with an EIP-7702 delegation, nonce 286) can add bridges that mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none, and no isValidSignature appears in the verified source.
- Ruled out: a fixed gas amount: ECDSA.recover uses the compiler's ecrecover, which forwards all gas.
- Ruled out: a rechecked signature: a permit approves at once; nobody holds a signature that the contract checks later.
- Ruled out: a locked balance: the token has no supply and no WBTC at the block; the signed path guards no exit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
