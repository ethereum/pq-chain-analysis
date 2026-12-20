---
id: contract-53c080c5-rotate-signer-before-migrating
format: 2
title: "Account's signed path stops when its owner's account takes code"
status: confirmed
severity: INFORMATIONAL
justification: "The owner moves its tokens, NFTs and ETH out by direct calls; only the signed path stops if the owner takes real code."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/b6c9c5bfb4374d896658bb82488e03b26fb4518634eec831255a62aa28b86f55.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Use the direct sweep or emergencyWithdraw calls, or move to logic whose key can be rotated, before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  has: "eb4c1fe541e5361340f10b5c712d82aa6e441319"
  says: "the runtime code carries the signer address eb4c1fe541e5361340f10b5c712d82aa6e441319"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000eb4c1fe541e5361340f10b5c712d82aa6e441319"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: direct-owner
  call: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  data: "0x6382d9ad000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111"
  from: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
  is: "0x"
  says: "the owner's direct emergencyWithdraw call succeeds at the block"
  for: [what, evidence-2, justification, action]
- id: direct-stranger
  call: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  data: "0x6382d9ad000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x23295f0e"
  says: "the same emergencyWithdraw call from a stranger reverts with 0x23295f0e"
  for: [what, justification]
- id: sweep-owner
  call: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  from: "0xeb4c1fe541e5361340f10b5c712d82aa6e441319"
  data: "0x2ef0bdd800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the owner's direct call to the token sweep 0x2ef0bdd8 succeeds at the block"
  for: [what, evidence-2, justification, action]
- id: sweep-other
  call: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  from: "0x000000000000000000000000000000000000dead"
  data: "0x2ef0bdd800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the same sweep call from another address also succeeds: no signature or EntryPoint gate"
  for: [what, notes]
- id: owner-listed
  call: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  data: "0xdbac26e9000000000000000000000000eb4c1fe541e5361340f10b5c712d82aa6e441319"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the owner is not on the account's blacklist, the sweep's only caller gate, at the block"
  for: [notes, justification]
- id: sweep-gate
  bytecode: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  has: "610b4d36610b10565b335f52600460205260ff60405f205416610a03575f5b818110"
  says: "the sweep's entry refuses only a blacklisted caller (mapping slot 4) and then loops over the items"
  for: [notes]
- id: sweep-721
  bytecode: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  has: "7f42842e0e000000000000000000000000000000000000000000000000000000008352610ea281610c0a898c60248401604090939291936001600160a01b03606082019516815273eb4c1fe541e5361340f10b5c712d82aa6e441319"
  says: "the sweep's ERC-721 branch calls safeTransferFrom with the owner address embedded as recipient"
  for: [what, notes]
- id: sweep-1155
  bytecode: "0x53c080c5b93a16190495cf8efc00bc84d8e3592e"
  has: "909260a0926001600160a01b03610623979516835273eb4c1fe541e5361340f10b5c712d82aa6e441319"
  says: "the sweep's ERC-1155 call is built with the owner address embedded as recipient"
  for: [what, notes]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner loses only the signed ERC-4337 path if it migrates, and keeps every asset reachable itself: emergencyWithdraw (check direct-owner) moves ETH and ERC-20 tokens, and the sweep 0x2ef0bdd8 (checks sweep-owner, sweep-721, sweep-1155) moves ERC-721 and ERC-1155 tokens to the owner by a direct call, so nothing locks, like the PQ-19 cards with an owner's direct path (#3781; #3966). Needs a reader of another family before it merges."
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validation compares with the embedded owner key, the owner's direct emergencyWithdraw succeeds and a stranger's is refused; the NFT question is stated and the card stays a candidate"
  claims: "096c901a2db47e6cfc408f4dfa2bb4a4965afed78d99fabb4104a126cc456222"
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts only the fixed owner key. The owner moves the account's ETH and tokens, NFTs included, out by direct calls; if the owner's account takes real code, only the signed path stops.

## Evidence

- [validateUserOp](code/b6c9c5bfb4374d896658bb82488e03b26fb4518634eec831255a62aa28b86f55.sol) recovers the signature with ecrecover and compares it with the owner key fixed in the runtime code.
- owner() returns the fixed key [0xeb4c…1319](https://etherscan.io/address/0xeb4c1fe541e5361340f10b5c712d82aa6e441319) at the block; the owner's emergencyWithdraw and token sweep calls succeed.
- [The owner account](https://etherscan.io/address/0xeb4c1fe541e5361340f10b5c712d82aa6e441319) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner key 0xeb4c1fe541e5361340f10b5c712d82aa6e441319 embedded in the runtime code; owner() returns the same address. The owner can call emergencyWithdraw(address,address) at selector 0x6382d9ad directly to transfer the account's token balance and ETH to a recipient; a call from the owner succeeds and the same call from a stranger reverts with 0x23295f0e. A batch sweep at selector 0x2ef0bdd8 moves ERC-20, ERC-721 and ERC-1155 tokens out of the account, always to the owner 0xeb4c1fe541e5361340f10b5c712d82aa6e441319 embedded in the code; its only caller gate is a blacklist the owner is not on, so the owner, or anyone else not blacklisted, moves whatever NFTs the account holds to the owner by a direct call, with no signature. The account's NFT holdings were not enumerated; the sweep answers for any of them. Under EIP-8151 the recovery returns no address once the owner's account has real code, so the signed ERC-4337 path stops; the direct withdrawal stays open, so nothing locks. The owner, migrated or not, makes these direct calls itself.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key and getter were read at the block.
- The owner's direct call and a stranger's refusal were checked at the block.
- The sweep was called with an empty list from the owner and from another address, the owner's blacklist bit read, and the sweep's caller gate and recipients read from the bytecode, at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-20: #3777: re-read under "Choosing between patterns" step 3; the owner can act by a direct call, so the card is PQ-19.
- 2026-12-20: #3851: checked by a second reader; kept a candidate with the question above.
- 2026-12-20: #3966: the NFT question answered by the direct sweep; covered by the amended EIP-8151, moved to fixed/.
