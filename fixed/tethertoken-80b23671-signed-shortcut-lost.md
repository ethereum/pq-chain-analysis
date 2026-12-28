---
id: tethertoken-80b23671-signed-shortcut-lost
format: 2
title: 'Token named Tether: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed approval; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  name: TetherToken
  code: verified
  code_url: https://etherscan.io/address/0x80b23671a79979e94797fc24c0813c81eba7edc8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcacfe1e825a5ddfdfd7485cd05b41f56e99f4bf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly instead of signing permits once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  fn: name()(string)
  is: Tether USD
  says: the token's name is Tether USD
  for:
  - what
- id: symbol
  call: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol is USDT
  for:
  - notes
- id: paused
  call: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  fn: totalSupply()(uint256)
  is: 350000000000000
  says: 350,000,000 tokens with 6 decimals exist
  for:
  - notes
- id: owner-eoa
  code: '0xdcacfe1e825a5ddfdfd7485cd05b41f56e99f4bf'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xdcacfe1e825a5ddfdfd7485cd05b41f56e99f4bf'
  is: 169
  says: the owner has sent 169 transactions
  for:
  - notes
- id: created
  code: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  is: empty
  at: 22011194
  says: the contract did not exist before block 22,011,195
  for:
  - notes
- id: mint-tx
  tx: '0x4465a114915d03c1529d450b6804bf49df6afe1140621ebe073bb8e76c495b64'
  to: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  ok: true
  says: the owner's mint of 350,000,000 tokens
  for:
  - notes
- id: permit-fn
  source: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  file: TetherToken.sol
  line: 4262
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: permit-recover
  source: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  file: TetherToken.sol
  lines:
  - 4279
  - 4284
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  file: TetherToken.sol
  line: 1161
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: approve
  source: '0x80b23671a79979e94797fc24c0813c81eba7edc8'
  file: TetherToken.sol
  lines:
  - 433
  - 436
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-80b23671, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A token named Tether USD that is not Tether''s, with OpenZeppelin''s ECDSA-only permit. PQ-19, INFORMATIONAL.
    The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. Name, supply and owner are read."
  claims: "72bf48f1a842eecf1da4c3eb7eba60807d88af498f253ff089a21a0ca63f283b"
related: []
---

## What happens

This token, named Tether USD (USDT), lets a holder approve a spender directly or by an ECDSA-signed permit that anyone can submit. A holder whose account takes real code can no longer sign permits; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x80b23671a79979e94797fc24c0813c81eba7edc8#code) recovers the signer with ECDSA and reverts unless it is the holder.
- [approve](https://etherscan.io/address/0x80b23671a79979e94797fc24c0813c81eba7edc8#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 4262-4285) builds the EIP-712 digest, recovers the signer with ECDSA.recover, which calls the ecrecover precompile with all remaining gas (line 1161), reverts unless the signer equals owner, then calls _approve. There is no ERC-1271 branch. approve (lines 433-437) calls _approve for msg.sender with no signature, so a holder whose account takes real code keeps the same act by a direct call. _approve writes the allowance and does not pass through _update, so pause does not close either path. The contract was created at block 22,011,195; at block 26,438,999 it is not paused, holds a supply of 350,000,000 USDT (6 decimals), and its owner is an account with no code and 169 transactions, which can pause, unpause and mint. It is an OpenZeppelin ERC20Permit token with the name and symbol of Tether's USDT at another address. The owner minted 350,000,000 in tx 0x4465a114 and approved Permit2 for the maximum in tx 0x5454d1e2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4262-4285).
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover call, which forwards all gas (line 1161).
- Ruled out: a pause closing the path: paused() is false at the block, and approve and permit do not pass through the paused _update.
- Ruled out: the signature being rechecked later by another party: permit sets an allowance once; the holder can change it by approve at any time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
