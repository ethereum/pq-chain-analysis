---
id: udi-d41bf727-signed-shortcut-lost
format: 2
title: UpDownInfinity holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  name: UDI
  code: verified
  code_url: https://etherscan.io/address/0xd41bf7278afe7fe5564a0ebe225493841208579e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe550f6decced9a853ec41fddbaa6f408ce2f9999'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set allowances for the owner's tokens with approve, not permit, once the owner's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: name()(string)
  is: UpDownInfinity
  says: the token's name is UpDownInfinity
  for:
  - what
- id: recover
  source: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  file: UDI.sol
  line: 4099
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  file: UDI.sol
  lines:
  - 4099
  - 4104
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  file: UDI.sol
  lines:
  - 426
  - 429
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0xE550F6DEcCeD9a853ec41fdDBaA6F408ce2F9999'
  is: true
  says: a direct approve call from the holder succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: trading
  call: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: tradingEnabled()(bool)
  is: false
  says: trading is disabled at the block
  for:
  - evidence-3
  - what
- id: lock
  source: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  file: UDI.sol
  lines:
  - 4255
  - 4256
  has: revert("Trading locked");
  says: while trading is disabled, every transfer that is not a mint or to the owner reverts
  for:
  - what
- id: owner
  call: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: owner()(address)
  is: '0xE550F6DEcCeD9a853ec41fdDBaA6F408ce2F9999'
  says: the owner at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0xe550f6decced9a853ec41fddbaa6f408ce2f9999'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: supply
  call: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: totalSupply()(uint256)
  is: '117100105000000000000000000'
  says: 117,100,105 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner-balance
  call: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xE550F6DEcCeD9a853ec41fdDBaA6F408ce2F9999'
  is: '117100105000000000000000000'
  says: the owner holds the whole supply
  for:
  - action
  - evidence-3
  - what
  - whose
- id: owner-nonce
  call: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  fn: nonces(address)(uint256)
  args:
  - '0xE550F6DEcCeD9a853ec41fdDBaA6F408ce2F9999'
  is: 0
  says: the owner has never used permit
  for:
  - notes
- id: deployed
  code: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  at: 23306334
  is: empty
  says: no code at the address before block 23,306,335
  for:
  - notes
- id: mint-log
  logs: '0xd41bf7278afe7fe5564a0ebe225493841208579e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23306335
  to: 23306335
  count: 1
  says: 'one Transfer at deployment: the mint of the supply'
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
- who: r-d41bf727, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UDI, an ERC-20 token with an ECDSA-only permit. The owner''s account holds the whole supply and trading
    is off. PQ-19, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. Trading off, owner holds all of it."
  claims: "91d195b9379de006fd5400fd714f74104a61c869b231310e2fde87c6442edbcc"
related: []
---

## What happens

UpDownInfinity sets an allowance when the holder calls approve or an ECDSA-signed permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Trading is locked at the block, and the owner holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xd41bf7278afe7fe5564a0ebe225493841208579e#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xd41bf7278afe7fe5564a0ebe225493841208579e#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xd41bf7278afe7fe5564a0ebe225493841208579e#readContract) has trading disabled, and its owner holds all 117,100,105 tokens.

## Reviewer notes

### Mechanism

UDI inherits OpenZeppelin v5 ERC20Permit and does not override permit or approve. permit (UDI.sol, lines 4082-4105) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (line 855), reverts unless the signer equals the owner argument (line 4100) and sets that owner's allowance (line 4104). There is no ERC-1271 branch. approve (lines 426-430) sets the caller's own allowance with no signature. UDI's _update (lines 4254-4262) reverts every transfer that is not a mint or to the owner while tradingEnabled is false; the owner can call enableTrading (lines 4238-4241). At block 26,438,999 tradingEnabled is false, owner() is 0xe550...9999, an account without code, and it holds the whole supply of 117,100,105 tokens minted in the constructor; its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 4082-4105) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls the ecrecover builtin with all remaining gas (line 855), no fixed gas amount.
- Ruled out: a second signed path: the only recovery in the source is ECDSA's, reached only from permit; enableTrading, disableMaxWallet and renounceOwnership are owner-only calls with no signature.
- Ruled out: a closed path: trading is locked, but approve and permit do not pass through _update, and the owner, a live account without code, can enable trading at any time.
- Ruled out: use: the contract was deployed at block 23,306,335 (no code at 23,306,334); its logs in that block are the ownership transfer to 0xe550...9999 and the mint of the whole supply to it, and the owner's permit nonce is 0. Lead not re-read here (wide log scans are refused): no later transaction or log.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
