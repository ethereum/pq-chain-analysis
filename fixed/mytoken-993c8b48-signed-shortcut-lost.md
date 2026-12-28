---
id: mytoken-993c8b48-signed-shortcut-lost
format: 2
title: MyToken holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit but keeps approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x993c8b48088182611876ea5db21213e66f780350'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x993c8b48088182611876ea5db21213e66f780350#code
  copies: 1
  admin: '0xe19e85c73ff1b9570bc51c674934611dbf4f92b3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit, once your account has moved to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x993c8b48088182611876ea5db21213e66f780350'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x993c8b48088182611876ea5db21213e66f780350'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x993c8b48088182611876ea5db21213e66f780350'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x993c8b48088182611876ea5db21213e66f780350'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x993c8b48088182611876ea5db21213e66f780350'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000'
  says: the supply is 1,000,000 tokens
  for:
  - what
  - whose
- id: holder-balance
  call: '0x993c8b48088182611876ea5db21213e66f780350'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16e6eb252452c2051a71f830fc5e12ea32ae7eca'
  is: '1000000000000000000000000'
  says: one account holds the whole supply
  for:
  - what
  - whose
- id: holder-nonce
  nonce: '0x16e6eb252452c2051a71f830fc5e12ea32ae7eca'
  is: 0
  says: that account has never sent a transaction
  for:
  - what
- id: holder-code
  code: '0x16e6eb252452c2051a71f830fc5e12ea32ae7eca'
  is: empty
  says: that account has no code
  for:
  - notes
- id: permit-nonce
  call: '0x993c8b48088182611876ea5db21213e66f780350'
  fn: nonces(address)(uint256)
  args:
  - '0x16e6eb252452c2051a71f830fc5e12ea32ae7eca'
  is: '0'
  says: the holder has used no permit
  for:
  - what
- id: mint-log
  logs: '0x993c8b48088182611876ea5db21213e66f780350'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 22737084
  to: 22737084
  count: 1
  has: 16e6eb252452c2051a71f830fc5e12ea32ae7eca
  says: the deployment minted the supply to that account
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
- who: r-993c8b48, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''no permit has been used'' is backed only by the holder''s nonce; the card should say
    ''the holder has used no permit'' (or back the wider claim with an Approval-log or nonce check) (the card was
    edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MyToken, an ERC-20 token with an ECDSA-only permit; one account holds the whole supply. PQ-19, INFORMATIONAL.
    The refuter objected that ''no permit has been used'' rests on that holder''s nonce alone. The reader changed
    it to say that this holder has used none.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. One account holds the supply."
  claims: "440ba97336530625670a677f79fddffae6f416fda7dc89ca457c051a3da54195"
related: []
---

## What happens

MyToken lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. One account that never sent a transaction holds the whole supply; it has used no permit.

## Evidence

- [permit](https://etherscan.io/address/0x993c8b48088182611876ea5db21213e66f780350#code) recovers the signer with ECDSA and requires it to be the owner; approve needs no signature.

## Reviewer notes

### Mechanism

MyToken is OpenZeppelin 5 ERC20 with Ownable, ERC20Permit and ERC20FlashMint (MyToken lines 10-22). ERC20Permit.permit (lines 44-67) builds the EIP-712 digest, calls ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 148), and reverts unless the recovered address equals owner; then it sets the allowance. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts unless its wallet vouches in the same transaction. ERC20.approve (lines 126-130) sets the caller's allowance with no signature, so the act stays open. The constructor minted 1,000,000 JMTK to 0x16e6eb252452c2051a71f830fc5e12ea32ae7eca in the deployment transaction 0x2b568a30917bf9c1c7442e23f349bae84a649316fd83f2ba53b749ea67756aa4 (block 22737084); at block 26438999 that account still holds the whole supply, has nonce 0 and permit nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls only ECDSA.recover (ERC20Permit lines 61-64).
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover builtin, which forwards all available gas (ECDSA.sol line 148).
- Ruled out: other signature checks: flashLoan and the owner's mint take no signature, so nothing else here is affected.
- Ruled out: the holder already has real code: 0x16e6eb252452c2051a71f830fc5e12ea32ae7eca has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
