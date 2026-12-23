---
id: contract-02f755c3-rotate-signer-before-migrating
format: 2
title: Owner proxy's key must rotate before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner proxy's key moves to real code; its owner can hand the proxy to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02f755c317506ab292d37640f10d8117d31db8d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x02f755c317506ab292d37640f10d8117d31db8d3#code
  copies: 27
  family: 49423453c1c68f0df968c71581a14491
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand the owner proxy to a new key (transferContractOwnership, then claim) before the key's account takes
  real code.
evidence_level: bytecode
checks:
- id: owner-slot
  storage: '0x02f755c317506ab292d37640f10d8117d31db8d3'
  slot: '0x0'
  is: '0x000000000000000000000000fb04b82a29974623a96708335884095df5b8f0b7'
  says: storage slot 0 holds the owner address 0xfb04b82a29974623a96708335884095df5b8f0b7
  for:
  - what
- id: owner-code
  code: '0xfb04b82a29974623a96708335884095df5b8f0b7'
  is: contract
  says: the owner holds real code at the block, not a key and not an EIP-7702 delegation
  for:
  - what
- id: asks-1271
  bytecode: '0x02f755c317506ab292d37640f10d8117d31db8d3'
  has: 7f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: the target builds an ERC-1271 isValidSignature call (selector 0x1626ba7e) to send out
  for:
  - what
- id: proxy-provider
  call: '0xfb04b82a29974623a96708335884095df5b8f0b7'
  fn: backendProvider()(address)
  args: []
  is: '0x3e53020516239f4d785618d93bdde802998138d1'
  says: the owner proxy names a backend provider
  for:
  - evidence-2
  - what
- id: proxy-backend
  call: '0x3e53020516239f4d785618d93bdde802998138d1'
  fn: getUserBackend()(address)
  args: []
  is: '0xc424d80d500Dd24c9744877EcE1AbfB70B6D2953'
  says: that provider names the backend 0xc424d80d...
  for:
  - evidence-2
  - what
- id: proxy-delegates
  bytecode: '0xfb04b82a29974623a96708335884095df5b8f0b7'
  has: 7f59b804aa00000000000000000000000000000000000000000000000000000000
  says: the proxy builds a getUserBackend() call (selector 0x59b804aa) to find the code it forwards to
  for:
  - evidence-2
- id: backend-1271
  selector: '0xc424d80d500dd24c9744877ece1abfb70b6d2953'
  fn: isValidSignature(bytes32,bytes)
  says: the backend implements isValidSignature(bytes32,bytes)
  for:
  - what
- id: backend-65
  bytecode: '0xc424d80d500dd24c9744877ece1abfb70b6d2953'
  has: 7f555345525f50524f58595f4c454e4754485f36355f5245515549524544000000
  says: the backend carries the revert text USER_PROXY_LENGTH_65_REQUIRED for a signature that is not 65 bytes
  for:
  - evidence-1
- id: backend-prefix
  bytecode: '0xc424d80d500dd24c9744877ece1abfb70b6d2953'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the backend builds the Ethereum signed-message prefix before it recovers
  for:
  - evidence-1
- id: backend-recover
  bytecode: '0xc424d80d500dd24c9744877ece1abfb70b6d2953'
  has: 604051601f190151600054909250600160a060020a03808416911614905080
  says: the backend compares the recovered address with storage slot 0, the contract owner
  for:
  - evidence-1
  - what
- id: proxy-owner
  storage: '0xfb04b82a29974623a96708335884095df5b8f0b7'
  slot: '0x0'
  is: '0x0000000000000000000000001134cc86b45039cc211c6d1d2e4b3c77f60207ed'
  says: the owner proxy's stored owner (slot 0) is 0x1134cC86b45039cC211c6D1D2E4b3C77f60207ed
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: key-plain
  code: '0x1134cc86b45039cc211c6d1d2e4b3c77f60207ed'
  is: empty
  says: that owner key is a plain account
  for:
  - evidence-2
  - justification
  - what
- id: rotate
  selector: '0xc424d80d500dd24c9744877ece1abfb70b6d2953'
  fn: transferContractOwnership(address)
  says: the backend has transferContractOwnership, which hands the proxy's ownership to another key
  for:
  - action
  - justification
- id: key-nonce-0-r
  nonce: '0x1134cc86b45039cc211c6d1d2e4b3c77f60207ed'
  is: 0
  says: the owner key has never sent a transaction at the block
  for:
  - notes
