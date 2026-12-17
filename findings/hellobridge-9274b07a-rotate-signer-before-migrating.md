---
id: hellobridge-9274b07a-rotate-signer-before-migrating
format: 2
title: Paused HelloBridge withdraw signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if a withdraw signer moves to real code; the owner Safe can replace either signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  name: HelloBridge
  code: verified
  code_url: https://etherscan.io/address/0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2285a8c0408d47e3b5e611ca3db078d51af3259'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a withdraw signer with setWithdrawSigner or setWithdrawSigner2 before that signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  file: src/HelloBridge.sol
  lines:
  - 143
  - 149
  has: if (hash.toEthSignedMessageHash().recover(signature2) != withdrawSigner2) {
  says: claimFromChain reverts unless the two signatures recover to withdrawSigner1 and withdrawSigner2
  for:
  - evidence-1
  - justification
  - what
- id: set1-src
  source: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  file: src/HelloBridge.sol
  lines:
  - 167
  - 178
  has: withdrawSigner1 = _withdrawSigner;
  says: the owner-only setWithdrawSigner replaces the first signer
  for:
  - action
  - evidence-2
  - justification
- id: set2-src
  source: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  file: src/HelloBridge.sol
  lines:
  - 180
  - 191
  has: withdrawSigner2 = _withdrawSigner2;
  says: the owner-only setWithdrawSigner2 replaces the second signer
  for:
  - action
  - evidence-2
  - justification
- id: unpause-src
  source: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  file: src/HelloBridge.sol
  lines:
  - 225
  - 230
  has: function setPaused(bool depositPaused_, bool claimPaused_) external onlyOwner {
  says: the owner can lift the pause
  for:
  - what
- id: set-store-src
  source: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  file: src/HelloBridge.sol
  lines:
  - 232
  - 243
  has: store = HelloBridgeStore(a_);
  says: the owner can point the bridge at another store
  for:
  - what
- id: sig1
  call: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  fn: withdrawSigner1()(address)
  args: []
  is: '0x2b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  says: the first withdraw signer is set
  for:
  - what
- id: sig2
  call: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  fn: withdrawSigner2()(address)
  args: []
  is: '0xb326779e07d9432c0e107ce2251eb54aee125831'
  says: the second withdraw signer is set
  for:
  - what
- id: sig1-code
  code: '0x2b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: sig2-code
  code: '0xb326779e07d9432c0e107ce2251eb54aee125831'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: claim-paused
  call: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  fn: claimPaused()(bool)
  args: []
  is: true
  says: claims are paused
  for:
  - what
- id: deposit-paused
  call: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  fn: depositPaused()(bool)
  args: []
  is: true
  says: deposits are paused
  for:
  - what
- id: claim-reverts
  call: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  data: '0xebc6ff9d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000038000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x9e87fac8'
  says: a claim reverts with Paused() before any signature is read
  for:
  - what
- id: held
  call: '0x411099c0b413f4feddb10edf6a8be63bd321311c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  is: 0
  says: the bridge holds no HELLO
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  is: 0
  says: the bridge holds no ETH
  for:
  - what
- id: store-other
  call: '0x29e95a16c277b97d04de93655ce7c08d1480d410'
  fn: bridgeContract()(address)
  args: []
  is: '0x7823758064403089f2500e10b58ad75536b868af'
  says: the store this bridge uses now accepts updates only from another bridge
  for:
  - what
- id: owner
  call: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  fn: owner()(address)
  args: []
  is: '0xc2285a8c0408d47e3b5e611ca3db078d51af3259'
  says: the owner is the Safe 0xc228...3259
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xc2285a8c0408d47e3b5e611ca3db078d51af3259'
  fn: getThreshold()(uint256)
  args: []
  is: 2
  says: the owner Safe needs two owners' approval
  for:
  - action
  - evidence-2
- id: owners
  call: '0xc2285a8c0408d47e3b5e611ca3db078d51af3259'
  fn: getOwners()(address[])
  args: []
  is:
  - '0xc697515abc27742e99f5346208867cfc72e058d7'
  - '0x554328f899fa4a19dfb3984d11a3a1e50910703a'
  - '0x118416b3707d608de94665bfce583bed383e48be'
  says: the Safe has three owners
  for:
  - evidence-2
- id: safe-nonce
  call: '0xc2285a8c0408d47e3b5e611ca3db078d51af3259'
  fn: nonce()(uint256)
  args: []
  is: 212
  says: the owner Safe has executed 212 transactions
  for:
  - notes
- id: set1-other
  call: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  data: '0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: any caller other than the owner is refused
  for:
  - action
  - evidence-2
  - justification
- id: set1-owner
  call: '0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd'
  data: '0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0xc2285a8c0408d47e3b5e611ca3db078d51af3259'
  is: 0x
  says: the owner Safe can set the first withdraw signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9274b07a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: HelloBridge claims need ECDSA signatures from two stored withdraw signers
    (no ERC-1271); the owner, a 2-of-3 Safe, can replace either signer. Dormant: paused, holds no HELLO or ETH,
    and its store now accepts a newer bridge; the Safe can unpause and set a new store. One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimFromChain checks two ECDSA signers (HelloBridge.sol:143-149), owner Safe can reset them (167-191); paused, 0 HELLO, store points elsewhere: all read at the block"
  claims: "8f21a7eb625ac824bde5ea23d04d246ec93a242e98ac2196ddad9ad61ac20c07"
related: []
---

## What happens

This HelloBridge pays a HELLO claim only when two stored withdraw signers both sign with ECDSA. It is paused, holds no HELLO, and its store now records another bridge. If restarted, a signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [claimFromChain](https://etherscan.io/address/0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd#code) recovers both signatures with ECDSA and reverts unless they match withdrawSigner1 and withdrawSigner2.
- The owner, a 2-of-3 [Safe](https://etherscan.io/address/0xc2285a8c0408d47e3b5e611ca3db078d51af3259), can replace either signer with [setWithdrawSigner or setWithdrawSigner2](https://etherscan.io/address/0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd#code).

## Reviewer notes

### Mechanism

claimFromChain (HelloBridge.sol, lines 123-158) builds a hash of the caller, the amount, both chain ids and this address, recovers two signatures with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 152) and reverts unless they recover to withdrawSigner1 and withdrawSigner2 (lines 143-149). It then records the withdrawal in the external store and transfers HELLO from its own balance. setWithdrawSigner and setWithdrawSigner2 (lines 167-191) are onlyOwner and replace either signer. At the block, claims and deposits are paused, the bridge holds 0 HELLO and 0 ETH, and the store's bridgeContract is 0x7823758064403089f2500e10b58ad75536b868af, so the store would refuse this bridge's writes. The owner Safe (2 of 3, Safe 1.3.0) can lift the pause (setPaused, line 225) and point the bridge at a new store (setBridgeStore, line 232), so the signed path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: claimFromChain has none; it compares only the ECDSA-recovered addresses (lines 143-149).
- Ruled out: a path closed for good: the owner Safe is live (nonce 212 on the Safe, owners with 75, 112 and 72 transactions) and can unpause and set a new store, so the path can reopen.
- Ruled out: a key already with code: both withdraw signers have no code at the block.
- Ruled out: the successor bridge 0x7823758064403089f2500e10b58ad75536b868af runs other code (different code hash), holds HELLO, and already has its own confirmed card (hellobridge-78237580-rotate-signer-before-migrating).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
