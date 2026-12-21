---
id: hymminerepoch-afdca7e9-rotate-signer-before-migrating
format: 2
title: HYM mining claims stop if the pool signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the pool signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  name: HYMMinerEpoch
  code: verified
  code_url: https://etherscan.io/address/0xafdca7e91a3322b65ee0a77a1b0628244f8200b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83937c8de8d591f95fdb624787c3339c6218d35f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the pool signer with setPoolSigner before its account takes real code.
evidence_level: source
checks:
- id: claim
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  line: 120
  has: function claimEpoch(
  says: claimEpoch is the miner's claim function
  for:
  - evidence-1
  - what
- id: pauseguard
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  line: 124
  has: ) external nonReentrant whenNotPaused {
  says: claims run only while the contract is not paused
  for:
  - what
- id: recover
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  line: 154
  has: address signer = hash.recover(signature);
  says: the claim's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  line: 156
  has: if (signer != poolSigner) revert NotSigner();
  says: the recovered address must equal the stored poolSigner
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  line: 164
  has: require(hymToken.transfer(msg.sender, amount), 'Transfer failed');
  says: a valid claim transfers HYM to the miner
  for:
  - evidence-1
  - what
- id: setter
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  lines:
  - 178
  - 182
  has: poolSigner = newSigner;
  says: setPoolSigner writes a new non-zero poolSigner, gated by onlyGov
  for:
  - action
  - evidence-1
  - justification
- id: gov
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  line: 29
  has: require(msg.sender == owner() || msg.sender == timelock, 'Only owner/timelock');
  says: onlyGov admits the owner or the timelock
  for:
  - action
  - justification
- id: fund
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  lines:
  - 340
  - 342
  has: require(hymToken.transferFrom(msg.sender, address(this), amount), 'Transfer failed');
  says: fundMining lets the owner deposit HYM
  for:
  - what
- id: ecrecover
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: zero
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 142
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: revert
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: owner
  call: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  fn: owner()(address)
  is: '0x83937c8de8d591f95fdb624787c3339c6218d35f'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x83937c8de8d591f95fdb624787c3339c6218d35f'
  is: empty
  says: 'the owner account has no code: a plain key'
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x83937c8de8d591f95fdb624787c3339c6218d35f'
  is: 37
  says: the owner has sent 37 transactions by the block
  for:
  - action
  - justification
  - what
- id: timelock
  call: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  fn: timelock()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no timelock is set
  for:
  - notes
- id: signer
  call: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  fn: poolSigner()(address)
  is: '0xb7a96f486b85fcd7f2a1ea1fe0673c497fea77d3'
  says: the stored pool signer at the block
  for:
  - what
- id: signercode
  code: '0xb7a96f486b85fcd7f2a1ea1fe0673c497fea77d3'
  is: empty
  says: the pool signer has no code
  for:
  - notes
- id: signernonce
  nonce: '0xb7a96f486b85fcd7f2a1ea1fe0673c497fea77d3'
  is: 12
  says: the pool signer has sent 12 transactions by the block
  for:
  - notes
- id: paused
  call: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: hymaddr
  call: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  fn: hymToken()(address)
  is: '0x1eebd99150bbbdadab8f55aeed07a9ce2ee78e2f'
  says: the token it pays out
  for:
  - what
- id: hymsym
  call: '0x1eebd99150bbbdadab8f55aeed07a9ce2ee78e2f'
  fn: symbol()(string)
  is: HYM
  says: the token is HYM
  for:
  - notes
- id: hymbal
  call: '0x1eebd99150bbbdadab8f55aeed07a9ce2ee78e2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  is: '0'
  says: the contract holds no HYM
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: ownerhym
  call: '0x1eebd99150bbbdadab8f55aeed07a9ce2ee78e2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x83937c8de8d591f95fdb624787c3339c6218d35f'
  is: '204799899500000000000000000'
  says: the owner holds 204,799,899.5 HYM
  for:
  - what
- id: supply
  call: '0x1eebd99150bbbdadab8f55aeed07a9ce2ee78e2f'
  fn: totalSupply()(uint256)
  is: '210000000000000000000000000'
  says: 210,000,000 HYM exist
  for:
  - notes
- id: paid
  call: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  fn: totalPaid()(uint256)
  is: '0'
  says: totalPaid is zero at the block
  for:
  - notes
- id: cap
  call: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  fn: programCap()(uint256)
  is: '100000000000000000000000'
  says: the program cap is 100,000 HYM
  for:
  - notes
- id: budget
  call: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  fn: getRemainingBudget()(uint256)
  is: '2300000000000000000000'
  says: 2,300 HYM of the current epoch's budget is left
  for:
  - notes
- id: nohym
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  line: 331
  has: require(token != address(hymToken), 'Cannot recover HYM');
  says: the owner's token recovery refuses HYM
  for:
  - notes
- id: same-call
  source: '0xafdca7e91a3322b65ee0a77a1b0628244f8200b1'
  file: contracts/HYMMiner.sol
  lines:
  - 153
  - 164
  has: bytes32 hash = _hashTypedDataV4(structHash);
  says: the signature is checked in the same call that pays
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
- who: r-afdca7e9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HYMMinerEpoch 0xafdca7e9: claimEpoch recovers an EIP-712 claim with OZ 4.x ECDSA.recover and
    pays HYM only if the result equals the stored poolSigner (0xb7a9...77d3, no code, nonce 12). OZ recover reverts
    on a zero recovery, so if the signer''s account takes real code every claim reverts; an EIP-7702 delegation
    keeps working. setPoolSigner (onlyGov: the owner or the timelock) replaces the key. At block 26438999 the owner
    0x8393...d35f has no code, nonce 37 and holds 204.8M of the 210M HYM; timelock is zero; the contract is not
    paused, holds 0 HYM and 0 ETH, and totalPaid is 0. The owner can fund it with fundMining, so the path is dormant,
    not closed. Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms claimEpoch requires poolSigner recovery and permits signer rotation; pinned reads establish the unfunded, dormant path can reopen. No duplicate is filed."
  claims: "509ab64a219b053a2f49344f10e3901ba972bdfa4fea28e0d0e17359d7642d3c"
related: []
---

## What happens

This HYM mining contract pays a miner's claim only with a signature that ECDSA recovers to the stored pool signer. It holds no HYM or ETH at this block; the owner, who holds HYM, can fund it. If the signer's account takes real code, every claim fails; an EIP-7702 delegation still works.

## Evidence

- [claimEpoch](https://etherscan.io/address/0xafdca7e91a3322b65ee0a77a1b0628244f8200b1#code) pays only if ECDSA recovers the stored poolSigner; setPoolSigner replaces it.

## Reviewer notes

### Mechanism

claimEpoch (HYMMiner.sol 120-172, whenNotPaused) builds an EIP-712 hash of the caller, epoch, amount, token, this contract and chain id, recovers it with OpenZeppelin ECDSA.recover (line 154), and reverts with NotSigner unless the result equals poolSigner (156). It then transfers HYM to the caller (164). ECDSA.recover calls ecrecover (ECDSA.sol 139) and reverts 'ECDSA: invalid signature' when it returns zero (140-142, 26-27). Under EIP-8151 a signer with real code recovers to zero, so every claim reverts. setPoolSigner (178-182, onlyGov) replaces the key; onlyGov admits owner() or timelock (29). At block 26,438,999: owner() is 0x8393...d35f, an account with no code and nonce 37, holding 204,799,899.5 of the 210,000,000 HYM; timelock() is zero; poolSigner() is 0xb7a9...77d3, no code, nonce 12; paused() is false; the contract holds 0 HYM and 0 ETH; totalPaid() is 0; programCap is 100,000 HYM and getRemainingBudget() reports 2,300 HYM left in the current epoch. fundMining (340-342, onlyOwner) lets the owner deposit HYM, so the claim path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claimEpoch compares only the ECDSA recovery with poolSigner (lines 153-156).
- Ruled out: a direct path: no function pays HYM out other than claimEpoch; emergencyRecoverToken refuses HYM (line 331).
- Ruled out: path closed for good: the contract holds no HYM, but the owner, an account with no code that holds most HYM, can fund it with fundMining, and the contract is not paused.
- Ruled out: a signature relied on earlier and checked later: the signed claim is checked in the same call that pays it, and the contract holds no HYM at the block, so no claim can be paid now.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: unused implementation: the address is not a proxy target; it is a standalone contract with its own owner, signer and token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
