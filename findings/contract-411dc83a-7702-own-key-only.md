---
id: contract-411dc83a-7702-own-key-only
format: 2
title: This account's ERC-1271 signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account this logic as real code; its own signatures then stop
  counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x411dc83a9eb2a9c7893ecf6c32b57516eaa5f052'
  code: decompiled
  code_url: code/0xb26beec7aa81ff0bb18cc63d65f39fe4b24a368c6d8230ed0e62ace4ae4586d7.sol
  copies: 5
  family: '0x7a0f40ce8e7f28dc9a09b709907cf17804885f3fe6221e0ca9cdb945ee14507b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: delegation
  code: '0x411dc83a9eb2a9c7893ecf6c32b57516eaa5f052'
  is: delegation
  target: '0x9f74652dc68f7352f05bd585bcb7f197279cd50c'
  says: the account is an EIP-7702 delegation to the logic
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x411dc83a9eb2a9c7893ecf6c32b57516eaa5f052'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x411dc83a9eb2a9c7893ecf6c32b57516eaa5f052'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0x9f74652dc68f7352f05bd585bcb7f197279cd50c'
  has: 6020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: self-only
  bytecode: '0x9f74652dc68f7352f05bd585bcb7f197279cd50c'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b1561072a57631626ba7e
  says: the recovered address is compared with the account's own address before the ERC-1271 magic value is returned
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271-own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01009f74652dc68f7352f05bd585bcb7f197279cd50c'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: an account delegated to this logic answers yes for a signature by its own key
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-other
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01009f74652dc68f7352f05bd585bcb7f197279cd50c'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same account answers no for the same hash signed by another key
  for:
  - evidence-1
  - what
- id: coordinator
  call: '0x411dc83a9eb2a9c7893ecf6c32b57516eaa5f052'
  data: '0xf7f35c3e000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000411dc83a9eb2a9c7893ecf6c32b57516eaa5f05200000000000000000000000000000000000000000000000000000000'
  from: '0x9f74652dc68f7352f05bd585bcb7f197279cd50c'
  is: 0x
  says: the logic's coordinator address can make the account call another contract, with no signature
  for:
  - what
- id: not-coordinator
  call: '0x411dc83a9eb2a9c7893ecf6c32b57516eaa5f052'
  data: '0xf7f35c3e000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000411dc83a9eb2a9c7893ecf6c32b57516eaa5f05200000000000000000000000000000000000000000000000000000000'
  from: '0x6881482151ca8ff22a3b02876dce21a9dd55a82e'
  reverts_with: not coordinator
  says: any other caller, the coordinator's owner included, is refused
  for:
  - what
- id: withdraw-context
  call: '0x411dc83a9eb2a9c7893ecf6c32b57516eaa5f052'
  fn: withdrawETH(address,uint256)()
  args:
  - '0x6881482151ca8ff22a3b02876dce21a9dd55a82e'
  - '0'
  from: '0x6881482151ca8ff22a3b02876dce21a9dd55a82e'
  reverts_with: wrong context
  says: the owner's withdraw functions do not run at the account
  for:
  - notes
- id: owner
  call: '0x9f74652dc68f7352f05bd585bcb7f197279cd50c'
  fn: owner()(address)
  is: '0x6881482151ca8ff22a3b02876dce21a9dd55a82e'
  says: the coordinator's owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-411dc83a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegated to unverified logic whose ERC-1271 check accepts only a signature recovering
    the account''s own address, with no switch; if the account took that logic as real code its signatures would
    stop counting. INFORMATIONAL PQ-20 candidate; live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: self-only and erc1271-own/other show isValidSignature accepts only a signature recovering ADDRESS, live with no switch; delegation, nonce, 0 ETH and coordinator checks pass"
  claims: "85cf77841e791281fc54c85fa6a72cd1335b9e41fe7c6a848605721a20217d24"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed: 1271 yes only for the account own key, no for another; coordinator path signature-free and other callers refused; owner withdraws wrong context at the account; ETH 0; no duplicate."
  claims: "f01ec98ae8a020bca6980c2c82923f28e7ff426a2b4c9c6472afff9504762974"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "64442326cc9c8c638ee1c51a6d309b3d917985494c38abbff4976578245e6fd1"
related: []
---

## What happens

It delegates to logic whose ERC-1271 check, live with no switch, accepts only a signature recovering the account itself. As real code its key recovers nothing, so its signatures stop counting; the delegation keeps working. Its coordinator can still make it call without a signature. It holds no ETH.

## Evidence

- The [delegate logic](https://etherscan.io/address/0x9f74652dc68f7352f05bd585bcb7f197279cd50c#code) answers ERC-1271 with yes only when a signature recovers to the account's own address.
- The [account](https://etherscan.io/address/0x411dc83a9eb2a9c7893ecf6c32b57516eaa5f052) holds an EIP-7702 delegation to that logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0x9f74652d (unverified). In a delegated context the code serves isValidSignature, token receiver hooks and 0xf7f35c3e. isValidSignature takes a 65-byte signature, calls the ecrecover precompile with all remaining gas (offset 0x67f) and returns 0x1626ba7e only when the result equals ADDRESS (offset 0x6e3), else 0xffffffff; there is no stored key and no second signer. 0xf7f35c3e makes a call with data for the account when the caller is the logic's own address (its coordinator) and msg.value equals the value sent, so it never spends the account's ETH. The coordinator's owner functions (withdrawETH, withdrawERC20/721/1155, addCaller, transferOwnership) revert with 'wrong context' outside the coordinator's own address. Under EIP-8151 a delegation still recovers; as real code the account recovers nothing, every ERC-1271 answer is no, and EIP-3607 stops its own transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: a fixed gas amount: the precompile gets all remaining gas (GAS before STATICCALL), so nothing breaks while the account stays delegated.
- Ruled out: the coordinator's owner withdrawing the account's funds: withdrawETH on the account reverts with 'wrong context' (withdraw-context).
- Ruled out: a stored key or ERC-1271 of another signer: isValidSignature compares only with ADDRESS (self-only, erc1271-other).
- Ruled out: token holdings: Etherscan's token, NFT and ERC-1155 transfer lists and its transaction lists show nothing for the account up to the block; a lead only, so the card claims no ETH, not that it holds nothing.
- Ruled out: 61 other addresses run this code (the study's family); this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 62 -> 5, every account on the delegate at block 26,438,999 (#3670).
