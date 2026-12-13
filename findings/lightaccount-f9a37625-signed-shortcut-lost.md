---
id: lightaccount-f9a37625-signed-shortcut-lost
format: 2
title: LightAccount owner loses ECDSA user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code without ERC-1271; the owner can still call execute
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9a3762563e34c77778e834b276ca2854688f9fe'
  name: LightAccount
  label: 'created by Alchemy: Light Account Factory V1.0.2'
  code: verified
  code_url: https://etherscan.io/address/0x5467b1947f47d0646704eb801e075e72aeae8113#code
  proxy_of: '0x5467b1947f47d0646704eb801e075e72aeae8113'
  copies: 20
  family: 17712074f4a8bb4548b73ac7c0f2a8ba
  upgradeable: 'yes'
  admin: '0x6e3c395255eb8a8776a86beae1b466443b22b1bb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Give the owner's new code ERC-1271 support, or call execute directly, before the owner's account takes real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0xf9a3762563e34c77778e834b276ca2854688f9fe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005467b1947f47d0646704eb801e075e72aeae8113'
  says: the proxy runs the verified LightAccount implementation
  for:
  - what
- id: owner
  call: '0xf9a3762563e34c77778e834b276ca2854688f9fe'
  fn: owner()(address)
  is: '0x6e3c395255eb8a8776a86beae1b466443b22b1bb'
  says: the wallet's owner
  for:
  - what
  - whose
- id: owner-code
  code: '0x6e3c395255eb8a8776a86beae1b466443b22b1bb'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x6e3c395255eb8a8776a86beae1b466443b22b1bb'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: recover
  source: '0x5467b1947f47d0646704eb801e075e72aeae8113'
  file: src/LightAccount.sol
  lines:
  - 324
  - 326
  has: (address recovered, ECDSA.RecoverError error) = signedHash.tryRecover(signature);
  says: a user operation's signature is recovered with ECDSA and compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x5467b1947f47d0646704eb801e075e72aeae8113'
  file: src/LightAccount.sol
  line: 327
  has: SignatureChecker.isValidERC1271SignatureNow(_owner, userOpHash, signature)
  says: otherwise the owner is asked through ERC-1271 with the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-src
  source: '0x5467b1947f47d0646704eb801e075e72aeae8113'
  file: src/LightAccount.sol
  line: 343
  has: if (msg.sender != address(entryPoint()) && msg.sender != owner()) {
  says: execute and executeBatch accept the EntryPoint or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: '0x5467b1947f47d0646704eb801e075e72aeae8113'
  file: src/LightAccount.sol
  lines:
  - 334
  - 360
  has: if (msg.sender != address(this) && msg.sender != owner()) {
  says: upgrades and ownership transfer accept the owner's direct call or the account itself
  for:
  - evidence-2
- id: exec-owner
  call: '0xf9a3762563e34c77778e834b276ca2854688f9fe'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6e3c395255eb8a8776a86beae1b466443b22b1bb'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0xf9a3762563e34c77778e834b276ca2854688f9fe'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: init
  call: '0xf9a3762563e34c77778e834b276ca2854688f9fe'
  fn: initialize(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: initialize cannot set another owner
  for:
  - notes
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xf9a3762563e34c77778e834b276ca2854688f9fe'
  - 0
  is: '4'
  says: the EntryPoint has run four user operations of this wallet
  for:
  - evidence-3
- id: ep-tx
  tx: '0x64e3e64c8881e07f95f499236fc9382a35d0aa6fb9a09d86788fb65823b1b84b'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a handleOps transaction carrying a user operation of this wallet succeeded
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf9a3762563e34c77778e834b276ca2854688f9fe'
  is: '76770000000000'
  says: the wallet holds 0.00007677 ETH
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: alchemy
  ref: https://github.com/alchemyplatform/light-account/blob/8f6e5978ee61495452f761400526ca2791b269dd/src/LightAccount.sol
  says: Alchemy light-account v1.0.2 source, identical to the verified implementation source
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9a37625, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19 LightAccount; card now carries the refuter''s ref check of Alchemy light-account v1.0.2 for
    the Alchemy name; no claim changed; refuter agreed (refute1)'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature: owner ECDSA or ERC-1271; execute direct from owner; Alchemy v1.0.2 ref and EntryPoint tx checks pass"
  claims: "fa9e1027f45ee2f0c1b8b412870e1b6e408366491a15bd7a6186ab4772df9aad"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature tries ECDSA then ERC-1271 with the full signature (324-327); an owner with code lacking ERC-1271 loses user ops, execute stays direct (343)"
  claims: "fa9e1027f45ee2f0c1b8b412870e1b6e408366491a15bd7a6186ab4772df9aad"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (324-327) tries ECDSA then the owner's ERC-1271; execute (343) takes the EntryPoint or the owner, shown by eth_call; the owner is a plain address with 4 used user ops"
  claims: "fa9e1027f45ee2f0c1b8b412870e1b6e408366491a15bd7a6186ab4772df9aad"
related: []
---

## What happens

This Alchemy LightAccount wallet runs user operations signed by its owner, a plain address, with ECDSA or through ERC-1271. If the owner's account takes real code that does not answer ERC-1271, its operations fail; the owner can still call execute directly.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x5467b1947f47d0646704eb801e075e72aeae8113#code) accepts an ECDSA signature of the owner, or the owner's ERC-1271 answer.
- [execute](https://etherscan.io/address/0x5467b1947f47d0646704eb801e075e72aeae8113#code) accepts a direct call from the owner with no signature; the owner can also upgrade the wallet.
- The [wallet](https://etherscan.io/tx/0x64e3e64c8881e07f95f499236fc9382a35d0aa6fb9a09d86788fb65823b1b84b) ran a user operation through the EntryPoint in this transaction.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of LightAccount 0x5467b1947f47d0646704eb801e075e72aeae8113 (EntryPoint v0.6 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), initialized with owner 0x6e3c395255eb8a8776a86beae1b466443b22b1bb, a plain address with nonce 0. _validateSignature (LightAccount.sol lines 315-332) tries ECDSA on the eth-signed userOpHash against the owner (line 324-326), and otherwise asks the owner through ERC-1271 with the full signature (line 327). execute and executeBatch accept the EntryPoint or a direct call from the owner (_requireFromEntryPointOrOwner, lines 342-346); transferOwnership, withdrawDepositTo and upgrades (_authorizeUpgrade, lines 357-360) accept the owner or the account itself (_onlyOwner, lines 334-339). Under EIP-8151 an owner whose account takes real code no longer recovers, so its ECDSA user operations fail unless its code answers ERC-1271; its direct calls keep working. An EIP-7702 delegation keeps recovering.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: a wallet locked by its stored key (rotate-signer-before-migrating): the owner keeps every act by direct call (execute, executeBatch, transferOwnership, upgrade), and its new code can also sign through ERC-1271, so only the ECDSA signed path is lost.
- Ruled out: a break with nobody migrating: the recovery gets no fixed gas; the dossier's replay (tx 0x7b7795575948b98f0c641b852c4f3935a2485105abb1c6c8090eb55d619fa17d) is of another wallet of this code, succeeds under EIP-8151 alone and fails only with code at that signer, so it is not cited here.
- Ruled out: an unset owner or an unused copy: owner() is non-zero, initialize reverts, and the EntryPoint's nonce for this wallet is 4.
- Ruled out: the 19 other addresses running this code are separate wallets with their own owners; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
