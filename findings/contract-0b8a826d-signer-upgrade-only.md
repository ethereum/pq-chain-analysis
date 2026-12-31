---
id: contract-0b8a826d-signer-upgrade-only
format: 2
title: PAXG claims stop if the claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the PAXG claim and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  code: bytecode
  code_url: https://etherscan.io/address/0x0b8a826dd7616f6737eef4faf230884632495e5a#code
  proxy_of: '0xc52dd5863d39e8163f2b33f71df4031df4537482'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9675e17451feb900280fc84d2ee44d114f629c96'
value:
  usd: 83
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Upgrade the contract to a new claim signer before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c52dd5863d39e8163f2b33f71df4031df4537482'
  says: the proxy runs the code at 0xc52dd586
  for:
  - evidence-1
- id: dispatch
  bytecode: '0xc52dd5863d39e8163f2b33f71df4031df4537482'
  has: 632ada8a3214610c5c575081634f1ef28614610a5357816352d1902d146109dc5781635d00bb12146109b0578163651c0bb9146109925781638da5cb5b1461096b57816395ccea6714610810578163ad3cb1cc146107d4578163bfa0b1331461070b578163d1bcb789146103b5578163d54ad2a114610397578163d8ee36cb1461036f578163ec0e642f146102a3578163f2fde38b1461025c578163f3fa9642146100fb575063fc0c546a146100d057
  says: the dispatcher has 16 functions (claim, setup, upgrade, ownership, emergencyWithdraw, reads); none sets
    a new claim signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0xc52dd5863d39e8163f2b33f71df4031df4537482'
  has: 01526040830152606082015282805260015afa
  says: the signature is recovered by a STATICCALL to precompile 1 that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xc52dd5863d39e8163f2b33f71df4031df4537482'
  has: 5b828060025416911603610daa57
  says: the recovered address is compared with the claim signer in slot 2, and a mismatch jumps to the InvalidSignature
    revert
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  fn: claimSigner()(address)
  is: '0x1e3f6fca69bdb732b90b84a731211ff4a093c005'
  says: the stored claim signer at the block
  for:
  - what
- id: signercode
  code: '0x1e3f6fca69bdb732b90b84a731211ff4a093c005'
  is: empty
  says: the claim signer is a plain account today
  for:
  - notes
- id: token
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  fn: token()(address)
  is: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  says: claims pay the PAXG token
  for:
  - what
- id: paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  is: '21920000000000000'
  says: the proxy holds 0.02192 PAXG
  for:
  - whose
  - evidence-2
- id: init
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  data: '0xd1bcb78900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9675e17451feb900280fc84d2ee44d114f629c96'
  reverts_with: '0xf92ee8a9'
  says: the setup function, the only writer of the claim signer, reverts InvalidInitialization even for the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initslot
  storage: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy was initialized once (initializer version 1)
  for:
  - evidence-1
- id: owner
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  fn: owner()(address)
  is: '0x9675e17451feb900280fc84d2ee44d114f629c96'
  says: the owner who can upgrade
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0x9675e17451feb900280fc84d2ee44d114f629c96'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - evidence-3
- id: ownernonce
  nonce: '0x9675e17451feb900280fc84d2ee44d114f629c96'
  is: 11
  says: the owner has sent transactions, so the key is in use
  for:
  - evidence-3
- id: upgrade
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x82b42900'
  says: 'only the owner can upgrade: anyone else gets Unauthorized'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ew
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  data: '0x95ccea670000000000000000000000009675e17451feb900280fc84d2ee44d114f629c96000000000000000000000000000000000000000000000000004de01fb57a0000'
  from: '0x9675e17451feb900280fc84d2ee44d114f629c96'
  is: 0x
  says: the owner can withdraw the full PAXG balance without a signature
  for:
  - whose
  - notes
- id: ewnon
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  data: '0x95ccea670000000000000000000000009675e17451feb900280fc84d2ee44d114f629c96000000000000000000000000000000000000000000000000004de01fb57a0000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x82b42900'
  says: emergencyWithdraw is owner-only
  for:
  - notes
- id: tx
  tx: '0xf418362f5d0f5e515bcf529dd0b76cea17f36cec50041924986f7841a0d45ea1'
  to: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  ok: true
  says: a claim to this proxy succeeded
  for:
  - evidence-2
- id: verify
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  fn: verifySignature(address,uint256,uint256,bytes)(bool)
  args:
  - '0x9675e17451feb900280fc84d2ee44d114f629c96'
  - '160000000000000'
  - '17764917904338592065'
  - '0x8c43ce45ad202c5cca9529dc30ddca8ab1beacc2e279e55ce5917bc6c0235a996aaa969bb58828410c479be0072ca0b3d50bf42672f5f83e4dd1da2f2f5590c21c'
  is: true
  says: the signature of that claim verifies against the stored claim signer
  for:
  - evidence-2
  - what
