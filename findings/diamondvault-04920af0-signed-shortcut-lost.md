---
id: diamondvault-04920af0-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose gasless redemption, keep redeem
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path breaks for such holders; the direct redeem still works, and no shares exist
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04920af005daa5096bbc86481b074f95da078a17'
  name: DiamondVault
  code: verified
  code_url: https://etherscan.io/address/0xfdf8fc67d616e280b94d6ddddebe833002a39903#code
  proxy_of: '0xfdf8fc67d616e280b94d6ddddebe833002a39903'
  copies: 7
  family: 5f437ef9ce02bd68f9c7bf8b6736344f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Redeem directly with redeem, not redeemBySig, before moving the account to real code.
evidence_level: source
checks:
- id: sigcheck
  source: '0xfdf8fc67d616e280b94d6ddddebe833002a39903'
  file: DiamondVault.eth.sol
  line: 193
  has: if (_recover(h, ownerSig) != owner_) revert BadSig();
  says: redeemBySig compares the recovered address with the named share owner and reverts on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfdf8fc67d616e280b94d6ddddebe833002a39903'
  file: DiamondVault.eth.sol
  line: 204
  has: return ecrecover(h, v, r, vs_);
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
  - what
- id: deadline
  source: '0xfdf8fc67d616e280b94d6ddddebe833002a39903'
  file: DiamondVault.eth.sol
  line: 189
  has: if (block.timestamp > deadline) revert Expired();
  says: a signed redemption expires at its deadline
  for:
  - notes
- id: nonce
  source: '0xfdf8fc67d616e280b94d6ddddebe833002a39903'
  file: DiamondVault.eth.sol
  line: 190
  has: if (usedRedeemNonce[nonce]) revert NonceUsed();
  says: each signed redemption nonce works once
  for:
  - notes
- id: directfn
  source: '0xfdf8fc67d616e280b94d6ddddebe833002a39903'
  file: DiamondVault.eth.sol
  line: 176
  has: function redeem(uint256 shares, uint256[] calldata minAmounts, address to)
  says: redeem is the direct call that burns the caller's own shares
  for:
  - action
  - justification
  - what
- id: depguard
  source: '0xfdf8fc67d616e280b94d6ddddebe833002a39903'
  file: DiamondVault.eth.sol
  line: 137
  has: if (depositsPaused) revert Paused();
  says: deposits are refused only while depositsPaused is set
  for:
  - what
