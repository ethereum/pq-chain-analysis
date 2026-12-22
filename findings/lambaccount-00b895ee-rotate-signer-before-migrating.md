---
id: lambaccount-00b895ee-rotate-signer-before-migrating
format: 2
title: Wallet refuses an ECDSA key once that key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an ECDSA key's account moves to real code; Lamport keys and new key roots keep working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00b895eeab6c72845dbbd1a3e28b8e7a983c4876'
  name: LambAccount
  code: verified
  code_url: https://etherscan.io/address/0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b#code
  proxy_of: '0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b'
  copies: 10
  family: 7d8b4df14ba81629dd8329d219a15dc8
  upgradeable: 'yes'
value:
  usd: 41
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: no-vouch
action: Sign with a Lamport key, or commit new key roots with commitKeys, before moving an ECDSA key's account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b'
  file: LambAccount.sol
  line: 95
  has: address recoveredAddress = ECDSA.recover(checksum, signature);
  says: an ECDSA redeemer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b'
  file: LambAccount.sol
  lines:
  - 90
  - 97
  has: if (recoveredAddress != claimedSigner)
  says: the recovered address must equal the signer proven in the key root
  for:
  - evidence-1
- id: posted
  source: '0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b'
  file: LambAccount.sol
  line: 83
  has: require(keyRoots[keyRoot] == KeyRootUsageStatus.POSTED, "Invalid key root");
  says: the key root used must be posted
  for:
  - what
- id: lamport
  source: '0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b'
  file: LambAccount.sol
  lines:
  - 100
  - 111
  has: if(!verify_u256(uint256(checksum), signature, publicKey))
  says: a Lamport signature of a committed Lamport key is accepted instead
  for:
  - action
  - evidence-2
  - justification
  - what
- id: commit
  source: '0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b'
  file: LambAccount.sol
  lines:
  - 141
  - 148
  has: keyRoots[newKeyRoots[i]] = KeyRootUsageStatus.POSTED;
  says: commitKeys posts new key roots, called through the EntryPoint or by the account itself
  for:
  - action
  - evidence-2
  - justification
- id: userop
  source: '0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b'
  file: LambAccount.sol
  lines:
  - 121
  - 124
  has: uint256 redeemerValidated = checkRedeemer(checksum, userOp.signature);
  says: the account validates its own operations with the redeemer in the signature
  for:
  - what
  - whose
- id: revert
  source: '0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b'
  file: ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: recover fails when ecrecover returns nothing
  for:
  - what
- id: count
  call: '0x00b895eeab6c72845dbbd1a3e28b8e7a983c4876'
  fn: keyRootCount()(uint256)
  is: '28'
  says: 28 key roots are posted at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00b895eeab6c72845dbbd1a3e28b8e7a983c4876'
  is: '22774857234403866'
  says: the wallet holds about 0.0228 ETH
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00b895ee, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LambAccount wallet: signatures from an ECDSA key or a Lamport key under one of 28 posted roots;
    an ECDSA key whose account takes code stops signing, and new roots can be posted with commitKeys or revoked.
    PQ-17, INFORMATIONAL (re-rated from LOW); a user''s wallet. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkRedeemer (LambAccount.sol:83-116) requires ECDSA.recover to equal a key committed in a POSTED root; Lamport path and commitKeys (141-148) remain; keyRootCount is 28"
  claims: "d3853a36d1b35d06a8ea21509b0ae5d60c700df48b055bbd59515f730db32fdd"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "44fef7521b5f808b4d969638f7386e9822eac40f659aed3dd8bf7b36a021759a"
related: []
---

## What happens

This smart wallet accepts an operation signed by a Lamport key or an ECDSA key committed in one of its 28 posted key roots. If an ECDSA key's account moves to real code, that key no longer signs: the recovery runs before any code of the the key. The Lamport keys still sign.

## Evidence

- The [verified source](https://etherscan.io/address/0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b#code) recovers an ECDSA signer and requires it to equal the key committed in the root.
- [commitKeys](https://etherscan.io/address/0x25cbbb2948ef75f0fc75ffff38f3d8822ab3245b#code) posts new key roots through a signed operation; a Lamport signature also redeems a root.

## Reviewer notes

### Mechanism

validateUserOp (lines 121-128, EntryPoint 0x5FF1...2789 only) passes the signature to checkRedeemer (lines 78-119). It requires the key root to be POSTED, then for type ECDSA checks a Merkle proof of the claimed signer in the root and requires ECDSA.recover of the hash to equal it; for type LAMPORT it checks a proof of the Lamport public key and the Lamport signature. A redeemed root becomes REDEEMED (one use). ECDSA.recover reverts when ecrecover returns zero, so under EIP-8151 an operation signed by an ECDSA key whose account holds real code fails validation. commitKeys (lines 141-148, EntryPoint or self) posts new roots; revokeKeys (lines 150-157) retires posted ones; upgrades are authorised only from the EntryPoint, that is, by a signed operation. keyRootCount is 28 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards the gas available, and no replay of this family exists.
- Ruled out: an ERC-1271 path for a key with code: checkRedeemer has none (lines 85-98).
- Ruled out: breaks by itself: the account's two operations (txs 0xa740ca3e... nonce 0 and 0x2fdf3744... nonce 1, both handleOps) carry redeemer type 0, Lamport, decoded from calldata, so nothing recorded used ECDSA.
- Ruled out: which of the 28 posted roots commit to an ECDSA key cannot be read on chain: the roots are Merkle roots of key hashes; the card does not claim that any does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
