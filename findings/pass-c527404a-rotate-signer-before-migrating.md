---
id: pass-c527404a-rotate-signer-before-migrating
format: 2
title: Pass claim signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop counting once the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc527404af8bcf0907c986274dcaac18afe5c8fc5'
  name: Pass
  code: verified
  code_url: https://etherscan.io/address/0xc527404af8bcf0907c986274dcaac18afe5c8fc5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x39820ac459e8d7ca56ec94bf1d0a7be4a68ae3c1'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Call setWhitelist with a new signer before the current signer's account moves to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xc527404af8bcf0907c986274dcaac18afe5c8fc5'
  file: contracts/EthereumContracts/contracts/utils/IWhitelistable_ECDSA.sol
  line: 70
  has: ecrecover( digest_, proof_.v, proof_.r, proof_.s )
  says: the proof is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc527404af8bcf0907c986274dcaac18afe5c8fc5'
  file: contracts/EthereumContracts/contracts/utils/IWhitelistable_ECDSA.sol
  line: 71
  has: _signer_ == _adminSigner
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc527404af8bcf0907c986274dcaac18afe5c8fc5'
  file: contracts/Asteria/Pass.sol
  lines:
  - 415
  - 421
  has: function setWhitelist( address adminSigner_ ) public onlyOwner
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim
  source: '0xc527404af8bcf0907c986274dcaac18afe5c8fc5'
  file: contracts/Asteria/Pass.sol
  line: 188
  has: function claimPass( uint256 qty_, uint256 alloted_, Proof memory proof_ ) external isClaim
  says: claimPass needs the claim state and a proof
  for:
  - what
- id: state
  call: '0xc527404af8bcf0907c986274dcaac18afe5c8fc5'
  fn: getPauseState()(uint8)
  is: '0'
  says: the sale state is 0 at the block, not the claim state 2
  for:
  - what
- id: owner
  call: '0xc527404af8bcf0907c986274dcaac18afe5c8fc5'
  fn: owner()(address)
  is: '0x39820ac459E8d7CA56EC94BF1D0A7bE4A68AE3c1'
  says: the owner is this address
  for:
  - action
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c527404a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pass claim signer must rotate its key before its account takes real code. A stored signer or
    role holder checked with ECDSA only that the owner or role admin can replace: PQ-17 INFORMATIONAL (a migration
    notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setWhitelist (Pass.sol:415) onlyOwner replaces _adminSigner, which _validateProof (IWhitelistable_ECDSA.sol:70-71) ecrecovers against; claimPass needs isClaim, state 0 read at block."
  claims: "58f890bb80918a0adc4f72bdfc0aee30928d505cfcc2f697b7af2973eb044998"
related: []
---

## What happens

Pass is an ERC-1155 pass whose claimPass mints only when an ECDSA proof matches a stored signer key. If that signer's account takes real code, its proofs stop working until the owner sets a new key. Claiming is closed now: the sale state is 0, and claimPass needs state 2.

## Evidence

- [_validateProof](https://etherscan.io/address/0xc527404af8bcf0907c986274dcaac18afe5c8fc5#code) recovers the signer with ecrecover and compares it with the stored signer.
- [setWhitelist](https://etherscan.io/address/0xc527404af8bcf0907c986274dcaac18afe5c8fc5#code) is owner-only and replaces the stored signer.

## Reviewer notes

### Mechanism

claimPass (Pass.sol l.188) requires state CLAIM (2) and isWhitelisted, which calls checkWhitelistAllowance; _validateProof (IWhitelistable_ECDSA.sol l.69-72) returns ecrecover(...) == _adminSigner. The owner replaces the signer through setWhitelist. Under EIP-8151 an account with real code recovers nothing, so a signer that moved to real code would match no proof.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: _validateProof only compares the recovered address.
- Ruled out: The last 3 traced calls were setApprovalForAll and one other call with no recovery; the public table's recoveries end in Sept 2022.
- Ruled out: Holdings of tokens were not read; the card makes no claim about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