- id: firstdep
  source: '0xfdf8fc67d616e280b94d6ddddebe833002a39903'
  file: DiamondVault.eth.sol
  line: 143
  has: if (ts == 0) {
  says: a deposit into an empty vault takes the first-deposit branch
  for:
  - notes
- id: supply
  call: '0x04920af005daa5096bbc86481b074f95da078a17'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block, so no one can redeem yet
  for:
  - justification
  - what
- id: unpaused
  call: '0x04920af005daa5096bbc86481b074f95da078a17'
  fn: depositsPaused()(bool)
  is: false
  says: deposits are not paused at the block
  for:
  - what
- id: live
  call: '0x04920af005daa5096bbc86481b074f95da078a17'
  fn: redeemBySig(address,uint256,uint256[],address,uint256,uint64,bytes)(uint256[])
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - 1
  - - 0
    - 0
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - 7
  - 4102444800
  - '0x2db972cf45a34ddc667659fbe8312ad5f23166c74d411f4893bc0ff3884e8dac637a6863546ddcf946f530316469f573570cfbc65475b801c91b151953fae61c1c'
  is:
  - 0
  - 0
  override:
    '0x04920af005daa5096bbc86481b074f95da078a17':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xb2e2744e90745349fccf5bc9b4d98bb4c89c9ed59016a187ad2645d480853bfb': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: with shares given to a throwaway owner by a state override, the owner's own signature is accepted
  for:
  - notes
- id: wrongkey
  call: '0x04920af005daa5096bbc86481b074f95da078a17'
  fn: redeemBySig(address,uint256,uint256[],address,uint256,uint64,bytes)(uint256[])
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - 1
  - - 0
    - 0
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - 7
  - 4102444800
  - '0xca3e42c66697bb4a511204d9b26600cb50c56861acb790c1f83cc7bd738e05bf6a045ec2ea03d9d2d46851fc34ff648d92c6c2b56b690805b254534e9493f3d01b'
  reverts_with: '0x05312688'
  override:
    '0x04920af005daa5096bbc86481b074f95da078a17':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xb2e2744e90745349fccf5bc9b4d98bb4c89c9ed59016a187ad2645d480853bfb': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: the same call signed by another key reverts
  for:
  - notes
- id: direct
  call: '0x04920af005daa5096bbc86481b074f95da078a17'
  fn: redeem(uint256,uint256[],address)(uint256[])
  args:
  - 1
  - - 0
    - 0
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  from: '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  is:
  - 0
  - 0
  override:
    '0x04920af005daa5096bbc86481b074f95da078a17':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xb2e2744e90745349fccf5bc9b4d98bb4c89c9ed59016a187ad2645d480853bfb': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: with the same override the holder's direct redeem succeeds
  for:
  - action
  - justification
- id: nostub
  call: '0x04920af005daa5096bbc86481b074f95da078a17'
  data: '0x3ee7ba5d00000000000000000000000000000000000000000000000000000000000057b0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000057b0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418bec952d78308abf267582a46a10dc59fbb9a8300f9e6c30d44194f58719adaf11b94d385c7f34ebc17cc11722a6f6bac7e3bb2b21bec0c285a5b6c4167f5fe11c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x05312688'
  says: signed for an owner with no code by another key, the call reverts
  for:
  - what
- id: stub
  call: '0x04920af005daa5096bbc86481b074f95da078a17'
  data: '0x3ee7ba5d00000000000000000000000000000000000000000000000000000000000057b0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000057b0000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418bec952d78308abf267582a46a10dc59fbb9a8300f9e6c30d44194f58719adaf11b94d385c7f34ebc17cc11722a6f6bac7e3bb2b21bec0c285a5b6c4167f5fe11c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x05312688'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x631626ba7e60e01b60005260206000f3'
  says: the identical call reverts the same when the owner has code that answers the ERC-1271 magic value, so the
    owner's code is never asked
  for:
  - what
- id: code
  code: '0x04920af005daa5096bbc86481b074f95da078a17'
  is: contract
  bytes: 45
  says: the address holds a 45-byte contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x04920af0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: redeemBySig uses plain ecrecover with no ERC-1271 branch while the direct
    redeem still works; dormant (total supply 0, deposits open); refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemBySig recovers with plain ecrecover and compares to owner_ (DiamondVault.eth.sol:193,204); direct redeem exists (176); supply 0 and deposit has only the depositsPaused guard (137), so dormant."
  claims: "1f986079c83d90b176c99ecf8e49d760a4956189ee23e5152043bdd197b602ac"
related: []
---

## What happens

A share holder can redeem directly, or by a signature that a keeper submits. The signature is recovered with plain ecrecover and never asked of the owner's code, so a holder whose account takes real code loses that path. No shares exist yet and deposits are open, so the path is dormant.

## Evidence

- [redeemBySig](https://etherscan.io/address/0x04920af005daa5096bbc86481b074f95da078a17#code) accepts only a recovered address equal to the share owner.

## Reviewer notes

### Mechanism

sigcheck and recover: the recovered address must equal the named owner, with no ERC-1271 branch (stub and nostub revert alike). deadline and nonce bound each signature. live and direct show both paths run once shares exist; supply shows none exist; unpaused and depguard show the first deposit can start it.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: stub and nostub revert the same.
- Ruled out: a closed path: supply is zero, but unpaused and firstdep show a deposit is accepted, so the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
