---
id: contract-81a3c5f7-7702-own-key-only
format: 2
title: Account logic that accepts only its own key fails once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81a3c5f7aed0aa75f53a1d4f504da779257c4856'
  code: decompiled
  code_url: code/0x6d6917ccb54bbfe658c864d8296149271fdcf449a3da9ac377607046af870acd.sol
  copies: 2
  family: '0xfa91b68b182bacf73d99f0f18d477c53af90de54d275e70b6d7e6092a618119b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the account's funds out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x81a3c5f7aed0aa75f53a1d4f504da779257c4856'
  is: delegation
  target: '0xe490622208b1ee69f292e71072dccc4c32eed06c'
  says: the account's code is an EIP-7702 delegation to 0xe490622208b1ee69f292e71072dccc4c32eed06c
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x81a3c5f7aed0aa75f53a1d4f504da779257c4856'
  is: '29282811602852'
  says: the account holds 0.0000293 ETH
  for:
  - action
  - evidence-2
  - what
- id: ecr
  bytecode: '0xe490622208b1ee69f292e71072dccc4c32eed06c'
  has: 5f6001888888886040515f8152602001604052604051610b3994939291906113c8565b6020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) by STATICCALL with all gas (GAS before STATICCALL)
  for:
  - evidence-1
  - what
- id: cmp1
  bytecode: '0xe490622208b1ee69f292e71072dccc4c32eed06c'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610259576040517fc8c18cc7
  says: the code compares an address with its own address (ADDRESS, mask, EQ) and otherwise reverts with error 0xc8c18cc7
    (first site)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp2
  bytecode: '0xe490622208b1ee69f292e71072dccc4c32eed06c'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610544576040517fc8c18cc7
  says: the code compares an address with its own address (ADDRESS, mask, EQ) and otherwise reverts with error 0xc8c18cc7
    (second site)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0xe490622208b1ee69f292e71072dccc4c32eed06c'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610724576040517fccf8bb19
  says: the code compares CALLER with its own address and otherwise reverts with error 0xccf8bb19
  for:
  - action
  - what
- id: no1271
  selector: '0xe490622208b1ee69f292e71072dccc4c32eed06c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: tracker
  call: '0x81a3c5f7aed0aa75f53a1d4f504da779257c4856'
  fn: NONCE_TRACKER()(address)
  is: '0x6d2902a3d5f28d7a45e02b849f8bb93a5395096c'
  says: the account's NONCE_TRACKER() returns 0x6d2902a3d5f28d7a45e02b849f8bb93a5395096c
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-81a3c5f7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''Recent use is not established'' contradicts the card''s 0 transactions in 90 days;
    the card should say the account is dormant (no calls in the 90 days to the block), as REFUTER.md asks for a
    dormant notice. (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 logic''s signed functions accept only the account''s
    own key; funds-locked as it holds ETH. Refuter''s one objection (dormant, per the activity facts) was fixed
    by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e9ea9f9ae915565998b2d81ccf0ee854266c8cae9822d50ca60e80943a66068a"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: two signed functions compare recovery with ADDRESS, a third requires CALLER==ADDRESS, no ERC-1271 or stored key; the dormancy line states the study's activity data."
  claims: "50083cf0653e384a2bdfb9307d06bd471b3c31b660ef82453aa8d2d310166ca0"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok, 1 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. 'its ETH would lock' stays true (the eth check reads 29,282,811,602,852 wei), and that amount rounds to $0, which the ruling rates liveness."
  claims: "3a146d38f7f8e8b944690e8752f5f2d6172e269ae9faed9c0dc16c0dac71bbc7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "b78c5d917873df7bc725d9d4ae0d41c0d84cbd87b6f8bc1b1819b2fe0e0bb197"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. Its two signed functions act only when ECDSA recovers the account's own address; a third acts only for the account. As real code it could not sign; its ETH would lock. It is dormant: no calls in the 90 days.

## Evidence

- The [delegate's code](https://etherscan.io/address/0xe490622208b1ee69f292e71072dccc4c32eed06c#code) recovers a signature with ECDSA and reverts unless the result is its own address.
- The [account](https://etherscan.io/address/0x81a3c5f7aed0aa75f53a1d4f504da779257c4856) delegates to that code and holds 0.0000293 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 61; a nonce also counts EIP-7702 authorizations) whose code is the EIP-7702 indicator to 0xe490622208b1ee69f292e71072dccc4c32eed06c, unverified code of 5,185 bytes (code hash 0x6d6917cc...0acd, matching the dossier). Its selectors: 0x39d180ad execute((bytes,address,uint256),address,bytes) by its 4-byte name, 0x5f1fd23a (unnamed, a batch), 0x8a81cf16 NONCE_TRACKER() and 0xa6d0ad61 execute((bytes,address,uint256)[]). The first two take a nonce from the tracker 0x6d2902a3d5f28d7a45e02b849f8bb93a5395096c (useNonce), recover the signature through an OpenZeppelin-style tryRecover (STATICCALL to precompile 1 with all gas), and compare the result with ADDRESS; a mismatch reverts with 0xc8c18cc7. The third requires CALLER == ADDRESS (revert 0xccf8bb19), so only the account's own transaction reaches it. There is no stored key and no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an account with real code, so both signed paths stop; an EIP-7702 delegation still recovers. An account with real code cannot send transactions (EIP-3607), so the self-only path closes too. Judged from the bytecode and a decompiler's reading.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: ERC-1271 or a second key: the isValidSignature(bytes32,bytes) selector is absent, and both signed paths compare only with ADDRESS.
- Ruled out: Fixed gas: the recovery STATICCALL is preceded by GAS, so it forwards all gas; nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: Direct path for others: 0xa6d0ad61 needs the account itself as caller.
- Ruled out: The dossier's example transaction 0xd9531e148549dc55c6596ac626f13fc6added52e68ca5b45487a8d57f0509166 (block 22,933,491) went to 0xd4bc53434c5e12cb41381a556c3c47e1a86e80e3 and touched Permit2 0x000000000022d473030f116ddee9f6b43ac78ba3; its recovery of this account is not shown to be this logic's, so it is not cited.
- Ruled out: Other copies: 3 more addresses run this delegate; this card is this address only.

- Settled: no check names the key holder, a person or an operator, as the card says; the header's value.usd is 0, so value.whose stays empty, and the card claims no owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed from re-run checks; the key-holder question settled as a scope note (see Checks).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 4 -> 2, every account on the delegate at block 26,438,999 (#3670).
