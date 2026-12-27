---
id: lockeroffchainresolver-40fff8c4-rotate-signer-before-migrating
format: 2
title: Locker name records stop resolving if the gateway signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the gateway signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  name: LockerOffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x40fff8c47a9bbc60019459599365f7ea2d57e37b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3c6bac3533f843235a734821487a2635bd43f10f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the gateway signer with setSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  file: src/LockerOffchainResolver.sol
  line: 195
  has: address recovered = ECDSA.recover(hash, sig);
  says: the gateway's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  file: src/LockerOffchainResolver.sol
  line: 196
  has: if (recovered != signer) revert InvalidSignature();
  says: the answer is refused unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ozrevert
  source: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: an empty recovery is an error, which recover turns into a revert
  for:
  - what
- id: offchain
  source: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  file: src/LockerOffchainResolver.sol
  line: 177
  has: revert OffchainLookup(address(this), urls, callData, this.resolveCallback.selector, callData);
  says: non-ETH queries are sent to the gateway and answered through resolveCallback
  for:
  - what
- id: ethpath
  source: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  file: src/LockerOffchainResolver.sol
  lines:
  - 157
  - 161
  has: address eth = _readOnChainEthAddr(node);
  says: ETH address lookups are answered on chain with no signature
  for:
  - what
- id: rotate
  source: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  file: src/LockerOffchainResolver.sol
  lines:
  - 126
  - 130
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  fn: signer()(address)
  is: '0xa8e0857b61c671339036bc1c495659e5f5ea3d94'
  says: the stored gateway signer
  for:
  - action
- id: signercode
  code: '0xa8e0857b61c671339036bc1c495659e5f5ea3d94'
  is: empty
  says: the signer's account has no code today
  for:
  - action
- id: owner
  call: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  fn: owner()(address)
  is: '0x3c6bac3533f843235a734821487a2635bd43f10f'
  says: the owner who may call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x3c6bac3533f843235a734821487a2635bd43f10f'
  is: empty
  says: the owner is a key, not the zero address, and has no code
  for:
  - action
  - evidence-2
  - justification
- id: ensres
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x0761226e81dab7a37f1a2715bbef8f779245e0b0a05bfeea96f9efcc62586629'
  is: '0x40fff8c47a9bbc60019459599365f7ea2d57e37b'
  says: the ENS registry names this contract the resolver of the locker node
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-40fff8c4, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LockerOffchainResolver, the ENS resolver of .locker. Records other than ETH addresses need a gateway
    answer signed by one stored key; the owner, a live key, can replace it with setSigner. PQ-17, INFORMATIONAL.
    The ENS registry names it at the block. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: non-ETH records need a gateway answer recovered to the stored signer; the registry names this resolver; setSigner by the live owner replaces the key."
  claims: "f166adab1a546c7a178c00208b2bd09da9133570c0aa674348d4ebf15b041076"
related: []
---

## What happens

It is the ENS resolver for .locker names. Text, contenthash and other non-ETH records are served only on a gateway answer signed by one stored ECDSA key; ETH addresses resolve on chain. If that key's account takes real code, those answers fail; an EIP-7702 delegation keeps working.

## Evidence

- [resolveCallback](https://etherscan.io/address/0x40fff8c47a9bbc60019459599365f7ea2d57e37b#code) recovers the gateway's signature with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x40fff8c47a9bbc60019459599365f7ea2d57e37b#code) lets the owner, a key with no code, replace the signer.

## Reviewer notes

### Mechanism

resolve (lines 152-178) answers addr(bytes32) and addr(bytes32,60) on chain from the ENS public resolver; text, contenthash, name and other coin types revert with OffchainLookup pointing clients at the gateway. resolveCallback (lines 184-198) decodes the gateway response, checks expiry, rebuilds the hash, recovers with OpenZeppelin ECDSA.recover (which reverts when ecrecover returns zero, ECDSA.sol lines 124-128 and 190-192) and reverts InvalidSignature unless the recovered address equals the stored signer. setSigner (lines 126-130) is onlyOwner and replaces the signer with any non-zero address. At the block the signer 0xa8e0857b61c671339036bc1c495659e5f5ea3d94 and the owner 0x3c6bac3533f843235a734821487a2635bd43f10f both have no code, and the ENS registry names this contract the resolver of the locker node.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: resolveCallback has none (lines 184-198).
- Ruled out: a dead owner: owner() is an account with no code and nonce 10, so setSigner can still be called.
- Ruled out: an unused address: the ENS registry's resolver for namehash(locker) is this address at the block, though calls are reads (eth_call), so no transaction count shows use.
- Ruled out: a rated issue: no fixed gas is given to the precompile (OpenZeppelin ECDSA calls ecrecover with all gas), and no signature someone else already holds is checked later: answers are read-only lookups.
- Ruled out: funds: the contract holds no ETH and no priced token, and has no payable or transfer path; nothing is locked by a failure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
