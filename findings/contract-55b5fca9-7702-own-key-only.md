---
id: contract-55b5fca9-7702-own-key-only
format: 2
title: This account's funds lock if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  code: bytecode
  code_url: https://etherscan.io/address/0x55b5fca9275e65d7969ecf7928001761d09c8c8a#code
  copies: 3
  family: '0x1027334d9e10be1dd3e1409c2e9645a6c8a540807742ad2d77b5c948d64627d4'
value:
  usd: 298
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds or switch to logic with another key, before this account
  takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  is: delegation
  target: '0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794'
  says: the account's code is an EIP-7702 delegation to 0x09b2fcb8
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  is: 603
  says: the account has sent or authorized 603 times
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  is: '164927434487719131'
  says: the account holds 0.1649 ETH
  for:
  - evidence-3
  - whose
- id: own1271
  call: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  data: '0x1626ba7ee337d07f421c8cb56dc965acfd2c77c794230e91a9cf5954ee0efa638e89341900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041079dea444f1817260baeef08f137807ec4b15b65b04274bdf439a2b33bce811c1197481987db71353ffdd89debdd5830680ad9c103f515d3eb9f1c7a7159572c1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization, nonce
    602)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other1271
  call: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  data: '0x1626ba7ee337d07f421c8cb56dc965acfd2c77c794230e91a9cf5954ee0efa638e89341900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041a45800b4aa9b2108c8f659d0ce1d52689b1279a23826a365bab2711f4f4a85ee199cd7c694a220930984df53b2f1a5f4a1b8917059dea269c4b804b4c41a60da1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - evidence-1
  - what
- id: authtx
  tx: '0xd40797cae46cb42a45e3f5ca715e6412b4e4214c635a1b426856ce10e69cc7f5'
  ok: true
  says: the transaction that carried the account's EIP-7702 authorization and a call it signed
  for:
  - evidence-1
- id: ec
  bytecode: '0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile (address 1) with all remaining gas (GAS before STATICCALL)
  for:
  - evidence-2
- id: signed-exec
  bytecode: '0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794'
  has: 6001600160a01b038116301461224b5760405163bf18af43
  says: the signed mode of execute requires the recovered signer to equal the account's own address, else reverts
  for:
  - evidence-2
  - what
- id: stranger-exec
  call: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x0796d945'
  says: execute called by any other address is refused (NotEntryPointOrSelf)
  for:
  - what
- id: stranger-xfe
  call: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  data: '0xd691c964000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x1a4b3a04'
  says: executeFromExecutor called by any other address is refused (NotDelegationManager)
  for:
  - what
- id: stranger-redeem
  call: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  data: '0xcef6d2090000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000222222222222222222222222222222222222222200000000000000000000000055b5fca9275e65d7969ecf7928001761d09c8c8affffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041068c109ce94e3562b9a4dc854698ec51e7ebadab11cc5d332134a683409eb5667a5ac6e8420e41572116e355f8a57c692a88b5b666a7ebe7c631e6f88fef19f21c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x0796d945'
  says: redeemDelegations called by any other address is refused
  for:
  - what
- id: forged-delegation
  call: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  data: '0xcef6d2090000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000222222222222222222222222222222222222222200000000000000000000000055b5fca9275e65d7969ecf7928001761d09c8c8affffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041068c109ce94e3562b9a4dc854698ec51e7ebadab11cc5d332134a683409eb5667a5ac6e8420e41572116e355f8a57c692a88b5b666a7ebe7c631e6f88fef19f21c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x155ff427'
  says: the DelegationManager refuses a delegation from this account signed by another key (InvalidERC1271Signature)
  for:
  - what
- id: name
  call: '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Axiom EVM Delegate
  - '1'
  - '1'
  - '0x55b5fca9275e65d7969ecf7928001761d09c8c8a'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the delegate's EIP-712 domain names it Axiom EVM Delegate
  for:
  - notes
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
- who: r-55b5fca9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to the unverified Axiom EVM Delegate, which accepts only its own key''s
    signature; if it took that logic as real code its 0.165 ETH would lock. PQ-20, INFORMATIONAL (re-rated from
    LOW), funds-locked. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node calls show isValidSignature accepts only the account's own key and refuses another, strangers' execute/executeFromExecutor/redeemDelegations revert, and the signed mode compares the signer with ADDRESS"
  claims: "86228b1d221310c850e7bb5f0d3fc6a5dc775caa81a8da0ef80edb6b19b2a3d5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "c655db2b987d426db23a20e2238f4bac814f77c63dc653da86eced16c5850519"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. The logic accepts a signature only from the account's own key and refuses another key's. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x55b5fca9275e65d7969ecf7928001761d09c8c8a)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xd40797cae46cb42a45e3f5ca715e6412b4e4214c635a1b426856ce10e69cc7f5) and refuses another key's.
- Its [delegate](https://etherscan.io/address/0x09b2fcb8bd90193f3a82c9a7f06ccf1d23707794#code) is unverified bytecode that recovers signers and requires them to be the account itself.
- The [account](https://etherscan.io/address/0x55b5fca9275e65d7969ecf7928001761d09c8c8a) delegates to this code, has nonce 603 and holds 0.1649 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x09b2fcb8 (unverified; its EIP-712 domain names it Axiom EVM Delegate, a variant of MetaMask's DeleGator using EntryPoint 0.7 and DelegationManager 0xdb9b1e94). execute, redeemDelegations and the other state-changing entry points answer only the account itself or the EntryPoint; the signed mode of execute recovers a signature (precompile called with all remaining gas) and requires the signer to equal ADDRESS; executeFromExecutor answers only the DelegationManager, which asks a delegator with code through isValidSignature; validateUserOp answers only the EntryPoint and isValidSignature recovers and compares with the account. Under EIP-8151 the delegation still recovers. If the account took this logic as real code, ecrecover would return nothing for it, EIP-3607 would stop it sending, and no entry point accepts another key: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 path or second key: isValidSignature accepts only the account's own key; a stranger's calls to execute, executeFromExecutor and redeemDelegations revert; the DelegationManager refuses a delegation signed by another key.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL); the recoveries in the trace window all recovered this account itself.
- Ruled out: unused address: the account holds 0.1649 ETH and signed its EIP-7702 authorization at block 26,430,449. Three other addresses delegate to the same code; they are their own rows.
- Ruled out: the family's replay (0xe06e2685…) is another account's transaction and is not cited here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
