---
id: acctoke-7993a574-signed-shortcut-lost
format: 2
title: Staked TOKE vote delegation by signature stops for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses signed delegation only by moving its account to real code; delegate stays open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  name: AccToke
  project: tokemak
  code: verified
  code_url: https://etherscan.io/address/0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell stakers that delegateBySig stops once their account takes real code, and to call delegate directly
  instead.
evidence_level: source
checks:
- id: delegatebysig
  source: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 154
  - 162
  has: _delegate(signer, delegatee);
  says: delegateBySig checks the expiry, recovers the signer with ECDSA.recover, checks its nonce and delegates
    the signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is an invalid signature, so the recovery reverts
  for:
  - justification
  - what
- id: delegate
  source: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 139
  - 141
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-dbs
  selector: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - what
- id: sel-delegate
  selector: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  fn: delegate(address)
  says: the runtime code has delegate
  for:
  - what
- id: name
  call: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  fn: name()(string)
  is: Staked Toke
  says: the token's name is Staked Toke
  for:
  - what
- id: supply
  call: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  fn: totalSupply()(uint256)
  is: '0'
  says: no staking points exist at the block
  for:
  - what
- id: paused
  call: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: team
  source: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  file: src/staking/AccToke.sol
  line: 2
  has: Copyright (c) 2023 Tokemak Foundation
  says: the verified source names the Tokemak Foundation
  for:
  - project
  - what
- id: registry
  call: '0xb20193f43c9a7184f3cbed9bad59154da01488b4'
  fn: accToke()(address)
  is: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  says: the system registry this contract was built with names it its accToke
  for:
  - project
- id: sysreg
  call: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  fn: getSystemRegistry()(address)
  is: '0xb20193f43c9a7184f3cbed9bad59154da01488b4'
  says: the contract's system registry
  for:
  - notes
- id: toke-bal
  call: '0x2e9d63788249371f1dfc918a52f8d799f4a38c94'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  is: '0'
  says: the contract holds no TOKE
  for:
  - notes
- id: toke-addr
  call: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  fn: toke()(address)
  is: '0x2e9d63788249371f1dfc918a52f8d799f4a38c94'
  says: the staked token
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  is: '0'
  says: the contract holds no WETH
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: no-transfer
  source: '0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9'
  file: src/staking/AccToke.sol
  lines:
  - 81
  - 88
  has: revert TransfersDisabled();
  says: transfer and transferFrom always revert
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
- who: r-7993a574, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tokemak AccToke (staked TOKE, named by Tokemak''s system registry): delegateBySig accepts only
    the holder''s ECDSA signature (no ERC-1271); delegate stays open. Nothing staked at the block, not paused. permit
    left off the card since transfers always revert. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "ad3161a009241f82de4b2655db52de51b6dd8233f26b8ba4b7dc4222ca8ec614"
related: []
---

## What happens

Tokemak's staked TOKE lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. Nothing is staked at the block, and staking is not paused. A holder whose account takes real code loses signed delegation and keeps delegate; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x7993a5740916234eec5f9ef44f5bcf67c7d00aa9#code) delegates for the address an ECDSA signature recovers; delegate needs no signature.

## Reviewer notes

### Mechanism

delegateBySig (OpenZeppelin ERC20Votes, lines 146-163) checks the expiry, recovers the signer with ECDSA.recover, requires the nonce to match the signer's and moves the signer's votes. ECDSA.recover (lines 152-154) reverts when ecrecover returns zero, which is what EIP-8151 returns for an account with real code. There is no ERC-1271 branch and no pause guard on this path. delegate (lines 139-141) does the same for the caller with no signature. permit (draft-ERC20Permit, lines 58-67) also recovers with ECDSA only, but the allowance it sets is of no use: transfer and transferFrom always revert (AccToke lines 81-88); approve stays open as a direct call. At the block, paused() is false, totalSupply is 0, and the contract holds 0 TOKE, 0 WETH and 0 ETH. The Tokemak system registry at 0xb20193f43c9a7184f3cbed9bad59154da01488b4 returns this address from accToke().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig and permit have none (ERC20Votes lines 146-163, draft-ERC20Permit lines 58-67).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards all gas (ECDSA line 152).
- Ruled out: a signature held and relied on later by another party: delegateBySig and permit use the signature in the same call.
- Ruled out: a lost right: transfers are disabled, so permit grants nothing usable, and unstake, extend, stake and collectRewards act for msg.sender with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
