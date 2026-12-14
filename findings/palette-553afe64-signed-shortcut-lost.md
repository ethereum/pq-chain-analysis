---
id: palette-553afe64-signed-shortcut-lost
format: 2
title: Palette token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed approval; it can still approve
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x553afe6468949e0685959022217336717df5fbe8'
  name: Palette
  code: verified
  code_url: https://etherscan.io/address/0x553afe6468949e0685959022217336717df5fbe8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbabb6638172865996b1480210d8f2d4ed0fe9a52'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 45
impact: liveness
action: Tell holders to approve spenders with a direct call, not a permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  source: '0x553afe6468949e0685959022217336717df5fbe8'
  file: src/Palette.sol
  line: 26
  has: contract Palette is ERC404, Ownable {
  says: the verified contract is named Palette
  for:
  - name
  - what
- id: ecdsa
  source: '0x553afe6468949e0685959022217336717df5fbe8'
  file: src/404/ERC404.sol
  lines:
  - 372
  - 396
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x553afe6468949e0685959022217336717df5fbe8'
  file: src/404/ERC404.sol
  line: 420
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x553afe6468949e0685959022217336717df5fbe8'
  file: src/404/ERC404.sol
  lines:
  - 381
  - 393
  has: if (deadline_ < block.timestamp) {
  says: permit's only guards are the deadline, the value range and a non-zero spender
  for:
  - what
- id: approve
  source: '0x553afe6468949e0685959022217336717df5fbe8'
  file: src/404/ERC404.sol
  lines:
  - 192
  - 206
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: trading
  call: '0x553afe6468949e0685959022217336717df5fbe8'
  fn: trading()(bool)
  args: []
  is: true
  says: trading is on at the block, so allowances can be spent
  for:
  - what
- id: locked
  call: '0x553afe6468949e0685959022217336717df5fbe8'
  fn: locked()(bool)
  args: []
  is: false
  says: trading is not locked, so the owner can still switch it off
  for:
  - notes
- id: owner
  call: '0x553afe6468949e0685959022217336717df5fbe8'
  fn: owner()(address)
  args: []
  is: '0xbabb6638172865996b1480210d8f2d4ed0fe9a52'
  says: the contract's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xbabb6638172865996b1480210d8f2d4ed0fe9a52'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: no-proxy
  storage: '0x553afe6468949e0685959022217336717df5fbe8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - what
- id: no-upgrade
  selector: '0x553afe6468949e0685959022217336717df5fbe8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: supply
  call: '0x553afe6468949e0685959022217336717df5fbe8'
  fn: totalSupply()(uint256)
  args: []
  is: '6969000000000000000000'
  says: the token's supply is 6,969 tokens
  for:
  - whose
- id: owner-bal
  call: '0x553afe6468949e0685959022217336717df5fbe8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbabb6638172865996b1480210d8f2d4ed0fe9a52'
  is: '71046959657947500247'
  says: the contract's owner holds about 71 of the 6,969 tokens; the rest is held by others
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-553afe64, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Palette: permit ecrecover-only and live; approve works; holders own the tokens. PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Palette: permit ecrecover-only and live (no pause, trading on); approve works; holders own the tokens. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "3869dda0815765267f7037f2263b1896ec38e800a1536f324677b6061b412695"
related: []
---

## What happens

The Palette token lets a holder grant an allowance with an ECDSA permit or by calling approve itself. The permit path is live: it has no pause, and trading is on. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and nobody can change the code.

## Evidence

- [permit](https://etherscan.io/address/0x553afe6468949e0685959022217336717df5fbe8#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [erc20Approve](https://etherscan.io/address/0x553afe6468949e0685959022217336717df5fbe8#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC404.sol, lines 372-428) checks the deadline, that the value is not an ERC-721 id and that the spender is not zero, then recovers the signer with ecrecover over the EIP-712 Permit hash and requires it to equal owner_ (line 420) before setting the allowance (line 424). There is no ERC-1271 branch. approve/erc20Approve (lines 192-206) set allowance[msg.sender] directly, so the holder keeps the same act. Spending the allowance through transferFrom passes the onlyTrading guard of Palette, which only blocks non-owner senders while trading is off; trading() is true and locked() false at the block, so the owner (an EOA) can still switch trading off with setTrading. The owner cannot change permit or replace any key: the key is each holder's own, and the contract has no proxy or upgrade function. Nobody else can route around the signed path except the holder's own direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and upgradeTo(address) is absent.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards all gas.
- Ruled out: a pause on permit: permit's only guards are the deadline, the value range and a non-zero spender (lines 381-393).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
