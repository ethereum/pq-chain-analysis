---
id: contract-9aa0ab47-signed-shortcut-lost
format: 2
title: Escrow buyers whose code refuses a small transfer cannot be paid here
status: candidate
severity: INFORMATIONAL
justification: The seller's release pays the buyer by a 2,300-gas transfer; relayed calls of a trader with real code fail too.
category: migration-notice
pattern: PQ-19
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
action: Upgrade the escrow to pay with a call that forwards gas, before traders' accounts take real code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: no-signature
checks:
- id: release
  call: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  data: '0xe9600f12ec3a7ff004554e56b5fccff9aeec8b740000000000000000000000000000000000000000000000000000000080998d64074d1185ac1ad0a7dc8725623a7a2b9b00000000000000000000000036d63eac1d6f0c6fc3f77e640a562b4c1ad78c0f00000000000000000000000000000000000000000000000000031ff461988a000000000000000000000000000000000000000000000000000000000000000064'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x80998d64074d1185ac1ad0a7dc8725623a7a2b9b'
  says: the seller of the open trade can release it to the buyer
  for:
  - what
  - evidence-1
  - notes
- id: release-coded
  call: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  data: '0xe9600f12ec3a7ff004554e56b5fccff9aeec8b740000000000000000000000000000000000000000000000000000000080998d64074d1185ac1ad0a7dc8725623a7a2b9b00000000000000000000000036d63eac1d6f0c6fc3f77e640a562b4c1ad78c0f00000000000000000000000000000000000000000000000000031ff461988a000000000000000000000000000000000000000000000000000000000000000064'
  reverts: true
  from: '0x80998d64074d1185ac1ad0a7dc8725623a7a2b9b'
  override:
    '0x36d63eac1d6f0c6fc3f77e640a562b4c1ad78c0f':
      code: '0x60005460005560006000f3'
  says: the same release fails when the buyer has code that writes storage on receipt
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: release-buyer
  call: '0x9aa0ab4734a213646f833068de9ad646d2f316db'
  data: '0xe9600f12ec3a7ff004554e56b5fccff9aeec8b740000000000000000000000000000000000000000000000000000000080998d64074d1185ac1ad0a7dc8725623a7a2b9b00000000000000000000000036d63eac1d6f0c6fc3f77e640a562b4c1ad78c0f00000000000000000000000000000000000000000000000000031ff461988a000000000000000000000000000000000000000000000000000000000000000064'
  reverts_with: Must be seller
  from: '0x36d63eac1d6f0c6fc3f77e640a562b4c1ad78c0f'
  says: the buyer cannot send the release itself
  for:
  - what
  - evidence-2
  - justification
  - notes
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
---

## What happens

This escrow holds a seller's ETH for a trade. The seller releases it, and the buyer gets it by a 2,300-gas transfer. If the buyer's account has code that needs more gas to receive, the release fails and the buyer is not paid. Calls a trader signs for a relayer also stop; the direct calls stay.

## Evidence

- In the [open trade](https://etherscan.io/tx/0x467604424db84742ec45cd51753b27690231d73840defffc382370ddf7f793c9) the seller can release at the block, and the same call fails once the buyer has code that writes storage.
- The [decompiled code](code/437cc9d21f88ad2f1b1d37a9dd12690f9c447be4e02b2d2a60a2cea024e38440.sol) takes a release only from the seller; the buyer cannot pull its ETH.

## Reviewer notes

### Mechanism

The address is an upgradeable proxy to 0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4. release (0xe9600f12) wants the seller as caller and pays the buyer with transfer. batchRelay (0x8eb4e0ad) runs the same acts for a trader whose signature a relayer submits: it recovers the signer with ecrecover and does nothing when it is neither party. Each relayed act has a direct twin. The seller loses nothing when a release fails: it can cancel after the trade's window and get the ETH back.

### Checks

- eth_getCode at block 26,660,000: 2,269 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4
- EIP-1967 admin slot at block 26,660,000: 0xe214037a8ed4b91df221f9493854c98bff1617fb
- Sourcify for 0x9aa0ab4734a213646f833068de9ad646d2f316db: verified, name AdminUpgradeabilityProxy
- Sourcify and Routescan for 0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4: not verified
- value at block 26,660,000: 0.06 ETH + 0 priced tokens = $87
- Same design as the verified LocalEthereum escrow, localethereumescrows-09678741.
- The payout does not depend on a signature, so a vouch does not help.
- Ruled out: an ERC-1271 path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed like localethereumescrows-09678741.
