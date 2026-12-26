---
id: contract-9aa0ab47-own-signature-only-exit
format: 2
title: Escrow parties who take real code cannot authorise the arbitrator's ruling
status: confirmed
severity: INFORMATIONAL
justification: Only the arbitrator sends the ruling, which needs a party's own signature, so that party cannot vouch.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/437cc9d21f88ad2f1b1d37a9dd12690f9c447be4e02b2d2a60a2cea024e38440.sol
  proxy_of: '0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xe214037a8ed4b91df221f9493854c98bff1617fb'
value:
  usd: 87
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Upgrade the escrow so a buyer or seller can open a dispute by a direct call, before traders' accounts take real code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The ruling passes with a buyer's signature and fails with one digit changed; only the arbitrator sends it, zero fees show the escrow is users', and the admin can upgrade."
  claims: "8f36a1cac21bb8958379688a51ef7b815a35b4a16bdc7d100651dbb82c0c72ea"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "8f36a1cac21bb8958379688a51ef7b815a35b4a16bdc7d100651dbb82c0c72ea"
related: []
unfixed: no-vouch
checks:
- id: ruling
  call: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  data: '0x24943c7dec3a7ff004554e56b5fccff9aeec8b740000000000000000000000000000000000000000000000000000000080998d64074d1185ac1ad0a7dc8725623a7a2b9b00000000000000000000000063ed62e2922f340ab3924a0bd64600aae605ed6f00000000000000000000000000000000000000000000000000031ff461988a000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000001b4c357af15d29fa31ffac17509377ed91d600cf98484f5d161c1694b934ff82665679003ccdd3066f6dc215bae43d08fc76c48b6a0133a67768c83a698ed8c89c0000000000000000000000000000000000000000000000000000000000000032'
  is: 0x
  from: '0x877cf5f02497607e0b4e4e6aaf6c275648cd5ce5'
  override: &id001
    '0x9aa0ab4734a213646f833068de9ad646d2f316db':
      stateDiff:
        '0xde847ae18d3ddc5daeb53ee341b7a2766accd47539294eb1e006a2205977b4d2': '0x0000000000000000000000000000000000000000000000000000005de694a601'
  says: with a trade put in place, the arbitrator divides it with the buyer's signature
  for:
  - what
  - evidence-1
  - notes
- id: ruling-other
  call: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  data: '0x24943c7dec3a7ff004554e56b5fccff9aeec8b740000000000000000000000000000000000000000000000000000000080998d64074d1185ac1ad0a7dc8725623a7a2b9b00000000000000000000000063ed62e2922f340ab3924a0bd64600aae605ed6f00000000000000000000000000000000000000000000000000031ff461988a000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000001cc4c5baabd4a4fd74efcdbd5cc6111e20b3e3f76934cf471b62381c96642dadf9285425635ecc5d1515c0e61f36c869ac58e98742571166f2fc9d0630df965d090000000000000000000000000000000000000000000000000000000000000032'
  reverts_with: Must be buyer or seller
  from: '0x877cf5f02497607e0b4e4e6aaf6c275648cd5ce5'
  override: *id001
  says: the same ruling is refused when neither party signed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: ruling-party
  call: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  data: '0x24943c7dec3a7ff004554e56b5fccff9aeec8b740000000000000000000000000000000000000000000000000000000080998d64074d1185ac1ad0a7dc8725623a7a2b9b00000000000000000000000063ed62e2922f340ab3924a0bd64600aae605ed6f00000000000000000000000000000000000000000000000000031ff461988a000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000001b4c357af15d29fa31ffac17509377ed91d600cf98484f5d161c1694b934ff82665679003ccdd3066f6dc215bae43d08fc76c48b6a0133a67768c83a698ed8c89c0000000000000000000000000000000000000000000000000000000000000032'
  reverts_with: Must be arbitrator
  from: '0x63ed62e2922f340ab3924a0bd64600aae605ed6f'
  override: *id001
  says: the buyer cannot send the ruling itself
  for:
  - what
  - evidence-2
  - justification
  - notes
  - action
