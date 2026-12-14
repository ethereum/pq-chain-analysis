---
id: token-1ec7d8d3-signed-shortcut-lost
format: 2
title: RIAL holders whose accounts take real code lose permit and permitTransfer
status: confirmed
severity: INFORMATIONAL
justification: Only the signed calls are lost, by moving to real code; approve and transfer still work, but approve
  cannot set zero.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x1ec7d8d3de7cb4be94a46592b990f820aef7467d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and permitTransfer stop once their account takes real code, and that approve cannot
  set zero.
evidence_level: source
checks:
- id: permit
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4345
  - 4365
  has: function permit(
  says: permit is a public entry that runs the signed path with doTransfer false (an allowance)
  for:
  - evidence-1
  - what
- id: permit-transfer
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4367
  - 4387
  has: function permitTransfer(
  says: permitTransfer is a public entry that runs the signed path with doTransfer true (a transfer)
  for:
  - evidence-1
  - what
- id: guards
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4398
  - 4401
  has: _checkAuthorized(spender);
  says: the signed path runs only when not paused and when both the holder and the spender are authorized
  for:
  - what
- id: recover
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  line: 4164
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the signed path recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4165
  - 4167
  has: revert ERC2612InvalidSigner(signer, owner);
  says: it reverts unless the recovered signer is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-transfer
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4168
  - 4170
  has: _transfer(owner, spender, value);
  says: permitTransfer moves the holder's tokens to the spender
  for:
  - evidence-1
  - what
- id: signed-approve
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4170
  - 4172
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-zero
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  line: 4402
  has: uint256 value = (valueWithMeta / _metaNumber) * _metaNumber;
  says: the signed path rounds the value down to whole tokens and has no check that it is above zero
  for:
  - evidence-2
  - justification
- id: approve
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4331
  - 4341
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-1
  - justification
  - what
- id: approve-min
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4335
  - 4338
  has: revert InvalidValue(value);
  says: approve reverts when the value is below one whole token, so it cannot set an allowance to zero
  for:
  - action
  - evidence-2
  - justification
- id: transfer
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4282
  - 4292
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-1
  - justification
  - what
- id: zero-recovery
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 763
  - 764
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  line: 787
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  has: 1626ba7e
  absent: true
  says: the token's code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  has: 20c13b0b
  absent: true
  says: the token's code holds no legacy isValidSignature selector
  for:
  - what
- id: paused
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: pause-switch
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4100
  - 4112
  has: _paused = false;
  says: an owner can pause and unpause the token
  for:
  - notes
- id: is-owner
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isOwner(address)(bool)
  args:
  - '0xd9b58f5c719a0730b5115faf506c3f82e52d3649'
  is: 'true'
  says: 0xd9b5...3649 is an owner of the token
  for:
  - notes
- id: owner-code
  code: '0xd9b58f5c719a0730b5115faf506c3f82e52d3649'
  is: empty
  says: that owner's account has no code
  for:
  - notes
- id: name
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: name()(string)
  is: Royal
  says: the token's name is Royal
  for:
  - what
- id: symbol
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: symbol()(string)
  is: RIAL
  says: the token's symbol is RIAL
  for:
  - what
- id: decimals
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: decimals()(uint8)
  is: '18'
  says: RIAL has 18 decimals
  for:
  - notes
- id: supply
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: totalSupply()(uint256)
  is: '100000020000999999998000000000000000000'
  says: about 1.0e20 RIAL exist (100,000,020,000,999,999,998 at 18 decimals)
  for:
  - notes
- id: bal-helper
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0cf3d1c9e3980acf1b311e1ecbe47597f6362f04'
  is: '100000000000997628888000000000000000000'
  says: 0x0cf3...2f04 holds 100,000,000,000,997,628,888 RIAL, all but 20,000,002,371,110 RIAL of the supply
  for:
  - notes
- id: helper-code
  code: '0x0cf3d1c9e3980acf1b311e1ecbe47597f6362f04'
  is: contract
  says: that holder is a contract
  for:
  - notes
- id: helper-token
  call: '0x0cf3d1c9e3980acf1b311e1ecbe47597f6362f04'
  fn: token()(address)
  is: '0x1eC7D8d3De7cB4bE94a46592b990f820AEf7467d'
  says: the holder contract is a helper wallet for this token
  for:
  - notes
- id: helper-owner
  call: '0x0cf3d1c9e3980acf1b311e1ecbe47597f6362f04'
  fn: isOwner(address)(bool)
  args:
  - '0xd9b58f5c719a0730b5115faf506c3f82e52d3649'
  is: 'true'
  says: the token's owner 0xd9b5...3649 is also an owner of that helper wallet
  for:
  - notes
- id: helper-transfer
  source: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  file: Token.sol
  lines:
  - 4445
  - 4459
  has: require(token.transfer(to, value));
  says: the helper wallet's owner moves its tokens with a direct transfer call
  for:
  - notes
- id: bal-71f0
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x71f0ceeb2f046b4d12b44714bd213378e116d9d1'
  is: '20000000100000000000000000000000'
  says: 0x71f0...d9d1 holds 20,000,000,100,000 RIAL
  for:
  - notes
- id: auth-71f0
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isAuthorized(address)(bool)
  args:
  - '0x71f0ceeb2f046b4d12b44714bd213378e116d9d1'
  is: 'true'
  says: 0x71f0...d9d1 is authorized
  for:
  - notes
- id: notowner-71f0
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isOwner(address)(bool)
  args:
  - '0x71f0ceeb2f046b4d12b44714bd213378e116d9d1'
  is: 'false'
  says: 0x71f0...d9d1 is not a token owner
  for:
  - notes
- id: code-71f0
  code: '0x71f0ceeb2f046b4d12b44714bd213378e116d9d1'
  is: empty
  says: 0x71f0...d9d1 has no code
  for:
  - notes
- id: bal-33d3
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33d35908403cb788a1009475c6b3a84b36894ed4'
  is: '1909999000000000000000000'
  says: 0x33d3...4ed4 holds 1,909,999 RIAL
  for:
  - notes
- id: auth-33d3
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isAuthorized(address)(bool)
  args:
  - '0x33d35908403cb788a1009475c6b3a84b36894ed4'
  is: 'true'
  says: 0x33d3...4ed4 is authorized
  for:
  - notes
- id: notowner-33d3
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isOwner(address)(bool)
  args:
  - '0x33d35908403cb788a1009475c6b3a84b36894ed4'
  is: 'false'
  says: 0x33d3...4ed4 is not a token owner
  for:
  - notes
- id: code-33d3
  code: '0x33d35908403cb788a1009475c6b3a84b36894ed4'
  is: empty
  says: 0x33d3...4ed4 has no code
  for:
  - notes
- id: bal-ddff
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xddff58d1f30ecd4727946d0fa6375b81602067d7'
  is: '61111000000000000000000'
  says: 0xddff...67d7 holds 61,111 RIAL
  for:
  - notes
- id: auth-ddff
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isAuthorized(address)(bool)
  args:
  - '0xddff58d1f30ecd4727946d0fa6375b81602067d7'
  is: 'true'
  says: 0xddff...67d7 is authorized
  for:
  - notes
- id: notowner-ddff
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isOwner(address)(bool)
  args:
  - '0xddff58d1f30ecd4727946d0fa6375b81602067d7'
  is: 'false'
  says: 0xddff...67d7 is not a token owner
  for:
  - notes
- id: code-ddff
  code: '0xddff58d1f30ecd4727946d0fa6375b81602067d7'
  is: empty
  says: 0xddff...67d7 has no code
  for:
  - notes
- id: bal-cfdf
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfdf4a98ccdcebacd1f58e91a6e01eb0663e5e7d'
  is: '300000000000000000000000'
  says: 0xcfdf...5e7d holds 300,000 RIAL
  for:
  - notes
- id: auth-cfdf
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isAuthorized(address)(bool)
  args:
  - '0xcfdf4a98ccdcebacd1f58e91a6e01eb0663e5e7d'
  is: 'true'
  says: 0xcfdf...5e7d is authorized
  for:
  - notes
- id: notowner-cfdf
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isOwner(address)(bool)
  args:
  - '0xcfdf4a98ccdcebacd1f58e91a6e01eb0663e5e7d'
  is: 'false'
  says: 0xcfdf...5e7d is not a token owner
  for:
  - notes
- id: code-cfdf
  code: '0xcfdf4a98ccdcebacd1f58e91a6e01eb0663e5e7d'
  is: delegation
  says: 0xcfdf...5e7d is an EIP-7702 delegated account
  for:
  - notes
- id: notowner-helper
  call: '0x1ec7d8d3de7cb4be94a46592b990f820aef7467d'
  fn: isOwner(address)(bool)
  args:
  - '0x0cf3d1c9e3980acf1b311e1ecbe47597f6362f04'
  is: 'false'
  says: the helper wallet is not a token owner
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
- who: r-1ec7d8d3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token (Royal, RIAL) 0x1ec7d8d3: permit and permitTransfer recover the signer with ECDSA.recover
    and act only if it equals the named holder; a zero recovery reverts. There is no ERC-1271 path. The direct approve
    and transfer do the same acts, but approve cannot set an allowance to zero. Owner 0xd9b5...3649 (no code) can
    pause; paused() is false at block 26438999, so the path is live. PQ-19 INFORMATIONAL notice. totalSupply is
    100,000,020,000,999,999,998 RIAL (18 decimals). Helper wallet contract 0x0cf3...2f04 holds 100,000,000,000,997,628,888
    RIAL. Four authorized accounts that are not token owners hold the other 20,000,002,371,110: 0x71f0...d9d1 20,000,000,100,000
    (no code), 0x33d3...4ed4 1,909,999, 0xcfdf...5e7d 300,000 (EIP-7702) and 0xddff...67d7 61,111. These five balances
    add up to the supply. value.usd is 0, so whose is null. A refuter objected; the author corrected the card, and
    the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish live ECDSA-only permits, surviving direct calls and approve's one-token minimum; no duplicate is filed."
  claims: "fb572ef1e4256b7a0f7a4f879fd5e77c10567649b909521947380989a63613b4"
related: []
---

## What happens

The Royal (RIAL) token lets an authorized holder approve or pay another authorized account by ECDSA signature, or directly with approve and transfer. It is not paused. A holder whose account takes real code loses the signed calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit and permitTransfer](https://etherscan.io/address/0x1ec7d8d3de7cb4be94a46592b990f820aef7467d#code) act only when ECDSA recovery returns the holder; approve and transfer need no signature.
- [approve](https://etherscan.io/address/0x1ec7d8d3de7cb4be94a46592b990f820aef7467d#code) rejects values below one whole token; permit can set an allowance to zero.

## Reviewer notes

### Mechanism

Token (cbdc.sol section of the flattened source) is an ERC20 with an owner set, an authorization list and a pause. permit and permitTransfer (lines 4345-4387) call _permitInternal, which requires the token unpaused and both the holder and the spender authorized (lines 4398-4401), records the value's meta part, rounds the value down to whole tokens (line 4402) and calls _permit. _permit checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 4164), reverts unless it equals the holder (4165-4167), then transfers to or approves the spender (4168-4172). Under EIP-8151 ecrecover returns zero for an account with real code; tryRecover reports zero as InvalidSignature (763-764) and recover reverts (787), so such a holder's signature never counts. The direct calls approve (4321-4343) and transfer (4271-4294) do the same acts for the caller under the same authorization, pause and meta checks, except that approve reverts below one whole token (4335-4338), so a holder with real code cannot clear an allowance to zero, only lower it to one token. An owner (0xd9b5...3649, no code) can pause or unpause (4100-4112). Of about 1.0e20 RIAL (18 decimals), a helper wallet contract holds all but 20,000,002,371,110 and is moved by direct transfer; four authorized accounts that are not token owners hold the rest.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the token's code, and the signed path recovers with ECDSA only.
- Ruled out: a closed path: the token is not paused at the block, and the signed path needs only authorization, the deadline and the holder's nonce.
- Ruled out: a rated issue: the recovery forwards all gas to the precompile, and no other party holds a signature this token checks later.
- Ruled out: a different act on the direct path: approve and transfer apply the same pause, authorization and meta checks as the signed path; the one difference is that approve rejects values below one whole token.
- Ruled out: the main holder losing anything: the helper wallet contract (0x0cf3...2f04) holds 100,000,000,000,997,628,888 RIAL and moves its tokens by a direct transfer from its owner.
- Ruled out: holders being only the helper: four authorized accounts that are not token owners hold the other 20,000,002,371,110 RIAL: 0x71f0...d9d1 (no code) 20,000,000,100,000, 0x33d3...4ed4 (no code) 1,909,999, 0xcfdf...5e7d (an EIP-7702 delegation) 300,000 and 0xddff...67d7 (no code) 61,111; with the helper these balances add up to the total supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
