---
id: erc404example-77f1ac8f-signed-shortcut-lost
format: 2
title: 404casino token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  name: ERC404Example
  code: verified
  code_url: https://etherscan.io/address/0x77f1ac8f60215846f04d5f824d80c33614cb9d53#code
  copies: 1
  upgradeable: 'no'
  admin: '0xccfe064d2f51e83b99c666c33091abdbe81344d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell 404casino holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: name
  call: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  fn: name()(string)
  is: 404casino
  says: the token's name is 404casino
  for:
  - what
- id: recover
  source: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  file: contracts/ERC404.sol
  line: 384
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the EIP-712 permit with ecrecover
  for:
  - evidence-1
  - what
- id: permit
  source: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  file: contracts/ERC404.sol
  lines:
  - 408
  - 412
  has: recoveredAddress != owner_
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-dispatch
  source: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  file: contracts/ERC404.sol
  lines:
  - 161
  - 172
  has: return erc20Approve(spender_, valueOrId_);
  says: approve sends an ERC-20 value to erc20Approve
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  file: contracts/ERC404.sol
  line: 200
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: 10,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: holder
  call: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34407a90c821265e5b4b073996ffec88ef56ba7b'
  is: '10000000000000000000000'
  says: one account holds the whole supply
  for:
  - evidence-3
  - what
- id: holder-code
  code: '0x34407a90c821265e5b4b073996ffec88ef56ba7b'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the holder's account holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: holder-nonce
  call: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  fn: nonces(address)(uint256)
  args:
  - '0x34407a90c821265e5b4b073996ffec88ef56ba7b'
  is: '0'
  says: the holder has never used permit
  for:
  - notes
- id: deploy
  tx: '0x7d1eef7204cfbca5fe4234c7e27f16c74b5d4196cbdadcf1cb9e7032e505c1e6'
  to: null
  ok: true
  says: the deployment transaction succeeded
  for:
  - evidence-3
- id: mint-log
  logs: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 19440099
  to: 19440099
  has: 34407a90c821265e5b4b073996ffec88ef56ba7b
  says: at deployment the token minted its supply to that account
  for:
  - evidence-3
- id: owner
  call: '0x77f1ac8f60215846f04d5f824d80c33614cb9d53'
  fn: owner()(address)
  is: '0xcCfe064D2f51e83b99c666c33091ABDbE81344d8'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0xccfe064d2f51e83b99c666c33091abdbe81344d8'
  is: empty
  says: the owner's account has no code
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
- who: r-77f1ac8f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: ERC404 404casino permit ecrecover-only (ERC404.sol 384, 408-412), approve open
    (200); one holder (EIP-7702 delegated) holds all 10,000. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: erc404example-77f1ac8f-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "81a0b30baf9f373eae61191b5f5bb822de3e7103da6afba6ca62f7fd81080ef2"
related: []
---

## What happens

The 404casino token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. One account holds all 10,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0x77f1ac8f60215846f04d5f824d80c33614cb9d53#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x77f1ac8f60215846f04d5f824d80c33614cb9d53#code) sets the caller's own allowance directly, with no signature.
- [The deployment](https://etherscan.io/tx/0x7d1eef7204cfbca5fe4234c7e27f16c74b5d4196cbdadcf1cb9e7032e505c1e6) minted all 10,000 tokens to one account, which still holds them.

## Reviewer notes

### Mechanism

ERC404Example inherits ERC404 and Ownable. permit (ERC404.sol lines 360-416) checks the deadline, refuses values in the ERC-721 id range and a zero spender, hashes the EIP-712 permit with the holder's next nonce, calls ecrecover with all remaining gas (line 384), reverts unless the recovered address is non-zero and equals owner_ (line 408), and sets that holder's allowance (line 412). There is no ERC-1271 branch. approve (lines 161-172) sends any value outside the ERC-721 id range to erc20Approve, which sets allowance[msg.sender][spender] with no signature (line 200), so the same act stays open by a direct call. At block 26,438,999 the token is 404casino, totalSupply is 10,000 tokens (18 decimals), no ERC-721 is minted, and 0x34407a90...ba7b, the constructor's mint recipient, holds the whole supply; its account holds an EIP-7702 delegation, which still recovers under the change, and its permit nonce is 0. owner() is 0xccfe...44d8, an account without code; its only owner-only function here is setERC721TransferExempt, besides the Ownable transfers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 360-416) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called through the Solidity builtin with all remaining gas, no fixed gas amount.
- Ruled out: a second signed path: permit holds the only ecrecover in the source (line 384); minting happens only in the constructor.
- Ruled out: implementation code unused on its own: not a proxy; the constructor minted the supply at this address (deployment transaction 0x7d1e...c1e6, block 19,440,099) and one account holds it at the block.
- Ruled out: a rechecked signature: a permit takes effect at once and the holder can reset the allowance with approve without migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
