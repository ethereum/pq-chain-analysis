---
id: batchexecutor-4532ff3d-7702-own-key-only
format: 2
title: Account's funds lock if it takes its BatchExecutor logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4532ff3d797538859a82e301c634b44a1e90aa87'
  name: BatchExecutor
  code: verified
  code_url: https://etherscan.io/address/0x51269e17b18424e76d216de363ea3bcb764b87d6#code
  copies: 2
  family: '0x828386f9d6efdb334c4ee0549b123edf00e03d0579dc1a06f5d90ecb1bb27e6a'
value:
  usd: 6609
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds to an account with another key, before giving
  it real code.
evidence_level: source
checks:
- id: deleg
  code: '0x4532ff3d797538859a82e301c634b44a1e90aa87'
  is: delegation
  target: '0x51269e17b18424e76d216de363ea3bcb764b87d6'
  says: the account's code is an EIP-7702 delegation to the verified BatchExecutor logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x4532ff3d797538859a82e301c634b44a1e90aa87'
  is: 2
  says: 'the account has nonce 2: an EOA that has sent transactions'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4532ff3d797538859a82e301c634b44a1e90aa87'
  is: '3662643681063557028'
  says: the account holds 3.66 ETH
  for:
  - evidence-3
- id: name
  source: '0x51269e17b18424e76d216de363ea3bcb764b87d6'
  file: BatchExecutor.sol
  line: 41
  has: contract BatchExecutor {
  says: the verified logic is BatchExecutor
  for:
  - name
  - what
- id: self
  source: '0x51269e17b18424e76d216de363ea3bcb764b87d6'
  file: BatchExecutor.sol
  line: 79
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: executeGroups runs only for the account itself
  for:
  - action
  - evidence-2
  - what
- id: self2
  source: '0x51269e17b18424e76d216de363ea3bcb764b87d6'
  file: BatchExecutor.sol
  line: 98
  has: if (msg.sender != address(this)) revert Unauthorized();
  says: executeGroup runs only for the account itself
  for:
  - evidence-2
  - what
- id: rec
  source: '0x51269e17b18424e76d216de363ea3bcb764b87d6'
  file: BatchExecutor.sol
  line: 202
  has: return ecrecover(hash, v, r, s);
  says: the sponsored batch's signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: own
  source: '0x51269e17b18424e76d216de363ea3bcb764b87d6'
  file: BatchExecutor.sol
  line: 136
  has: if (_recover(digest, authSig) != address(this)) revert BadSignature();
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: selfno
  call: '0x4532ff3d797538859a82e301c634b44a1e90aa87'
  data: '0xd1084123000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x82b42900'
  says: executeGroups reverts Unauthorized for a caller that is not the account
  for:
  - evidence-2
  - what
- id: selfok
  call: '0x4532ff3d797538859a82e301c634b44a1e90aa87'
  data: '0xd1084123000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4532ff3d797538859a82e301c634b44a1e90aa87'
  is: 0x
  says: executeGroups succeeds when the account calls itself
  for:
  - evidence-2
- id: badsig
  call: '0x4532ff3d797538859a82e301c634b44a1e90aa87'
  data: '0xc136429d00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcf11111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x5cd5d233'
  says: a sponsored batch whose signature recovers to another address reverts BadSignature
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4532ff3d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-20; the author lowered the old LOW and set impact funds-locked).
    The account (nonce 2, 3.66 ETH) delegates by EIP-7702 to BatchExecutor, which runs a batch only when the account
    calls itself or a signature recovers to the account, with no ERC-1271 path or stored key; taken as real code,
    the logic would lock its ETH. Name BatchExecutor added with a check. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sponsored batches need ecrecover == address(this) (BatchExecutor.sol:136, 202), unsigned batches need msg.sender == address(this) (79, 98); delegation and 3.66 ETH read on node"
  claims: "12b2949d5fdc7d41e34f970916a55f39a07182399be20776697a23b2ed7470a5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "5264668fe91881da518df915634f09b8d8a4dd3454bc9b2c3222da0c3e8b7e26"
related: []
---

## What happens

This account runs BatchExecutor logic through an EIP-7702 delegation, which keeps working. A batch runs only when the account calls itself, or when a sponsor submits a signature that recovers to the account itself. As real code it could neither sign nor send: its funds would lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x51269e17b18424e76d216de363ea3bcb764b87d6#code) runs a sponsored batch only when ecrecover returns the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x51269e17b18424e76d216de363ea3bcb764b87d6#code) runs only when the caller is the account itself.
- The [account](https://etherscan.io/address/0x4532ff3d797538859a82e301c634b44a1e90aa87) is delegated to this logic and holds 3.66 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 indicator to BatchExecutor 0x5126...87d6 (verified, no owner, no upgrade path). executeGroups (lines 75-95) and executeGroup (lines 97-109) revert unless msg.sender == address(this): only the account's own transaction reaches them. executeGroupsSponsored (lines 113-140) lets anyone submit, but builds an EIP-712 digest and requires _recover(digest, authSig) == address(this) (line 136); _recover calls the ecrecover precompile through Solidity, forwarding all gas (line 202). Storage holds only usedNonces; there is no stored key and no isValidSignature. receive() only accepts ETH. As a delegation the account keeps signing under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, so sponsored batches fail, and EIP-3607 stops it sending, so executeGroups cannot be reached: its 3.66 ETH would lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: erc1271 or stored key: the logic stores only usedNonces (line 48) and has no isValidSignature; the recovered address is compared with address(this) only (line 136).
- Ruled out: direct-path: executeGroups reverts Unauthorized for any caller but the account (call from 0x19e7...ff2a); with the account itself as caller it returns.
- Ruled out: breaks-by-itself: the recovery is Solidity's ecrecover, which forwards all gas; no fixed gas amount. The dossier lists no replays and no recent use (0 calls in 90 days).
- Ruled out: unused-implementation: the address is an EOA with nonce 2 holding 3.66 ETH, not the logic contract; the dossier says 3 addresses share this code but lists none, so no copy is named here.
- Ruled out: old card: filed LOW with impact liveness; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
