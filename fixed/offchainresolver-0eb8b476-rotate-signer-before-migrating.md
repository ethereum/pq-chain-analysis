---
id: offchainresolver-0eb8b476-rotate-signer-before-migrating
format: 2
title: Offchain ENS resolver stops resolving if its gateway signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a gateway key moves to real code; the owner can add a new key and remove the old one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2a442dc163daecd8eb36fd060389d9a358ebb64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new gateway signing key with setSigners, and sign with it, before a listed signer's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  file: mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/SignatureVerifier.sol
  line: 27
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway response's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: allow
  source: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  file: mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol
  lines:
  - 98
  - 101
  has: signers[signer],
  says: resolveWithProof accepts the answer only if the recovered signer is on the stored list
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  file: mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol
  lines:
  - 128
  - 131
  has: function setSigners(address[] calldata _signers) external onlyOwner {
  says: the owner can add keys to the signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  file: mainnet/0x9AcF316290AaA62edafdDDaC48B124032C36EB3c/contracts/OffChainResolver.sol
  lines:
  - 140
  - 141
  has: function removeSigner(address _signer) external onlyOwner {
  says: the owner can remove a key from the signer list
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  fn: owner()(address)
  args: []
  is: '0xc2a442dc163daecd8eb36fd060389d9a358ebb64'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xc2a442dc163daecd8eb36fd060389d9a358ebb64'
  min: 6
  says: 'the owner account has sent 6 transactions: a live key'
  for:
  - action
  - justification
- id: signer-1
  call: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  fn: signers(address)(bool)
  args:
  - '0xb9e7de28c2e6c8f3c29fc0e061485a34c5864614'
  is: true
  says: the first gateway key is on the signer list at the block
  for:
  - action
- id: signer-2
  call: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  fn: signers(address)(bool)
  args:
  - '0xfbf1c84653574103358ab8b04ea70470146f8f7f'
  is: true
  says: the second gateway key is on the signer list at the block
  for:
  - action
- id: signer-1-code
  code: '0xb9e7de28c2e6c8f3c29fc0e061485a34c5864614'
  is: empty
  says: the first gateway key has no code at the block
  for:
  - notes
- id: signer-2-code
  code: '0xfbf1c84653574103358ab8b04ea70470146f8f7f'
  is: empty
  says: the second gateway key has no code at the block
  for:
  - notes
- id: url
  call: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  fn: url()(string)
  args: []
  is: https://payfra.me/resolver/{sender}/{data}.json
  says: the resolver points clients to an off-chain gateway
  for:
  - what
- id: deploy
  tx: '0xd844d4b63bf514aed7de6151682a8d255d856b9808551167802f28cb18e8fc51'
  ok: true
  says: the creation transaction of this resolver succeeded
  for:
  - evidence-2
- id: newsigners
  logs: '0x0eb8b476b2d346537f302e99419b215d191a7efa'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 19496327
  to: 19496327
  count: 1
  has: b9e7de28c2e6c8f3c29fc0e061485a34c5864614
  says: the NewSigners log of the creation block lists the gateway keys
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0eb8b476, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An ENS OffchainResolver: resolveWithProof accepts a gateway answer only when ECDSA.recover returns
    a key in the stored signer list (no ERC-1271 path); the owner (no code, 6 transactions) adds keys with setSigners
    and removes them with removeSigner. Both listed keys have no code. Re-rated LOW to INFORMATIONAL, PQ-17. Refuter
    agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an ECDSA-recovered signer on the owner-managed list (OffChainResolver.sol:97-143, SignatureVerifier.sol:27); node confirms both keys listed, codeless"
  claims: "4dfb4beb22ce65d99ca22e0ff6f1a72e353bbffd5e38bee524c8713699f852cb"
related: []
---

## What happens

This ENS resolver accepts an off-chain gateway's answer only when a key on its stored signer list signed it with ECDSA. If a listed key's account moves to real code, its answers stop counting; an EIP-7702 delegation keeps working. The owner can add and remove keys.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code) recovers the gateway's signature with ECDSA and requires the signer to be on the stored list.
- [setSigners and removeSigner](https://etherscan.io/address/0x0eb8b476b2d346537f302e99419b215d191a7efa#code) let the owner change the list; [the deployment listed two keys](https://etherscan.io/tx/0xd844d4b63bf514aed7de6151682a8d255d856b9808551167802f28cb18e8fc51).

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup pointing clients to the gateway URL stored in url (payfra.me). Clients call resolveWithProof (a view function) with the gateway's response; SignatureVerifier.verify (line 27) recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile forwarding all gas (ECDSA.sol line 142), and checks expiry; resolveWithProof requires signers[signer] (OffChainResolver.sol lines 98-101). No ERC-1271 path exists. setSigners (lines 128-133) adds keys and removeSigner (lines 140-143) removes one, both onlyOwner. The constructor listed 0xb9e7...4614 and 0xfbf1...8f7f (NewSigners log in the creation transaction, block 19,496,327); both are still listed at the block, have no code and have sent no transaction (gateway signing keys). The owner 0xc2a4...bb64 deployed the contract, has no code and has sent 6 transactions; onlyOwner checks msg.sender, which EIP-8151 does not touch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: SignatureVerifier.verify and resolveWithProof have none (SignatureVerifier.sol lines 25-32, OffChainResolver.sol lines 97-103).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover (ECDSA.sol line 142), which forwards all gas.
- Ruled out: funds: the contract holds no ETH or priced tokens and moves no value; resolveWithProof is a view function, so the impact is liveness of name resolution.
- Ruled out: an unused implementation: this is not a proxy implementation; the constructor set url and the signer list at this address.
- Ruled out: other keys: only the NewSigners log of the creation block was read; later setSigners or removeSigner calls were not scanned, but both constructor keys are listed at the block. Which ENS names use this resolver was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
