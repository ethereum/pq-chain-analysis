---
id: contract-eded690e-rotate-signer-before-migrating
format: 2
title: This wallet's secp256k1 hot key stops counting once its account has real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a secp256k1 hot key's account takes real code; today's key is P-256 and each operation
  rotates it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  code: bytecode
  code_url: https://etherscan.io/address/0xeded690e3deff09ae71192534bd5479c5b03f0db#code
  proxy_of: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 4
impact: liveness
unfixed: no-vouch
action: Sign one more operation to replace a secp256k1 hot key before that key's account takes real code.
evidence_level: bytecode
checks:
- id: domain
  call: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eded690e3deff09ae71192534bd5479c5b03f0db00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000c4b4e4f41442057616c6c65740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the account's EIP-712 domain names it KNOAD Wallet, version 1, at this address
  for:
  - what
- id: ep
  call: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  fn: entryPoint()(address)
  is: '0x433709009B8330FDa32311DF1C2AFA402eD8D009'
  says: the account's ERC-4337 entry point is 0x4337…d009
  for:
  - what
- id: onlyep
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 5b3373433709009b8330fda32311df1c2afa402ed8d0098114
  says: a guard compares the caller with the entry point; validateUserOp and the rotation calls pass through it
  for:
  - what
- id: kindread
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 5b6002545f9060a01c60ff168161346261181256
  says: the hot-key check reads the key's kind from bits 160-167 of storage slot 2
  for:
  - evidence-1
  - what
- id: k1
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 60418414613481575f92505050610b0c565b5f5f61348e88888861402156
  says: 'kind 1: a 65-byte signature goes to tryRecoverCalldata; any other length fails'
  for:
  - evidence-1
  - justification
  - what
- id: k1eq
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 5f8160038111156134a7576134a76152eb565b1480156134c55750826001600160a01b0316826001600160a01b0316145b
  says: kind 1 passes only with no recovery error and the recovered address equal to the hot key
  for:
  - what
- id: ecr
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: k2
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 5b60011960ff8316016135bf57608084146134ee57
  says: 'kind 2: the signature must be 128 bytes; a kind other than 1 or 2 fails'
  for:
  - evidence-1
  - justification
  - what
- id: p256
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 60205f60a0836101005afa61458a57
  says: the P-256 check calls the precompile at address 0x100
  for:
  - evidence-1
  - what
- id: kinds
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 5b5f60ff821660011480610a2d575060ff82166002149291505056
  says: a new hot key's kind is accepted when it is 1 or 2
  for:
  - action
  - what
- id: valrot
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 5b6121ba86868661344e565b6121c957600192505050610a3c565b5f6121d2611812565b90505f6121e460208a01356001614ed7565b90506121f18484836122d2565b600255
  says: validation checks the current hot key, then stores the next key named by the operation in slot 2
  for:
  - action
  - justification
  - what
- id: slot2
  storage: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  slot: 2
  is: '0x000000000000000000000202f74c3c6bbb52575005c38d10a9a626fba189115f'
  says: slot 2 holds hot key 0xf74c…115f with kind 2 (P-256) and generation 2
  for:
  - evidence-2
  - justification
  - what
- id: hot
  call: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  fn: hotSigner()(address)
  is: '0xF74C3c6bbB52575005C38D10a9a626fBA189115F'
  says: the hot key at the block is 0xf74c…115f
  for:
  - evidence-2
  - what
- id: hotold
  call: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  fn: hotSigner()(address)
  is: '0xdbC8E53174EbdAB151C13Db93a22d8f3E8b935d6'
  at: 26220868
  says: after the first operation the hot key was 0xdbc8…35d6
  for:
  - evidence-2
- id: implold
  storage: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  at: 26220868
  says: the implementation after the first operation
  for:
  - evidence-2
- id: impl
  storage: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  says: 'the same implementation at the block: no upgrade changed the key'
  for:
  - evidence-2
- id: loginit
  logs: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  topic: '0x58c12ca1456ad59a7900cf7419bbd4353925d47dbb9d8ac63701aa31e8de2cd9'
  topics:
  - '0x0000000000000000000000003815e8c448613db0533d212cbbba7b1b1c4c719e'
  - '0x0000000000000000000000003bbdaf1afdba6cae28e3b4936c762b304c4e90f2'
  from: 26220868
  to: 26220868
  count: 1
  says: at creation the account logged recovery authority 0x3815…719e and first hot key 0x3bbd…90f2, kind 1
  for:
  - notes