- id: key-nonce-0-old-r
  nonce: '0x1134cc86b45039cc211c6d1d2e4b3c77f60207ed'
  is: 0
  at: 20000000
  says: the owner key had sent none by block 20,000,000
  for:
  - notes
- id: target-eth-0-r
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02f755c317506ab292d37640f10d8117d31db8d3'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - what
- id: target-eth-0-old-r
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02f755c317506ab292d37640f10d8117d31db8d3'
  is: '0'
  at: 20000000
  says: the account held no ETH at block 20,000,000
  for:
  - what
- id: rotate-call-r
  call: '0xfb04b82a29974623a96708335884095df5b8f0b7'
  fn: transferContractOwnership(address)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x1134cc86b45039cc211c6d1d2e4b3c77f60207ed'
  is: 'true'
  says: the owner key can start handing the proxy to another key
  for:
  - action
- id: rotate-call-other-r
  call: '0xfb04b82a29974623a96708335884095df5b8f0b7'
  fn: transferContractOwnership(address)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x3333333333333333333333333333333333333333'
  is: 'false'
  says: anyone else cannot
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-02f755c3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state: the card does not say the account is idle; it holds 0 ETH and its owner key has never
    sent a transaction (nonce 0, 0 ETH), at the block and at block 20,000,000 (key-nonce-0-r, key-nonce-0-old-r,
    target-eth-0-r, target-eth-0-old-r); action: its rotate check only shows the selector; rotate-call-r shows transferContractOwnership
    by the key succeeds and rotate-call-other-r that it fails for anyone else (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Owner proxy''s key must rotate before it moves to real code. This account asks its owner, a proxy
    contract, to vouch for signatures; the proxy''s backend accepts an ECDSA signature by the proxy''s owner key.
    That key is a plain account; with real code its signatures stop counting (7702 keeps working). The account holds
    no ETH, as at block 20M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: disagree. Re-authored after a second refuter objected to the removal; the refuter''s idleness
    and action checks added.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the account asks its owner proxy, whose backend recovers a 65-byte signature against stored owner 0x1134 (no code); only that key can transferContractOwnership, so rotation is the fix."
  claims: "0b23fc30e7e66eee1a590d261340ab39d641f4d23a81e46c5cbdb5d9c32cb70f"
related: []
---

## What happens

This account asks its owner, a proxy contract, to vouch for signatures; the proxy's backend accepts an ECDSA signature by the proxy's owner key. That key is a plain account; with real code its signatures stop counting (7702 keeps working). The account holds no ETH, as at block 20M.

## Evidence

- [The owner proxy's backend](https://etherscan.io/address/0xc424d80d500dd24c9744877ece1abfb70b6d2953#code) recovers a 65-byte signature and compares it with the proxy's stored owner.
- [The owner proxy](https://etherscan.io/address/0xfb04b82a29974623a96708335884095df5b8f0b7#code) runs that backend, and its stored owner is a plain account.

## Reviewer notes

### Mechanism

Target (unverified, 3,380 bytes): isValidSignature(bytes32,bytes) loads the owner from slot 0 and STATICCALLs it with 0x1626ba7e and all gas; a non-zero answer accepts, otherwise it recovers a 65-byte signature itself and compares with the owner, which is a contract here, so that branch never matches. The owner is a 743-byte proxy: slot 2 holds a provider, getUserBackend() gives the backend, and every selector but four goes by DELEGATECALL to it. Backend 0xc424... (also unverified): isValidSignature reverts unless the signature is 65 bytes, hashes the \x19Ethereum Signed Message:\n32 prefix with the hash, runs ecrecover with all gas, and returns true when the result equals slot 0 (the proxy's contractOwner, 0x1134cC86..., no code); otherwise it asks a lookup of the recovered address in a mapping at slot 12 (value 4). Read from my own disassembly of the bytecode, not from source.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: a direct-call shortcut (PQ-19): the target's only signature-gated act is the ERC-1271 answer for off-chain verifiers; its own owner functions (forward, withdrawTokens, transferEther) take no signature.
- Ruled out: a fixed gas amount for ecrecover (PQ-14): the backend passes all gas (GAS before the CALL at 0x12aa).
- Ruled out: an ECDSA match on the target itself: its owner is a contract, so its own fallback compare never matches.
- Ruled out: the owner proxy as a separate row: its own row (0xfb04b82a...) carries the proxy's notice; this one says how the target reaches it.

### Questions

- Which addresses hold value 4 in the backend's mapping at slot 12 of the owner proxy? They would also be accepted signers; reading them needs event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
