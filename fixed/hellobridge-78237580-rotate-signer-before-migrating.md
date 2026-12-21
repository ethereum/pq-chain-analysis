---
id: hellobridge-78237580-rotate-signer-before-migrating
format: 2
title: HelloBridge withdraw signers must be replaced before moving to real code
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
  address: '0x7823758064403089f2500e10b58ad75536b868af'
  name: HelloBridge
  code: verified
  code_url: https://etherscan.io/address/0x7823758064403089f2500e10b58ad75536b868af#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeeab090ae215cb15d40f70e1f53eb8f34210dc09'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a withdraw signer with setWithdrawSigner or setWithdrawSigner2 before that signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x7823758064403089f2500e10b58ad75536b868af'
  file: contracts/HelloBridge.sol
  line: 221
  has: address signer = ecrecover(hash, v, r, s);
  says: recoverSigner recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x7823758064403089f2500e10b58ad75536b868af'
  file: contracts/HelloBridge.sol
  lines:
  - 338
  - 344
  has: if (recoverSigner(ethSignedHash, signature2) != withdrawSigner2) {
  says: claimFromChain reverts unless the two signatures recover to withdrawSigner1 and withdrawSigner2
  for:
  - evidence-1
  - justification
  - what
- id: set1-src
  source: '0x7823758064403089f2500e10b58ad75536b868af'
  file: contracts/HelloBridge.sol
  lines:
  - 416
  - 422
  has: withdrawSigner1 = _withdrawSigner;
  says: the owner-only setWithdrawSigner replaces the first signer
  for:
  - action
  - evidence-2
  - justification
- id: set2-src
  source: '0x7823758064403089f2500e10b58ad75536b868af'
  file: contracts/HelloBridge.sol
  lines:
  - 424
  - 430
  has: withdrawSigner2 = _withdrawSigner2;
  says: the owner-only setWithdrawSigner2 replaces the second signer
  for:
  - action
  - evidence-2
  - justification
- id: sig1
  storage: '0x7823758064403089f2500e10b58ad75536b868af'
  slot: 1
  is: '0x0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  says: the first withdraw signer is set
  for:
  - what
- id: sig2
  storage: '0x7823758064403089f2500e10b58ad75536b868af'
  slot: 2
  is: '0x000000000000000000000000c52dd6a52400763af5673633c4887c9d643aa6a5'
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
  code: '0xc52dd6a52400763af5673633c4887c9d643aa6a5'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: claim-open
  call: '0x7823758064403089f2500e10b58ad75536b868af'
  fn: claimPaused()(bool)
  args: []
  is: false
  says: claims are not paused
  for:
  - what
- id: store-wired
  call: '0x29e95a16c277b97d04de93655ce7c08d1480d410'
  fn: bridgeContract()(address)
  args: []
  is: '0x7823758064403089f2500e10b58ad75536b868af'
  says: the store accepts updates from this bridge
  for:
  - notes
- id: held
  call: '0x411099c0b413f4feddb10edf6a8be63bd321311c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7823758064403089f2500e10b58ad75536b868af'
  is: 844867476852926011378114045
  says: the bridge holds about 844.9 million HELLO (18 decimals)
  for:
  - what
- id: owner
  storage: '0x7823758064403089f2500e10b58ad75536b868af'
  slot: 0
  is: '0x000000000000000000000000eeab090ae215cb15d40f70e1f53eb8f34210dc09'
  says: the owner is the Safe 0xeeab...dc09
  for:
  - action
  - evidence-2
- id: threshold
  call: '0xeeab090ae215cb15d40f70e1f53eb8f34210dc09'
  fn: getThreshold()(uint256)
  args: []
  is: 1
  says: the owner Safe needs one owner's approval
  for:
  - action
  - evidence-2
- id: owners
  call: '0xeeab090ae215cb15d40f70e1f53eb8f34210dc09'
  fn: getOwners()(address[])
  args: []
  is:
  - '0xc697515abc27742e99f5346208867cfc72e058d7'
  - '0x554328f899fa4a19dfb3984d11a3a1e50910703a'
  says: the Safe has two owners
  for:
  - action
- id: owner1-live
  nonce: '0x554328f899fa4a19dfb3984d11a3a1e50910703a'
  is: 112
  says: a Safe owner has sent 112 transactions
  for:
  - notes
- id: set1-owner
  call: '0x7823758064403089f2500e10b58ad75536b868af'
  data: '0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0xeeab090ae215cb15d40f70e1f53eb8f34210dc09'
  is: 0x
  says: the owner can set the first withdraw signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set2-owner
  call: '0x7823758064403089f2500e10b58ad75536b868af'
  data: '0xa717640b000000000000000000000000c52dd6a52400763af5673633c4887c9d643aa6a5'
  from: '0xeeab090ae215cb15d40f70e1f53eb8f34210dc09'
  is: 0x
  says: the owner can set the second withdraw signer
  for:
  - action
  - justification
  - what
- id: set1-other
  call: '0x7823758064403089f2500e10b58ad75536b868af'
  data: '0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any other caller is refused by the owner check
  for:
  - action
  - evidence-2
- id: rescue
  source: '0x7823758064403089f2500e10b58ad75536b868af'
  file: contracts/HelloBridge.sol
  lines:
  - 490
  - 501
  has: function migrateBridge(address bridgeAddress) external onlyOwner {
  says: the owner can move the whole HELLO balance to a new bridge once paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78237580, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HelloBridge: claims need two stored signers'' ECDSA signatures; the owner Safe replaces them.
    PQ-17 migration notice, INFORMATIONAL (was LOW): breaks only if the key holder moves its account to real code;
    the key can be replaced first. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimFromChain needs two ecrecover signatures equal to the two stored signers, both set, claims open as the card says; the owner Safe replaces them"
  claims: "dbe7062dfb75c0c7575747f79e502b6d3ce9a4fc25455a2128e7034658defed5"
related: []
---

## What happens

This bridge pays a HELLO claim only when two ECDSA signatures match its two stored withdraw signers. Both are set, claims are open, and it holds about 845 million HELLO. A signer whose account takes real code stops claims until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [claimFromChain](https://etherscan.io/address/0x7823758064403089f2500e10b58ad75536b868af#code) requires two signatures recovered with ecrecover to equal withdrawSigner1 and withdrawSigner2.
- The owner replaces each signer with [setWithdrawSigner and setWithdrawSigner2](https://etherscan.io/address/0x7823758064403089f2500e10b58ad75536b868af#code); the owner is a 1-of-2 Safe.

## Reviewer notes

### Mechanism

HelloBridge.sol: claimFromChain (lines 313-358) reads the caller's withdrawn total from the store, hashes the caller, the claimed total, the source chain, this chain and this address, and requires recoverSigner (lines 192-227, plain ecrecover, no ERC-1271 branch) of signature1 to equal withdrawSigner1 and of signature2 to equal withdrawSigner2 (lines 338-344), then transfers HELLO to the caller. claimFromChainSolana (lines 360-407) is callable only by the adaptor and checks the same two signers (lines 387-393). setWithdrawSigner and setWithdrawSigner2 (lines 416-430) are onlyOwner and overwrite either signer. The owner is a Safe 1.4.1 with threshold 1 and two EOA owners that have sent transactions. migrateBridge (lines 490-501) lets the owner move all HELLO to a new bridge once deposits and claims are paused, so tokens are not locked if a signer breaks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: recoverSigner uses ecrecover only and claimFromChain compares the result with the stored addresses directly (lines 192-227, 338-344).
- Ruled out: key-state: both withdraw signers are set (slots 1 and 2) and have no code at the block; neither has sent a transaction, which is expected for off-chain signing keys.
- Ruled out: path-closed: claimPaused and depositPaused are false at the block, and the store's bridgeContract is this address.
- Ruled out: setter: eth_call of both setters from the owner Safe succeeds; from another caller it reverts with OwnableUnauthorizedAccount.
- Ruled out: direct-path: no function releases a claim without the two signatures; migrateBridge is an owner rescue of the whole balance, not a user claim.
- Ruled out: breaks-by-itself: ecrecover is called through Solidity's builtin, which forwards all remaining gas, so no fixed gas amount fails under the change alone.
- Ruled out: copies: the same code runs at 0x0eeb3852f67e6391454df07c7ebda9b30da444e3, which has its own card; it is not set up at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