- id: rot1
  logs: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  topic: '0x2912e4c15554dee7691c88692fcd15faa92c68c6f488537df5ddde4358e5f2fb'
  topics:
  - '0x0000000000000000000000003bbdaf1afdba6cae28e3b4936c762b304c4e90f2'
  - '0x000000000000000000000000dbc8e53174ebdab151c13db93a22d8f3e8b935d6'
  from: 26220868
  to: 26220868
  count: 1
  says: the first operation logged the hot key change 0x3bbd…90f2 to 0xdbc8…35d6
  for:
  - notes
- id: rot2
  logs: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  topic: '0x2912e4c15554dee7691c88692fcd15faa92c68c6f488537df5ddde4358e5f2fb'
  topics:
  - '0x000000000000000000000000dbc8e53174ebdab151c13db93a22d8f3e8b935d6'
  - '0x000000000000000000000000f74c3c6bbb52575005c38d10a9a626fba189115f'
  from: 26239140
  to: 26239140
  count: 1
  says: the second operation logged the hot key change 0xdbc8…35d6 to 0xf74c…115f
  for:
  - action
  - evidence-2
- id: tx1
  tx: '0xb46610c5ac8e50e69627f6c502f44b9fc1d0401471ad2df83394a0975aa66124'
  to: '0x433709009B8330FDa32311DF1C2AFA402eD8D009'
  ok: true
  says: the account's first operation, which created it, went through the entry point and succeeded
  for:
  - notes
- id: tx2
  tx: '0xe5949d1f26c84f6b26109a995e9f6112a18024dd1eddf0b916128f07c30bfc6c'
  to: '0x433709009B8330FDa32311DF1C2AFA402eD8D009'
  ok: true
  says: the second operation went through the entry point and succeeded
  for:
  - evidence-2
- id: auth
  call: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  fn: recoveryAuthority()(address)
  is: '0x3815E8C448613DB0533d212cbbbA7B1b1c4c719E'
  says: the recovery authority is 0x3815…719e
  for:
  - what
- id: authcode
  code: '0x3815e8c448613db0533d212cbbba7b1b1c4c719e'
  is: empty
  says: the recovery authority has no code at the block
  for:
  - notes
- id: verif
  call: '0xeded690e3deff09ae71192534bd5479c5b03f0db'
  fn: recoveryVerifier()(address)
  is: '0x39305881423DC27C6238bE3A343787772534e764'
  says: the recovery verifier is 0x3930…e764
  for:
  - evidence-3
  - what
- id: disp53
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 5b61111f612280565b61112a8383836124f456
  says: selector 0x53080910 runs the lock check and then the recovery routine with no caller restriction
  for:
  - what
- id: vcall
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 6003546001600160a01b037f00000000000000000000000039305881423dc27c6238be3a343787772534e764811691631a86b55091
  says: the authority in slot 3 is checked by calling verify on the fixed verifier 0x3930…e764
  for:
  - evidence-3
  - what
- id: recwrite
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: 6127dc8484836122d2565b600255
  says: after the authority's signature passes, the recovery stores a new hot key in slot 2
  for:
  - evidence-3
  - what
- id: vecdsa
  bytecode: '0x39305881423dc27c6238be3a343787772534e764'
  has: 60019060a0016020604051602081039080840390855afa
  says: the verifier first tries ecrecover
  for:
  - evidence-3
  - what
- id: v1271
  bytecode: '0x39305881423dc27c6238be3a343787772534e764'
  has: 5b866001600160a01b03163b5f036100e4575f92505050610178565b604051630b135d3f60e11b81526001600160a01b03881690631626ba7e
  says: when ECDSA does not match, a signer with code is asked through ERC-1271 isValidSignature
  for:
  - evidence-3
  - what
- id: validate-sel
  bytecode: '0x70044945917051ce6dccd244c4d4288fe14a9f28'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-refused
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  reverts_with: '0xab143c06'
  says: "EntryPoint v0.9 refuses a bundle sent by a caller with code (Multicall3)"
  for: [what]
