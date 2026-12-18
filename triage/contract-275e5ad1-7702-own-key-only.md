---
id: contract-275e5ad1-7702-own-key-only
format: 2
title: Hub-relayed account can no longer act if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x275e5ad168cbb2a3aa7c878e513f1e0df6407194"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x275e5ad168cbb2a3aa7c878e513f1e0df6407194#code
  proxy_of:
  copies: 11
  family: '0xa5e71b3b38ae1b675b324fc7910cdd6a63c5bd57adc92809106e53cdebf4a758'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x275e5ad168cbb2a3aa7c878e513f1e0df6407194'
  is: delegation
  target: '0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab'
  says: the account's code is an EIP-7702 delegation to an unverified hub-and-delegate executor
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x275e5ad168cbb2a3aa7c878e513f1e0df6407194'
  is: 3
  says: 'the account''s transaction nonce is 3: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x275e5ad168cbb2a3aa7c878e513f1e0df6407194'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: signer
  bytecode: '0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab'
  has: '565b73ffffffffffffffffffffffffffffffffffffffff161461087b576040517f08c379a0'
  says: 'the code compares two addresses and otherwise prepares a revert with a reason'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hub
  bytecode: '0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab'
  has: '7f000000000000000000000000ca7dd0135fb60af33d0d29babd45fc193ec2b2ab73ffffffffffffffffffffffffffffffffffffffff163073'
  says: 'the code compares its own deployment address with ADDRESS'
  for:
  - evidence-1
- id: size
  bytecode: '0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab'
  has: '5f5f823b905060178114610a7957'
  says: 'the code compares an account''s EXTCODESIZE with 23'
  for:
  - evidence-2
  - what
- id: caller
  bytecode: '0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab'
  has: '7f000000000000000000000000ca7dd0135fb60af33d0d29babd45fc193ec2b2ab73ffffffffffffffffffffffffffffffffffffffff163373'
  says: 'the code compares its own deployment address with CALLER'
  for:
  - action
  - evidence-2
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
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: refuted
  note: "not affected: the delegate also runs any call the hub sends (0xd1d089c9 checks only that the caller is the hub, offsets 0xf4c-0xf63, then calls at 0x10ca), and the hub runs any call for its stored owner (0x1f29fc25, owner check 0x2ad-0x2f8, call at 0x4ab), so the account logic accepts the hub owner as well as the account's own key"
related: []
---

## What happens

This account runs an unverified hub executor through an EIP-7702 delegation, which keeps working. The hub acts for the account only on a signature recovering the account and only while it is delegated. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab#code) at its hub address checks that the recovered signer is the account it acts for.
- The [same code](https://etherscan.io/address/0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab#code) requires that account's code to be a 23-byte delegation, and runs account-side calls only from the hub.
- The [account](https://etherscan.io/address/0x275e5ad168cbb2a3aa7c878e513f1e0df6407194) delegates to this logic, has nonce 3 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab (bytecode only, 10,712 bytes), which is also the hub. Read from a disassembly: the signed entries 0x32e1505d and 0xd1d089c9 run only at the hub (ADDRESS == the immutable hub, pc 0x608-0x657), require the user account's code to be 23 bytes (EXTCODESIZE at pc 0xa66), recover a signer (STATICCALL at pc 0x1729) and require it to equal the user argument (pc 0x825-0x840); the hub then calls the account, whose side requires CALLER == hub (pc 0xf12-0xf67). As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it, the 23-byte check would fail, and EIP-3607 would stop it sending, so it could no longer act through this logic. 11 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab)
- the delegate 0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x275e5ad168cbb2a3aa7c878e513f1e0df6407194: not verified
- Sourcify/Blockscout/Routescan for 0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key at the account: the hub compares the recovered signer with the account argument, and account-side calls need CALLER == hub.
- Copies: 11 accounts delegate to 0xca7dd0135fb60af33d0d29babd45fc193ec2b2ab at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The recovered signer is compared with the account argument at the hub, not with address(this) at the account; the record judges this the same as own-key-only.
- An owner in slot 0 with changeOwner (0xa6f9dae1) exists; the classification holds it is meaningful only at the hub and gates nothing at the account. Not traced further.
