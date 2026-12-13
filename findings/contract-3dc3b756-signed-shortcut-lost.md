---
id: contract-3dc3b756-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; direct approve calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  code: bytecode
  code_url: https://etherscan.io/address/0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2707
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve with a direct call, not a signed permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  fn: name()(string)
  is: .agency
  says: the token calls itself .agency
  for:
  - what
- id: sel-permit
  selector: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  fn: permit(address,uint256,(uint8,bytes32,bytes32,uint256))
  says: the code has a signed per-token approval
  for:
  - what
- id: sel-permit-all
  selector: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  fn: permitForAll(address,address,bool,(uint8,bytes32,bytes32,uint256))
  says: the code has a signed approval of an operator for all tokens
  for:
  - what
- id: recover-compare
  bytecode: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  has: 5afa1580156136f1573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615806137265750826001600160a01b0316816001600160a01b031614155b15611ba5576040517f37e8456b
  says: the ecrecover result must be non-zero and equal to the expected signer, else the call reverts with 0x37e8456b
  for:
  - evidence-1
  - what
- id: permit-bad-sig
  call: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000'
  reverts_with: '0x37e8456b'
  says: permit for token 1 with a signature not made by its owner reverts with the signature error
  for:
  - evidence-1
  - justification
  - what
- id: permit-all-bad-sig
  call: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  data: '0x89028a1300000000000000000000000091eea98879050bad68ce0c4165cb9b9b9d67ee37000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000'
  reverts_with: '0x37e8456b'
  says: permitForAll for the owner of token 1 with a signature not made by that owner reverts with the signature
    error
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: owner-1
  call: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x91eea98879050bad68ce0c4165cb9b9b9d67ee37'
  says: token 1 belongs to 0x91eea988
  for:
  - notes
- id: approve-owner
  call: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x91eea98879050bad68ce0c4165cb9b9b9d67ee37'
  is: 0x
  says: the owner of token 1 can approve a spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: approval-all-owner
  call: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x91eea98879050bad68ce0c4165cb9b9b9d67ee37'
  is: 0x
  says: the owner can approve an operator for all its tokens by a direct call
  for:
  - action
  - justification
  - what
- id: approve-stranger
  call: '0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xa9fbf51f'
  says: 'the direct approve checks the caller: an outsider cannot approve token 1'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3dc3b756, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A ''.agency'' NFT (unverified): permit and permitForAll accept only an ECDSA signature from the
    token owner (revert 0x37e8456b otherwise), no ERC-1271 path; direct approvals work: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. Holds about 1.5 WETH. Bytecode evidence plus calls, a candidate; the refuter
    agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover-compare and the permit/permitForAll calls revert 0x37e8456b for a non-owner signature, while the owner of token 1 approves and sets an operator by direct call"
  claims: "d9ed43d3e30991f9639df893b30180ffeb0098d6d03964ffd7e01235ecd3eb85"
related: []
---

## What happens

This .agency NFT lets a holder approve a spender with an ECDSA signature (permit) instead of a call. The signer must be the token's owner, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Direct approve and setApprovalForAll still work.

## Evidence

- [Bytecode](https://etherscan.io/address/0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286#code): permit and permitForAll revert unless the recovered signer is the owner; no ERC-1271 call is present.

## Reviewer notes

### Mechanism

Unverified code. permit (0x7ef67f99) reads the token's owner through the ownerOf routine (0x2248), checks the spender is non-zero, bumps the owner's nonce and builds an EIP-712 digest; permitForAll (0x89028a13) takes the owner as an argument and does the same. Both jump to one routine (0x364d) that checks the deadline (error 0x0819bdcd), calls ecrecover with all gas (0x36e0), and reverts with 0x37e8456b unless the result is non-zero and equal to the owner (0x36ff-0x372b). On success permit calls the approve routine (0x375d) and permitForAll the operator setter (0x38b3). The direct approve (0x1a72) and setApprovalForAll (0x2b2a) check msg.sender against the owner (an outsider reverts with 0xa9fbf51f) and take no signature. Neither ERC-1271 selector is in the code, so an owner with real code has no signed route.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: a lock: the direct approve and setApprovalForAll succeed from the owner of token 1 at the block, so nothing is locked.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (GAS before STATICCALL at 0x36df).
- Ruled out: a second recovery in the view function 0x9f3c4b69 (bytes,bytes): it recovers an eth_sign message and compares it with getSigner() (0x7ac3c02f) of a per-token contract, reverting 'Signer is not the signer of the token'. It is a separate signer path, not a holder's approval, and is left out of this card; the reader may want a row for it.
- Ruled out: a replay: the dossier lists none, and nothing called the address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
