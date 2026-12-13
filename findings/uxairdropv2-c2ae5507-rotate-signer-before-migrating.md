---
id: uxairdropv2-c2ae5507-rotate-signer-before-migrating
format: 2
title: UXLINK airdrop claims stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; a manager can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  name: UXAirdropV2
  project: uxlink
  label: 'deployed by UXLINK: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xc2ae5507720cac7c5e82349e93379768cb19545b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 2008
impact: liveness
action: Call setSigner with a new key before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  file: contracts/libs/UXSign.sol
  line: 36
  has: return (signer == hash.toEthSignedMessageHash().recover(signature));
  says: the claim signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  file: contracts/AirdropNFT/UXAirdropV2.sol
  lines:
  - 40
  - 49
  has: TransferHelper.safeTransfer(uxerc20token, msg.sender, amountAfterFee);
  says: after a valid signature, claimERC20 pays the claimed token to the caller
  for:
  - what
- id: setsigner
  source: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  file: contracts/libs/UXSign.sol
  lines:
  - 43
  - 44
  has: function setSigner(address _addr) external onlyManager {
  says: a manager can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlymanager
  source: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  file: contracts/libs/Manager.sol
  line: 29
  has: function setManager(address one, bool val) public onlyManager {
  says: managers are a set that managers maintain
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  slot: '0x1'
  is: '0x000000000000000000000000ad200628e5854d0383db8f4e05262140df6f16a0'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xad200628e5854d0383db8f4e05262140df6f16a0'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: rotated-before
  storage: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  slot: '0x1'
  is: '0x0000000000000000000000009460122656c9119b0f880f47ec6b9c231fd2d4cb'
  at: 26000000
  says: an earlier signer was stored at block 26,000,000
  for:
  - justification
- id: rotated-after
  storage: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  slot: '0x1'
  is: '0x000000000000000000000000ad200628e5854d0383db8f4e05262140df6f16a0'
  at: 26341792
  says: the signer was replaced by block 26,341,792, so a manager was live then
  for:
  - justification
- id: balance
  call: '0x3991b07b2951a4300da8c76e7d2c7edde861fef3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  is: '1273591000000000000000000'
  says: the contract holds 1,273,591 UXLINK for claims
  for:
  - evidence-2
  - whose
- id: token
  call: '0x3991b07b2951a4300da8c76e7d2c7edde861fef3'
  fn: symbol()(string)
  is: UXLINK
  says: the claimed token is UXLINK
  for:
  - evidence-2
  - what
- id: claim-tx
  tx: '0xb12aa3f220ebb41401fd518926e56bc009552784e905f408c171c1cc7a7c6d4f'
  to: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  ok: true
  says: a claim to this contract succeeded at block 26,390,824
  for:
  - evidence-2
- id: team
  source: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  file: contracts/AirdropNFT/UXAirdropV2.sol
  line: 9
  has: // @dev https://uxlink.io
  says: the verified source names UXLINK
  for:
  - project
- id: withdraw-stuck
  source: '0xc2ae5507720cac7c5e82349e93379768cb19545b'
  file: contracts/AirdropNFT/UXAirdropV2.sol
  line: 92
  has: function withdrawStuckToken(address _token, address _to) external onlyManager {
  says: any manager can withdraw the whole balance of a token, so the airdrop's tokens are the team's until claimed
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-c2ae5507, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the UXLINK pool is the team''s (managers can sweep it all with withdrawStuckToken; claimants
    hold no on-chain entitlement), so whose should be operator, not users (the card was edited after this answer)'
- who: reader-57, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UXLINK UXAirdropV2 (verified): claimERC20 pays UXLINK only when the ECDSA signature recovers
    to the one stored signer (UXSign.sol line 36, no ERC-1271), and a manager can replace it with setSigner (a manager
    was live: the signer changed between blocks 26,000,000 and 26,341,792). Re-rated LOW to INFORMATIONAL, PQ-17:
    claims stop only if the signer''s account takes real code, and a manager can rotate it first. Correction after
    the refuter''s objection: whose changed from users to operator, because any manager can withdraw the whole balance
    with withdrawStuckToken (line 92) and claimants have no recorded entitlement; the 1,273,591 UXLINK held is unpriced
    (value 0). Managers sit in a private mapping and are not named. Resubmitted and accepted.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: UXSign.sol 36 compares recover with stored signer; setSigner onlyManager, rotated between blocks 26.0M and 26.34M; holds 1,273,591 UXLINK"
  claims: "52f51fec16099cfc4bee975d7c8208706f02370e05e0ef7280b4b24dbd7cd193"
related: []
---

## What happens

This airdrop pays UXLINK tokens to a claimant only with a signature that recovers, by ECDSA, to one stored signer. If that signer's account takes real code, claims fail until a manager sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xc2ae5507720cac7c5e82349e93379768cb19545b#code) compares the recovered address with the stored signer, which managers replace with setSigner.
- A [claim](https://etherscan.io/tx/0xb12aa3f220ebb41401fd518926e56bc009552784e905f408c171c1cc7a7c6d4f) succeeded on 2026-11-11; the contract holds 1,273,591 UXLINK.

## Reviewer notes

### Mechanism

claimERC20 and claimERC20ToAddress (UXAirdropV2.sol, lines 30-75) call verifySignature (UXSign.sol, line 36), which hashes transId, amount, the caller and a salt with the token, applies the EIP-191 prefix, recovers the signer with OpenZeppelin ECDSA 4.9 and compares it with the private stored signer (slot 1). On a match the contract pays the token, less a fee, to the caller or to toAddress. setSigner (UXSign.sol, lines 43-44) is onlyManager and is the only writer of signer. At block 26,438,999 the signer is 0xad200628e5854d0383db8f4e05262140df6f16a0, an account with no code and nonce 0. Slot 1 held 0x9460122656c9119b0f880f47ec6b9c231fd2d4cb at block 26,000,000 and the current signer at block 26,341,792, so a manager replaced the signer in that range and managers were live then. Managers can also withdraw every token with withdrawStuckToken, so nothing is locked if claims stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature only compares the ECDSA recovery with the stored signer (UXSign.sol, line 36).
- Ruled out: a break with nobody migrating: the recovery goes through Solidity's ecrecover with all remaining gas, no fixed gas amount; the dossier lists no replays for this code.
- Ruled out: locked funds: withdrawStuckToken (UXAirdropV2.sol, lines 92-96) lets a manager move the whole token balance without the signer.
- Ruled out: the revenue fee wallet 0x11a089db2f603915e27dbdc1a680ba64f635d696 is not a manager (isManager returns false), so the managers are not named from it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
