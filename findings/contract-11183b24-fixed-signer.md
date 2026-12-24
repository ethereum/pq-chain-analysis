---
id: contract-11183b24-fixed-signer
format: 2
title: Donations stop if this sale's fixed signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, donors lose the donation and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  code: bytecode
  code_url: https://etherscan.io/address/0x11183b24ebf76eefa7034fee6cc5a926a0dc819d#code
  copies: 1
  admin: '0x19e56fc7fe6d312f444a6a744094278d5dba84ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Whoever holds signer 0x6c38…00d5 keeps its account free of real code while the owner can reopen donations;
  a 7702 delegation still works.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  has: 7f0000000000000000000000006c38006b1afec828ae73274c31c9b1f8804100d573ffffffffffffffffffffffffffffffffffffffff16600182
  says: the code pushes the constant signer 0x6c38…00d5 next to the address of the recovery precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-compare
  bytecode: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  has: 5afa158015611653573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16146116b357
  says: the recovery is called with all available gas and its result must equal the constant signer to continue
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  has: 41697244726f70546f6b656e3a20496e76616c6964207369676e6572
  says: 'the code holds the revert text ''AirDropToken: Invalid signer'''
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: donate-sel
  selector: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  fn: donate(uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a donate function that takes a signature (v, r, s)
  for:
  - what
- id: donate-token
  call: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  fn: donateToken()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: donations are paid in USDT
  for:
  - what
- id: signer-call
  call: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  fn: cSigner()(address)
  is: '0x6c38006B1aFEC828AE73274C31C9b1F8804100D5'
  says: the contract reports the same signer
  for:
  - justification
- id: signer-eoa
  code: '0x6c38006b1afec828ae73274c31c9b1f8804100d5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - justification
  - what
- id: period-check
  bytecode: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  has: 5b600454421015801561110357506005544211155b61114257
  says: donate requires the time to lie between the window's start (slot 4) and end (slot 5)
  for:
  - evidence-2
  - what
- id: period-end
  call: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  fn: donatePeriodEnds()(uint256)
  is: '1673366400'
  says: the donation window ended on 2023-01-10
  for:
  - evidence-2
  - what
- id: reopen
  bytecode: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  has: 5b8160048190555080600581905550505056
  says: setClaimPeriod writes the window's start and end slots
  for:
  - action
  - evidence-2
  - what
- id: set-period-owner-only
  call: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  data: '0xdf6ec1bd00000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000071410480'
  from: '0x19e56fc7fe6d312f444a6a744094278d5dba84ce'
  is: 0x
  says: the owner can set a new future donation window at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  nonce: '0x19e56fc7fe6d312f444a6a744094278d5dba84ce'
  is: 18
  says: the owner is a live key that has sent transactions
  for:
  - what
- id: set-period-others
  call: '0x11183b24ebf76eefa7034fee6cc5a926a0dc819d'
  data: '0xdf6ec1bd00000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000071410480'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner is refused
  for:
  - evidence-2
  - what
- id: "who-sends"
  tx: "0x9082ad66a475a9bb594472cc7793b76095e28f6b84967c8e1f36ccb841881bad"
  to: "0x11183b24ebf76eefa7034fee6cc5a926a0dc819d"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-11183b24, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should say to keep the signer 0x6c38...00d5
    without real code (a 7702 delegation still works) while the owner may reopen donations (the card was edited
    after this answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified airdrop contract: donate takes USDT only with a signature recovered (all gas) and
    matched against a constant signer 0x6c38...00d5, with no setter and no ERC-1271. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (a migration notice). The window closed on 2023-01-10, but the live owner can reopen it with setClaimPeriod.
    The refuter objected that the action was empty; the reader filled it (the key holder keeps the signer free of
    real code while donations can reopen) and dropped the question about who holds the key, which does not change
    the card. It stays a candidate as bytecode evidence.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified airdrop contract: donate takes USDT only with a signature recovered (all gas) and matched against a constant signer 0x6c38...00d5, with no setter and no ERC-1271. Re-rated MEDIUM to INFO..."
  claims: "4c98401ecd74a6a2c7bc5291cde66e76ae84a6086cf4a65a8ac036c1b7f30443"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: donors hold the key's signature and lose the donation; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "d3601696f868bf83f6369ae6d2e7c27171d2d7a0af285c587f4fe123bf888e36"
related: []
---

## What happens

This contract accepts USDT donations only with a signature from one signer address fixed in its code. If that signer's account takes real code, donations fail. Donors cannot make it vouch; an EIP-7702 delegation keeps working. Donations closed on 2023-01-10, and the owner can open them again.

## Evidence

- The [code](https://etherscan.io/address/0x11183b24ebf76eefa7034fee6cc5a926a0dc819d#code) recovers the donation signature and reverts unless it matches the fixed signer 0x6c38…00d5.
- The donation window [ended](https://etherscan.io/address/0x11183b24ebf76eefa7034fee6cc5a926a0dc819d#readContract) on 2023-01-10; an owner-only function sets a new window.

## Reviewer notes

### Mechanism

donate (selector 0xac052296) first requires donatePeriodStarts (slot 4) <= block.timestamp <= donatePeriodEnds (slot 5), 'donate period is invalid', then an option between 1 and 3. It hashes the arguments with AIRDROP_CALL_HASH_TYPE, applies the Ethereum signed-message prefix, and calls the recovery precompile with all available gas (bytecode 0x1641: GAS STATICCALL, revert on failure). The recovered address must equal the constant 0x6c38006b1afec828ae73274c31c9b1f8804100d5 pushed at 0x15d8, else 'AirDropToken: Invalid signer'. It then pulls USDT from the caller with transferFrom. setClaimPeriod (0xdf6ec1bd), owner-only, writes slots 4 and 5 (bytecode 0x1ad2), so the owner can reopen donations. The signer is not in storage and no function sets it. Amended text: donors send the key's signature and lose the donation when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a gas fault: the recovery gets all available gas (GAS STATICCALL), not a fixed amount.
- Ruled out: claims depending on the signer: the code has one call to the precompile without an extcodesize guard (0x1642), inside donate; the other six static calls are token calls guarded by extcodesize. claim pays out without a signature, so donors already in can claim if the signer moves.
- Ruled out: the path closed for good: the window ended 2023-01-10, but the owner 0x19e5…84ce is a key with no code and nonce 18, and a simulated setClaimPeriod from it to a future window succeeds at the block.
- Ruled out: a gas-limit or other rated issue: no transactions in the last 90 days and no replays in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
