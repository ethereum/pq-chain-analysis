---
id: wavecontract-f3de8119-rotate-signer-before-migrating
format: 2
title: Badge claims stop if the verifier account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier moves to real code; the factory owner can replace it, and claims are
  closed now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  name: WaveContract
  code: verified
  code_url: https://etherscan.io/address/0xf3de811943323797302e9fd1be3cc3569fe52ffa#code
  copies: 10
  family: 69fc7003f0957e0e6cca28da5fdd00b3
  upgradeable: 'no'
  admin: '0xe52f563767ac290ed6eade96079e3dc034f2260c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with the factory's changeVerifier before the verifier's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  file: contracts/core/WaveContract.sol
  line: 126
  has: address recoveredAddress = ecrecover(_prefixed(typedDataHash), v, r, s);
  says: claim recovers the permit's signer with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  file: contracts/core/WaveContract.sol
  lines:
  - 128
  - 131
  has: recoveredAddress != factory.verifier()
  says: claim reverts unless the recovered address is the factory's verifier
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  file: contracts/core/WaveContract.sol
  line: 133
  has: _mintReward(_msgSender(), rewardId);
  says: a valid permit mints the reward to the sender
  for:
  - what
- id: window
  source: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  file: contracts/core/WaveContract.sol
  lines:
  - 120
  - 121
  has: block.timestamp > endTimestamp
  says: claim reverts after endTimestamp
  for:
  - what
- id: factory
  storage: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  slot: '0x7'
  is: '0x00000000000000000000000080c0fc0a87add8560534dfac1d39987ed052cd1a'
  says: the factory this wave asks for its verifier is 0x80c0...cd1a
  for:
  - what
- id: verifier
  call: '0x80c0fc0a87add8560534dfac1d39987ed052cd1a'
  fn: verifier()(address)
  is: '0x75d14f0ae59003c0806b625b402a40340ffde634'
  says: the factory's verifier at the block
  for:
  - what
- id: verifiercode
  code: '0x75d14f0ae59003c0806b625b402a40340ffde634'
  is: empty
  says: the verifier has no code at the block
  for:
  - notes
- id: rotate
  source: '0x80c0fc0a87add8560534dfac1d39987ed052cd1a'
  file: contracts/core/WaveFactory.sol
  lines:
  - 44
  - 46
  has: function changeVerifier(address _verifier) public onlyOwner
  says: the factory owner can replace the verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fowner
  call: '0x80c0fc0a87add8560534dfac1d39987ed052cd1a'
  fn: owner()(address)
  is: '0x607291c9b3b03d8c2dc1f5f7f8db2b6a06c91183'
  says: the factory's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fownercode
  code: '0x607291c9b3b03d8c2dc1f5f7f8db2b6a06c91183'
  is: empty
  says: the factory owner is an account without code
  for:
  - action
  - evidence-2
- id: fownernonce
  nonce: '0x607291c9b3b03d8c2dc1f5f7f8db2b6a06c91183'
  is: 34
  says: the factory owner has sent 34 transactions
  for:
  - notes
- id: end
  call: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  fn: endTimestamp()(uint256)
  is: '1693785600'
  says: the claim window ends at 1693785600, 2023-09-04
  for:
  - evidence-3
  - justification
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp is past the window's end
  for:
  - justification
  - what
- id: reopen
  source: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  file: contracts/core/WaveContract.sol
  lines:
  - 94
  - 101
  has: function changeTimings(uint256 _startTimestamp, uint256 _endTimestamp)
  says: the owner can set new claim timings (onlyOwner, line 96)
  for:
  - evidence-3
  - what
- id: owner
  call: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  fn: owner()(address)
  is: '0xe52f563767ac290ed6eade96079e3dc034f2260c'
  says: the wave's owner at the block
  for:
  - evidence-3
  - what
- id: ownercode
  code: '0xe52f563767ac290ed6eade96079e3dc034f2260c'
  is: empty
  says: the wave's owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0xe52f563767ac290ed6eade96079e3dc034f2260c'
  is: 19
  says: the wave's owner has sent 19 transactions
  for:
  - notes
- id: airdrop
  source: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  file: contracts/core/WaveContract.sol
  line: 156
  has: function airdrop(ClaimParams[] memory params) public onlyOwner
  says: the owner can mint badges without a signature
  for:
  - what
- id: minted
  call: '0xf3de811943323797302e9fd1be3cc3569fe52ffa'
  fn: lastId()(uint256)
  is: '169'
  says: 169 badges were minted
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
- who: r-f3de8119, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WaveContract: claim mints a badge only on a permit ECDSA-recovered to the factory''s verifier,
    no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the verifier''s account
    takes real code, and the factory owner (live) can set a new one with changeVerifier. The claim window closed
    but the wave owner can reopen it. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim mints only on ecrecover == factory.verifier() (WaveContract.sol:126-131); changeVerifier is onlyOwner on a codeless factory owner; window ended, changeTimings can reopen"
  claims: "9027e7484dfd33163454e83aed1af70c2b6eecec042991b017949ef677440c4c"
related: []
---

## What happens

This badge contract mints a reward for a permit signed by the verifier its factory stores. Its claim window closed in September 2023; its owner can reopen it. If the verifier's account takes real code, claims fail until the factory owner replaces it; the owner can still airdrop badges.

## Evidence

- [claim](https://etherscan.io/address/0xf3de811943323797302e9fd1be3cc3569fe52ffa#code) recovers the permit's signer with ecrecover and reverts unless it is the factory's verifier.
- [changeVerifier](https://etherscan.io/address/0x80c0fc0a87add8560534dfac1d39987ed052cd1a#code) lets the factory's owner, an account without code, set a new verifier.
- [changeTimings](https://etherscan.io/address/0xf3de811943323797302e9fd1be3cc3569fe52ffa#code) lets this contract's owner reopen the window, which ended at timestamp 1693785600.

## Reviewer notes

### Mechanism

claim (WaveContract.sol, lines 110-134) checks the window (lines 117-121), hashes Permit(sender, rewardId, deadline), recovers the signer with ecrecover (line 126) and reverts unless it equals factory.verifier() (lines 128-131), then mints (line 133). factory is slot 7, the WaveFactory at 0x80c0...cd1a; its verifier() is 0x75d1...e634, an account without code and nonce 0. WaveFactory.changeVerifier (lines 44-46) is onlyOwner; the factory owner 0x6072...1183 has no code and nonce 34. The wave's owner 0xe52f...260c (no code, nonce 19) can call changeTimings (lines 94-101) to reopen the window, ended at 1693785600 while the block's timestamp is 1794969479, and airdrop (line 156) to mint without a signature. lastId is 169.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: claim compares only the ecrecover result (lines 126-131).
- Ruled out: a path closed for good: the window ended, but the wave's owner, an account without code that has sent 19 transactions, can reopen it with changeTimings.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: the other copies of this code (the row lists 10) were not read; each is its own wave of the same factory.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
