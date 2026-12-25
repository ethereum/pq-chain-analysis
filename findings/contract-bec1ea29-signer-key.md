---
id: contract-bec1ea29-signer-key
format: 2
title: "Bridge pays out tokens on its owner key's one forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out all it holds; the owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9#code
  proxy_of: "0xa611c6085afe4b9bf8c08d28255314980f4fb5fb"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab"
value:
  usd: 17
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on withdrawals."
evidence_level: bytecode
checks:
- id: "impl"
  storage: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000a611c6085afe4b9bf8c08d28255314980f4fb5fb"
  says: "the EIP-1967 implementation slot points at 0xa611c608"
  for: [notes]
- id: "owner"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  fn: "owner()(address)"
  is: "0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab"
  says: "the owner is 0x4f29b3d3"
  for: [evidence-3]
- id: "signers"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  fn: "getSigners()(address[])"
  is: ["0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab"]
  says: "the signer set holds only the owner's account"
  for: [what, evidence-1, justification]
- id: "threshold"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  fn: "signaturesThreshold()(uint256)"
  is: "1"
  says: "one signature is enough"
  for: [what, evidence-1, justification]
- id: "ecdsa"
  bytecode: "0xa611c6085afe4b9bf8c08d28255314980f4fb5fb"
  has: "45434453413a20696e76616c6964207369676e6174757265"
  says: "the implementation recovers signatures with ECDSA ('ECDSA: invalid signature')"
  for: [what, evidence-1, action]
- id: "badsig"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  data: "0x94995fc4000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000003333333333333333333333333333333333333333abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000418b2ab76d6b07fef5aba06c3e7f12b8fbd48c18036ad4013c73a72a6515dea0b7142866e9fe8272aa22006707a9c4a48b18374d786c677a80e75c011eaa856b091b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x3333333333333333333333333333333333333333"
  reverts_with: "Signers: invalid signer"
  says: "a withdrawERC20 signed by a key outside the set is refused"
  for: [what, evidence-1]
- id: "withdraw"
  tx: "0xc1f2013cbfb1fc0cc4e74ba0d7f512e6396db7114502ff63963ae4e63130674c"
  to: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  ok: true
  says: "a user's signed withdrawERC20 succeeded"
  for: [evidence-2, what]
- id: "link"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"]
  is: "2196510000000000000"
  says: "the bridge holds 2.19651 LINK"
  for: [what]
- id: "shib"
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"]
  is: "5600000000000000000000"
  says: "the bridge holds 5,600 SHIB"
  for: [what]
- id: "rotate-owner"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  data: "0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111"
  from: "0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab"
  is: "0x"
  says: "the owner can add a signer"
  for: [evidence-3]
- id: "rotate-other"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  data: "0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can add a signer"
  for: [evidence-3]
- id: "upgrade-owner"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  data: "0x3659cfe6000000000000000000000000a611c6085afe4b9bf8c08d28255314980f4fb5fb"
  from: "0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab"
  is: "0x"
  says: "the owner can call upgradeTo"
  for: [evidence-3, justification, action]
- id: "upgrade-other"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  data: "0x3659cfe6000000000000000000000000a611c6085afe4b9bf8c08d28255314980f4fb5fb"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can upgrade"
  for: [evidence-3, justification]
- id: "deposit"
  tx: "0xc8c004968b71c1a776993421f99114bfa968872554ba4dcb5dc1f35672a482bd"
  to: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  ok: true
  says: "a user deposited tokens into the bridge"
  for: [whose]
- id: "signed-pay"
  call: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  data: "0x94995fc4000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000001e7b92351797e000000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000010920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004106fe6019fe8331c178518a91c8ebb552961f776f5142d03104dcb8b6bb56e8651a988fea8315dc9f5fc8b3c029e52c3e24fb8d3a6392fdbc9a4f664de210a8381c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9": {"stateDiff": {"0x6d26ab39c6673ebed99e117037888fde97f34fb60f1c117c6f9c3423ff1ec6f1": "0x0000000000000000000000000000000000000000000000000000000000000002"}}}
  is: "0x"
  says: "a withdrawERC20 of all 2.19651 LINK to 0x...beef, signed by a test key added to the signer set's index, passes when another account sends it"
  for: [what, evidence-1, justification]
- id: "signer-slot"
  storage: "0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9"
  slot: "0x46501879b8ca8525e8c2fd519e2fbfcfa2ebea26501294aa02cbfcfb12e94354"
  is: "0x0000000000000000000000004f29b3d3de99d889aba8d3a1a2873811ed94b8ab"
  says: "the first entry of the signer set's array (slot 102) is the owner's account"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-pay pays all the LINK on a test key added to the signer set and badsig refuses an outside key; signers and threshold read one key, the owner's; upgrade-owner shows the fix is an upgrade"
  claims: "295b44355da7e8fc6eafb484beb25c3c8cd20e18846a2ac3830fa62a0bc8bdbc"
related:
- contract-bec1ea29-rotate-signer-before-migrating
---

## What happens

This bridge holds deposited tokens and pays a withdrawal on one ECDSA signature from its signer set. The set has one key, the owner's. A quantum attacker who derives that key can sign withdrawals of everything to any address.

## Evidence

- [withdrawERC20](https://etherscan.io/address/0xa611c6085afe4b9bf8c08d28255314980f4fb5fb#code) recovers the signer with ECDSA and refuses a key outside the set.
- [A signed withdrawal](https://etherscan.io/tx/0xc1f2013cbfb1fc0cc4e74ba0d7f512e6396db7114502ff63963ae4e63130674c) paid out a user's tokens.
- The [owner](https://etherscan.io/address/0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab) can upgrade the code and change the signer set.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xa611c608. withdrawERC20, withdrawERC721, withdrawERC1155 and withdrawNative take a bytes[] of signatures, recover each with ECDSA, require a stored signer with no repeat and at least signaturesThreshold (1). getSigners holds only 0x4f29b3d3, which is also the owner. A withdrawal signs the eth-signed hash of the packed token, amount, receiver, source hash, nonce, chain id and wrap flag; one signed by a test key added to the set pays out the LINK. addSigners, removeSigners and upgradeTo are the owner's direct calls. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 698 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa611c6085afe4b9bf8c08d28255314980f4fb5fb
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x4f29b3d3de99d889aba8d3a1a2873811ed94b8ab
- Sourcify for 0xbec1ea298acc598e9b4e82b6b37f758fd5f6cfb9: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xa611c6085afe4b9bf8c08d28255314980f4fb5fb: not verified
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $17
- Ruled out: a second key: the threshold is 1 and the set has one address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader with a withdrawal signed by a test key; MEDIUM kept.
