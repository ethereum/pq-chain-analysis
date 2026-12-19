---
id: contract-91100d71-7702-own-key-only
format: 2
title: Account's own-key-only deploy logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x91100d7190cbf009c865bab081cdc4c924a37443"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x91100d7190cbf009c865bab081cdc4c924a37443#code
  proxy_of:
  copies: 1
  family:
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
  code: '0x91100d7190cbf009c865bab081cdc4c924a37443'
  is: delegation
  target: '0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507'
  says: the account's code is an EIP-7702 delegation to unverified deploy logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x91100d7190cbf009c865bab081cdc4c924a37443'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91100d7190cbf009c865bab081cdc4c924a37443'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel-deploy
  bytecode: '0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507'
  has: 631030a4f914
  says: the dispatcher compares the call's selector with 0x1030a4f9, the deploy entry
  for:
  - what
- id: sel-nonce
  selector: '0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507'
  fn: deployNonce()
  says: the logic keeps a deploy nonce
  for:
  - what
- id: own
  bytecode: '0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507'
  has: 5b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461027f576040517f08c379a0
  says: ADDRESS is compared (EQ) with a returned address; otherwise the call reverts with an error string
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507'
  has: 42616420454f41207369676e6174757265
  says: the code holds the revert text 'Bad EOA signature'
  for:
  - evidence-1
- id: self
  bytecode: '0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461028357
  says: ADDRESS is compared (EQ) with CALLER, and the code jumps ahead when they match
  for:
  - evidence-2
  - what
- id: create
  bytecode: '0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507'
  has: 34f0
  says: the code runs CREATE with CALLVALUE as the endowment
  for:
  - evidence-2
- id: no-1271
  selector: '0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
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
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS (the CREATE included); checks ok at 26650000"
  claims: "93673e55feb2913a0ca4048d976b00a05aa0248a3d605f32e8e3dff71688937f"
related: []
---

## What happens

This account delegates to logic that deploys a contract from the account when the account calls itself or when a signature recovers the account itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds no ETH.

## Evidence

- The [logic](https://etherscan.io/address/0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with 'Bad EOA signature' otherwise.
- Without a signature, it deploys only when the [account](https://etherscan.io/address/0x91100d7190cbf009c865bab081cdc4c924a37443) calls itself; the new contract gets the call's ETH.
- The [account](https://etherscan.io/address/0x91100d7190cbf009c865bab081cdc4c924a37443) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xeb52c3ef (unverified, 3,468 bytes). The entry 0x1030a4f9 skips the signature when CALLER == ADDRESS (EQ at pc 0x0179); otherwise it hashes ADDRESS, deployNonce (slot 1) and the init code's hash with the eth-signed prefix, recovers the 65-byte signature and requires it to equal ADDRESS (EQ at pc 0x0240), else 'Bad EOA signature'. It then runs CREATE with CALLVALUE (pc 0x028b), stores deployedContract and bumps the nonce; a second deploy reverts 'Already deployed'. It authorises contract creation only. No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507)
- the delegate 0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x91100d7190cbf009c865bab081cdc4c924a37443: not verified
- Sourcify/Blockscout/Routescan for 0xeb52c3ef5e8f7e9ac79940da68331ab6a60fb507: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the disassembly and text constants of the delegate's runtime code at block 26,650,000; selectors: 0x1030a4f9, deployNonce(), deployedContract().
- Ruled out: funds at stake through this logic: it moves only the call's own ETH into the new contract, and the account holds none.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS (the CREATE included). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