- id: nonceused
  call: '0x0b8a826dd7616f6737eef4faf230884632495e5a'
  fn: isNonceUsed(uint256)(bool)
  args:
  - '17764917904338592065'
  is: true
  says: that claim's nonce is marked used
  for:
  - evidence-2
- id: "who-sends"
  call: "0x0b8a826dd7616f6737eef4faf230884632495e5a"
  data: "0x2ada8a3200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0xf645eedf"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: funding
  tx: "0xf418362f5d0f5e515bcf529dd0b76cea17f36cec50041924986f7841a0d45ea1"
  ok: true
  says: "the only claim so far: the deployer's own test"
  for:
  - whose
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b8a826d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified proxy that pays PAXG claims only when ECDSA recovers the stored claim signer (slot
    2, written only by a setup that can no longer run); only an owner upgrade replaces it. Re-rated from HIGH to
    INFORMATIONAL (PQ-17, migration notice): claims stop only if the signer migrates, the recovery gets all gas,
    and the owner (a plain, live account) can withdraw the whole 0.02192 PAXG without a signature, so impact is
    liveness. Candidate on bytecode evidence; whose not established (the one claim on record paid the owner). The
    refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode ECDSA comparison with the stored claim signer, the spent initializer, the owner-only upgrade, the owner a live plain account. PQ-17 INFORMATIONAL with liveness fits; the card stays a candidate on bytecode evidence."
  claims: "4c5a8165393b064c561d2739bf5016cd9502019bc6754ec12f734727a7f6d4da"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Notice holds: recovery forwards all gas, no signer setter (setup reverts), owner upgrade and emergencyWithdraw checked, claim tx verifies; breaks only if the signer migrates; INFORMATIONAL fits."
  claims: "6d9c35b625020d741caaad69ca53ad0c037ad98b66dab5e9f82ad6d59d785fcd"
related: []
---

## What happens

This proxy pays PAXG to a recipient when the stored claim signer signs the recipient, amount and nonce with ECDSA. No function replaces that signer. If the signer's account takes real code, claims stop until the owner upgrades the contract. Claimants cannot make it vouch.

## Evidence

- The [code](https://etherscan.io/address/0xc52dd5863d39e8163f2b33f71df4031df4537482#code) recovers the signature and reverts unless it equals the stored claim signer; only the setup, now disabled, sets it.
- [A claim](https://etherscan.io/tx/0xf418362f5d0f5e515bcf529dd0b76cea17f36cec50041924986f7841a0d45ea1) went through with the claim signer's signature; the contract holds 0.02192 PAXG.
- The [owner](https://etherscan.io/address/0x9675e17451feb900280fc84d2ee44d114f629c96) is a plain account; upgradeToAndCall from anyone else reverts.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0xc52dd586 behind this EIP-1967 proxy. claim(address,uint256,uint256,bytes) (dispatch to 0x0c5c) rejects a used nonce, hashes recipient, amount, nonce and the contract's address, recovers the 65-byte signature through a STATICCALL to precompile 1 that forwards all gas (0x11c2), compares the result with slot 2 (claimSigner) at 0x0d2c and reverts InvalidSignature (0x8baa579f) on mismatch; then marks the nonce used, adds to totalClaimed (slot 6) and transfers the token (slot 1, PAXG) to the recipient. The 16-function dispatcher has no signer setter: slot 2 is written only inside the setup function (0xd1bcb789, body 0x03b5-0x070b), which reverts InvalidInitialization because the OZ v5 initializer version is 1. upgradeToAndCall is owner-only (slot 4, Unauthorized 0x82b42900 otherwise). The owner, an EOA with nonce 11, can also pull the PAXG with emergencyWithdraw without any signature. Amended text: claimants need the key's signature and lose the PAXG claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the claim makes no call other than the precompile and the token (balanceOf, transfer).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS, so the higher price under EIP-8151 does not break it by itself.
- Ruled out: a function that replaces the claim signer: the dispatcher lists 16 selectors and slot 2 is written only by the disabled setup function.
- Ruled out: the signer already having code: the claim signer is a plain account with nonce 0 at the block.
- Ruled out: funds locked by a migration: the owner withdraws the PAXG with emergencyWithdraw without a signature (an eth_call from the owner for the full balance succeeds; from anyone else it reverts Unauthorized).
- Ruled out: the implementation itself: 0xc52dd586 is uninitialized and was settled as not affected; this proxy is the address in use.
- Whose money: the four PAXG payments in came from exchange wallets and the deployer, within minutes of deployment, and the one claim paid the deployer. No user has put anything in.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: whose filled in: the operator funded it, no user deposits.
