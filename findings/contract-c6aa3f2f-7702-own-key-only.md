---
id: contract-c6aa3f2f-7702-own-key-only
format: 2
title: Account's own-key-only relayed logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xc6aa3f2fc0600c42241d0322e61d6c57d33dcf8e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc6aa3f2fc0600c42241d0322e61d6c57d33dcf8e#code
  proxy_of:
  copies: 2
  family: '0x0fbdb826d0ad15436dc0396fd7de57943449febf4312885fe6a09a99eee1686f'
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
  code: '0xc6aa3f2fc0600c42241d0322e61d6c57d33dcf8e'
  is: delegation
  target: '0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa'
  says: the account's code is an EIP-7702 delegation to unverified relayed batch logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xc6aa3f2fc0600c42241d0322e61d6c57d33dcf8e'
  is: 9
  says: 'the account''s transaction nonce is 9: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6aa3f2fc0600c42241d0322e61d6c57d33dcf8e'
  is: '30000000000000'
  says: the account holds 0.00003 ETH
  for:
  - evidence-3
- id: sel-exec
  selector: '0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa'
  fn: execute((address,uint256,bytes)[],uint256,bytes)
  says: the logic has the signed batch entry execute(calls, deadline, signature)
  for:
  - what
- id: sel-ctl
  selector: '0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa'
  fn: controller()
  says: the logic exposes a controller
  for:
  - evidence-2
- id: ctl
  bytecode: '0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa'
  has: 7f000000000000000000000000970868ec024d0e4e79971bc982e58e0a8527d6331614610162576040516359907813
  says: a value is compared (EQ) with the fixed address 0x970868ec…; otherwise the call reverts with error 0x59907813
  for:
  - evidence-2
  - what
- id: key
  bytecode: '0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa'
  has: 5b305f818152600260205260
  says: ADDRESS is pushed and stored as the key of a mapping at slot 2
  for:
  - what
- id: own
  bytecode: '0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa'
  has: 5b9050836001600160a01b0316816001600160a01b03161461028957604051638baa579f
  says: a returned address is compared (EQ) with a value kept on the stack; otherwise the call reverts with InvalidSignature()
    (0x8baa579f)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa'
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == the immutable controller together with a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "4db4144551f658c4a3f1d62d331655eefffb4e47e3548263f580b89eb7e6db77"
related: []
---

## What happens

This account delegates to batch logic that a fixed controller submits; the batch runs only with a signature recovering the account itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; the account holds almost nothing.

## Evidence

- The [logic](https://etherscan.io/address/0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa#code) (unverified) compares the recovered signer with the account and reverts with InvalidSignature otherwise.
- Only a fixed [controller](https://etherscan.io/address/0x970868ec024d0e4e79971bc982e58e0a8527d633) may submit a batch; it relays the account's signature and cannot sign for it.
- The [account](https://etherscan.io/address/0xc6aa3f2fc0600c42241d0322e61d6c57d33dcf8e) delegates to this logic, has nonce 9 and holds 0.00003 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x8d47d672 (unverified, 3,740 bytes). execute((address,uint256,bytes)[],uint256,bytes) 0x143ca9b0 requires CALLER == the immutable controller 0x970868ec024d0e4e79971bc982e58e0a8527d633 (pc 0x0145, else 0x59907813), checks the deadline against TIMESTAMP (pc 0x0165), reads the nonce at mapping slot 2 keyed by ADDRESS (pc 0x0184), hashes an EIP-712 digest and compares the recovered signer with the kept value (EQ at pc 0x026c), else InvalidSignature (0x8baa579f). The decompiled code reads this as require(recovered == address(this)). Selectors: execute, nonces(address), eip712Domain(), controller(). No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa)
- the delegate 0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xc6aa3f2fc0600c42241d0322e61d6c57d33dcf8e: not verified
- Sourcify/Blockscout/Routescan for 0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Read: the disassembly and a decompilation of the delegate's runtime code at block 26,650,000.
- Ruled out: the controller as a signer: it is only the allowed CALLER; the signature check is separate.
- Copies: 2 accounts delegate to 0x8d47d67292574a3d8d01e5e0a79495fb3bb540fa at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == the immutable controller together with a signature recovering ADDRESS (the account). The other write is the reentrancy slot. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).