- id: handleops-plain
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x'
  says: "the same bundle from an account without code runs"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eded690e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: KNOAD Wallet account (unverified): it trusts one hot key that every signed operation replaces, and
    a recovery authority can set a new key at once. Moved from signer-upgrade-only (was LOW) to rotate-signer-before-migrating,
    INFORMATIONAL PQ-17: the current hot key is P-256, which EIP-8151 does not touch; the secp256k1 path is dormant
    but open, since a key can name a secp256k1 successor. The refuter agreed; whose funds (0.00078 ETH) stays unset.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: kind-1 hot key checked only by ecrecover equality with slot 2 (k1, k1eq, ecr), rotated per operation or by recovery (valrot, recwrite, rot1, rot2); all checks ok on node"
  claims: "e15f7623b62ac2b29e060f8a0b269ccd25cb962884fda43413e9c7170d481686"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers a secp256k1 hot key in the bundler's transaction, before the key's code can run, so no vouch can be set; the current P-256 key is not touched by EIP-8151."
  claims: "f2740c69e4113d01e0e41944bc009e3227f86ef3221e7ccee7371e2061dd7355"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "3ecc9a0bb9d292cd9d50bcd41463752c8e421ca8f959bc4ac55e5d7b6e296238"
related: []
---

## What happens

This KNOAD Wallet account runs operations signed by its hot key: a secp256k1 key or, today, a P-256 key, which the change spares. If a secp256k1 hot key's account takes real code, its operations fail: EntryPoint v0.9 refuses a sender with code, so its wallet can't send them and vouch first.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0x70044945917051ce6dccd244c4d4288fe14a9f28#code): a kind-1 hot key is checked with ecrecover on 65 bytes, a kind-2 key with the P-256 precompile on 128 bytes.
- [This operation](https://etherscan.io/tx/0xe5949d1f26c84f6b26109a995e9f6112a18024dd1eddf0b916128f07c30bfc6c) replaced the hot key with 0xf74c…115f, a P-256 key, without an upgrade.
- [The recovery verifier](https://etherscan.io/address/0x39305881423dc27c6238be3a343787772534e764#code) checks the recovery authority's signature and asks ERC-1271 when the authority has code.

## Reviewer notes

### Mechanism

EIP-1967 proxy to the unverified implementation 0x7004…9f28, read from its bytecode. validateUserOp (entry point only) requires the nonce key to equal the generation, reads the next hot key and its kind (1 or 2) from the operation's call data, checks the signature with the current hot key (slot 2: address, kind at bit 160, generation at bit 168), then stores the next key in slot 2, so every operation rotates the key. Kind 1 needs 65 bytes, OpenZeppelin tryRecoverCalldata (ecrecover with all gas) and equality with the key; kind 2 needs 128 bytes (r, s, x, y), a keccak of the public key equal to the key, then OpenZeppelin's P-256 check through precompile 0x100; any other kind fails. The hot key has no ERC-1271 path. Recovery: selector 0x53080910 (any caller; a lock flag in slot 17) checks the account, chain id, epoch, nonce and deadline, a new key of kind 1 or 2 that differs from the current one, and the recovery authority's signature (slot 3) through the fixed verifier 0x3930…e764, which tries ecrecover and then ERC-1271 when the authority has code; it then stores the new key in slot 2. At creation the hot key was 0x3bbd…90f2 (kind 1); the first operation's 65-byte signature over its userOpHash recovers 0x3bbd…90f2 (computed offline) and rotated to the P-256 key 0xdbc8…35d6; the second, signed with 128 bytes whose public key hashes to 0xdbc8…35d6, rotated to 0xf74c…115f.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A key that only an upgrade replaces (the old root issue): hotSigner() changed at blocks 26,220,868 and 26,239,140 while the EIP-1967 slot held the same implementation; every operation rotates it.
- Ruled out: An ERC-1271 path for a hot key with code: the hot-key check has only the kind 1 and kind 2 branches; any other kind returns false.
- Ruled out: A fixed gas budget: the ecrecover and P-256 calls pass all remaining gas (GAS before STATICCALL).
- Ruled out: A recovery authority locked out by real code: the verifier asks ERC-1271 when ECDSA does not match and the authority has code; 0x3815…719e has no code at the block.
- Ruled out: Not affected because today's key is P-256: rejected, since the current key can name a kind-1 (secp256k1) next key, so the ECDSA path can open again.
- Ruled out: Sender gas limits: the dossier lists no replay of this account's operations; not tested.
- Ruled out: Copies: the dossier lists no other address running this code.

### Questions

- Who holds the hot keys and the recovery authority key 0x3815…719e (the user's device, a KNOAD service)? Nothing on chain shows it, so the action names no party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: still `no-vouch`: the entry point refuses a sender with code.
