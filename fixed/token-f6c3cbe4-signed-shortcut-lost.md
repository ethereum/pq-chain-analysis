---
id: token-f6c3cbe4-signed-shortcut-lost
format: 2
title: TOKEN holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc090a40ea7e4b16a75e177eae3c344c7f74986e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  file: Mecha.sol
  line: 590
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  file: Mecha.sol
  lines:
  - 590
  - 593
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  file: Mecha.sol
  lines:
  - 191
  - 197
  has: _setAllowance(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - notes
- id: launch-closed
  source: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  file: Mecha.sol
  lines:
  - 284
  - 287
  has: require(!_isTradingActive, "Trading is already enabled");
  says: the owner-signed launch requires trading not yet active
  for:
  - notes
- id: trading-active
  storage: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  slot: '0x11'
  is: '0x000000000000000000000001c090a40ea7e4b16a75e177eae3c344c7f74986e3'
  says: the trading flag packed beside the development wallet is set at the block
  for:
  - notes
- id: owner
  call: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  fn: owner()(address)
  is: '0xc090a40ea7e4b16a75e177eae3c344c7f74986e3'
  says: the owner at the block
  for:
  - notes
- id: pair-balance
  call: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x53eAE0761DE3E3D68B074CC29999147Baf3A7383'
  is: '69999552400000000000000000'
  says: the Uniswap pair holds about 70 million tokens
  for:
  - notes
- id: owner-balance
  call: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc090a40ea7e4b16a75e177eae3c344c7f74986e3'
  is: '30000000000000000000000000'
  says: the owner and treasury account holds 30 million tokens
  for:
  - notes
- id: self-balance
  call: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  is: '447600000000000000000'
  says: the contract holds 447.6 of its own tokens
  for:
  - notes
- id: owner-code
  code: '0xc090a40ea7e4b16a75e177eae3c344c7f74986e3'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  call: '0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8'
  fn: nonces(address)(uint256)
  args:
  - '0xc090a40ea7e4b16a75e177eae3c344c7f74986e3'
  is: '0'
  says: the owner has never used permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f6c3cbe4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Token: the owner-signed startTradingWithPermit works only before trading starts; trading is on at
    the block and nothing turns it off, so no stored key is left to rotate. Moved to signed-shortcut-lost (PQ-19,
    INFORMATIONAL): holders whose accounts take real code lose permit, and approve sets the same allowance. Holds
    nothing priced. The refuter agreed on every part, including the move.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (Mecha.sol:590-593), no 1271 selector; approve sets caller allowance (191-197); owner-signed launch closed: slot 17 flag set, only set true at 254/310"
  claims: "9a077a8deb927677b4a9a7815b2a32ccee7ac72767fdf0e8d0d335d03d840100"
related: []
---

## What happens

This token lets a holder set an allowance with a signed permit, which it checks with ECDSA against the holder named in the call. A holder whose account takes real code can no longer use permit; approve still sets the same allowance.

## Evidence

- [permit](https://etherscan.io/address/0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8#code) recovers the signer with ECDSA and requires it to be the holder named in the call.
- [approve](https://etherscan.io/address/0xf6c3cbe421c25ce24681e37de5159e1c044cc0a8#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Mecha.sol, lines 566-594) builds the EIP-712 permit digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 148, no ERC-1271 branch) and requires it to equal the owner argument, then sets that allowance. approve (lines 191-197) sets the caller's allowance directly. The second recovery, startTradingWithPermit (lines 259-312), compares the signer with owner() but requires trading not yet active; trading is active at the block (slot 17, byte 20 set; launch block slot 12 = 23,292,524) and no function sets it back to false, so that path is closed for good. The owner can also launch with startTrading by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim of a stored signer to rotate: the only owner-signed path, startTradingWithPermit (lines 259-312), requires trading not yet active, trading is active at the block (storage slot 17) and nothing clears the flag; setSwapThresholds sets no key.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and ECDSA.recover calls ecrecover only.
- Ruled out: a failure with nobody migrating: permit forwards all gas to the recovery through Solidity's ecrecover; no fixed gas amount.
- Ruled out: who would lose permit at the block: the Uniswap pair (real code) holds 69,999,552.4 tokens, the owner and treasury account (no code, permit nonce 0) 30,000,000, and the contract itself 447.6, which together are the whole supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