- id: open
  storage: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  slot: '0x0da14e7f1fd25cc0b41f9124610f93d6ceadeab05dc155b66f52c291a7ab29c1'
  is: '0x0000000000000000000000000000000000000000000000000000005de694a601'
  says: a trade opened in block 9,044,607 is still open at the block
  for:
  - what
  - whose
  - notes
- id: deposited
  tx: '0x467604424db84742ec45cd51753b27690231d73840defffc382370ddf7f793c9'
  to: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  ok: true
  says: a seller put ETH into that trade
  for:
  - whose
  - notes
- id: no-1271
  bytecode: '0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4'
  has: 1626ba7e
  absent: true
  says: the code never asks a trader for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: ruling-changed
  call: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  data: '0x24943c7dec3a7ff004554e56b5fccff9aeec8b740000000000000000000000000000000000000000000000000000000080998d64074d1185ac1ad0a7dc8725623a7a2b9b00000000000000000000000063ed62e2922f340ab3924a0bd64600aae605ed6f00000000000000000000000000000000000000000000000000031ff461988a000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000001b4c357af15d28fa31ffac17509377ed91d600cf98484f5d161c1694b934ff82665679003ccdd3066f6dc215bae43d08fc76c48b6a0133a67768c83a698ed8c89c0000000000000000000000000000000000000000000000000000000000000032'
  from: '0x877cf5f02497607e0b4e4e6aaf6c275648cd5ce5'
  override:
    '0x9aa0ab4734a213646f833068de9ad646d2f316db':
      stateDiff:
        '0xde847ae18d3ddc5daeb53ee341b7a2766accd47539294eb1e006a2205977b4d2': '0x0000000000000000000000000000000000000000000000000000005de694a601'
  reverts_with: Must be buyer or seller
  says: the same ruling with one digit of the buyer's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: fees
  call: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  fn: feesAvailableForWithdraw()(uint256)
  is: '0'
  says: no fees are set aside; the ETH held is escrow
  for:
  - whose
  - notes
---

## What happens

In this escrow the arbitrator divides a disputed trade's ETH only with a buyer's or seller's signature, and only the arbitrator sends that call. A party with real code cannot authorise it or vouch in the arbitrator's call. The seller can still release, and either can cancel. The ruling path is open.

## Evidence

- The [escrow](https://etherscan.io/address/0x9aa0ab4734a213646f833068de9ad646d2f316db#code) takes a ruling with a party's signature and refuses one that another key signed; run as calls at the block.
- The [decompiled code](code/437cc9d21f88ad2f1b1d37a9dd12690f9c447be4e02b2d2a60a2cea024e38440.sol) takes the ruling only from the arbitrator.

## Reviewer notes

### Mechanism

The address is an upgradeable proxy to 0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4. resolveDispute (0x24943c7d) wants the arbitrator 0x877cf5f02497607e0b4e4e6aaf6c275648cd5ce5 as caller, recovers a signature over the trade id and action 6 with ecrecover, wants the buyer or the seller, and pays both shares by 2,300-gas transfers. release (0xe9600f12) is the seller's direct call, buyerCancel and sellerCancel are direct calls of each. When one party refuses to act and the other has real code, no ruling is possible.

### Checks

- eth_getCode at block 26,660,000: 2,269 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4
- EIP-1967 admin slot at block 26,660,000: 0xe214037a8ed4b91df221f9493854c98bff1617fb
- Sourcify for 0x9aa0ab4734a213646f833068de9ad646d2f316db: verified, name AdminUpgradeabilityProxy
- Sourcify and Routescan for 0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4: not verified
- value at block 26,660,000: 0.06 ETH + 0 priced tokens = $87
- The open trade is between 0x80998d64074d1185ac1ad0a7dc8725623a7a2b9b and 0x36d63eac1d6f0c6fc3f77e640a562b4c1ad78c0f (0.00088 ETH).
- The contract's fees are 0; the ETH held is escrow (check fees).
- With one digit of the buyer's signature changed, the ruling is refused (check ruling-changed).
- Same design as the verified LocalEthereum escrow, localethereumescrows-09678741.
- The proxy's admin can upgrade, which is the fix in the action.
- Ruled out: an ERC-1271 path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed like localethereumescrows-09678741.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

