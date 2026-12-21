---
id: tokenreward-90e2c586-rotate-signer-before-migrating
format: 2
title: Campaign contract's signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner, still active, can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  name: TokenReward
  code: verified
  code_url: https://etherscan.io/address/0x90e2c586f0fa91ca8e47148509a91f46a578e7cc#code
  copies: 2
  family: d0d644f209858e305e6765448e37a542
  upgradeable: 'no'
  admin: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  line: 33
  has: contract TokenReward is EIP712 {
  says: the verified source names the contract TokenReward
  for:
  - name
- id: verify-eq
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  line: 365
  has: return ECDSA.recover(hash, signature) == signer;
  says: a signature counts only if it recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: ECDSA.sol
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, with no ERC-1271 branch
  for:
  - what
- id: sig-activate
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  lines:
  - 129
  - 135
  has: _hashActiveCampaign(_cid, msg.sender, _token, _amountPerAddress, _totalAddress)
  says: activateCampaign requires the signer's signature
  for:
  - what
- id: sig-withdraw
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  lines:
  - 161
  - 167
  has: _hashWithdraw(_cid),
  says: withdraw requires the signer's signature
  for:
  - what
- id: sig-claim
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  lines:
  - 192
  - 198
  has: _hashClaim(_cid, _dummyId, _expiredAt, _claimTo),
  says: claim requires the signer's signature
  for:
  - what
- id: sig-admin
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  lines:
  - 221
  - 227
  has: _hashUpdateCampaignAdmin(_cid, _salt, config.admin, _admin),
  says: updateCampaignAdmin requires the signer's signature
  for:
  - what
- id: claim-bad-sig
  call: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  data: '0x6387d72400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041abababababababababababababababababababababababababababababababab01010101010101010101010101010101010101010101010101010101010101011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a claim signed by another key is refused
  for:
  - what
- id: activate-bad-sig
  call: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  data: '0xd28823e4000000000000000000000000000000000000000000000000000000000000000500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041abababababababababababababababababababababababababababababababab01010101010101010101010101010101010101010101010101010101010101011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: activating a campaign with a signature by another key is refused
  for:
  - what
- id: pause-guard
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  line: 369
  has: require(!paused, "Contract paused");
  says: activateCampaign and claim revert while the contract is paused
  for:
  - notes
- id: not-paused
  call: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: signer
  call: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  fn: signer()(address)
  is: '0x990299f3bff83b286c971fb9d5691d7ccde284d4'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signer-eoa
  code: '0x990299f3bff83b286c971fb9d5691d7ccde284d4'
  is: empty
  says: the signer's account has no code today, so its signatures count now
  for:
  - what
- id: rotate-gate
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  line: 236
  has: require(msg.sender == owner, "Not the owner");
  says: updateSigner is callable by the owner only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate-write
  source: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  file: TokenReward.sol
  lines:
  - 235
  - 241
  has: signer = _signer;
  says: updateSigner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: rotate-owner-ok
  call: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  data: '0xa7ecd37e0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
  is: 0x
  says: updateSigner called by the owner succeeds at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x90e2c586f0fa91ca8e47148509a91f46a578e7cc'
  fn: owner()(address)
  is: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
  says: the owner at the block
  for:
  - justification
- id: owner-nonce
  nonce: '0xae4d2f063b6e75921938445c8ba78e45d268c783'
  min: 1028
  says: the owner is an account that has sent transactions
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90e2c586, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenReward (Galxe; Blockscout-verified source): activateCampaign, withdraw, claim and updateCampaignAdmin
    need the stored signer''s ECDSA signature; the live owner replaces it with updateSigner. PQ-17, INFORMATIONAL
    (re-rated from LOW), confirmed. Rebuilt on the Blockscout source after a refuter objected to the header/text
    conflict over verification; third refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (TokenReward.sol:365) compares ecrecover only with stored signer, gating activate/withdraw/claim/admin; owner-only updateSigner (235-241) succeeds from live owner at the block"
  claims: "8368d92b0d083ac3b53443889c60982d39279285cbd2ddc8a54ac1e1f3fd3365"
related: []
---

## What happens

This reward campaign contract activates campaigns, pays claims, returns withdrawals and changes campaign admins on a signature from one stored signer key. If that signer's account moves to real code, these actions stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_verify](https://etherscan.io/address/0x90e2c586f0fa91ca8e47148509a91f46a578e7cc#code) compares the recovered address with the stored signer, and updateSigner lets the owner replace it.

## Reviewer notes

### Mechanism

_verify (TokenReward.sol, lines 360-366) returns ECDSA.recover(hash, signature) == signer; ECDSA.recover calls the ecrecover builtin, which forwards all gas (ECDSA.sol line 67). activateCampaign (lines 129-135), withdraw (161-167), claim (192-198) and updateCampaignAdmin (221-227) each require _verify to be true, else revert 'Invalid signature'. activateCampaign and claim also carry onlyNoPaused (lines 125, 189), which reverts when paused is set (line 369); paused() is false at the block. signer() is 0x9902...84d4, an account with no code. updateSigner (lines 235-241) requires msg.sender == owner and a nonzero address, then writes signer; the owner is 0xae4d...c783, an account with nonce 1028, and the call from it succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verify only compares ECDSA.recover with signer (line 365), and neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a rated issue: ecrecover is the builtin with all gas forwarded, so nothing fails with nobody migrating.
- Ruled out: a voucher rechecked later: claim signatures carry an expiry (line 191) and the owner can already void every outstanding one with updateSigner, so migrating adds nothing for claimers.
- Ruled out: an owner path that moves campaign funds without a signature: the owner-only functions are updateSigner, updateOwner and updatePaused (lines 235-257); receive and fallback only forward incoming ETH to the owner.
- Ruled out: a dead owner: owner() is an account with nonce 1028 and updateSigner called from it succeeds at the block.
- Ruled out: a paused or unset contract: paused() is false and signer() is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
