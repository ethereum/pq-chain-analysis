---
id: contract-1fd70847-signed-shortcut-lost
format: 2
title: AWETP holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost once a holder's account takes real code; a direct approve does the
  same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  name: "AWETP"
  code: verified
  code_url: https://etherscan.io/address/0x1fd708474f8333744cc2d7ec4440d277d227aa9f#code
  copies: 3
  family: e5fa3c3ae6784c7a192ef2d3d3941af6
  upgradeable: 'no'
  admin: '0x3be57c80a7538854046c112d9caadf992098eede'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and that approve keeps working.
evidence_level: bytecode
checks:
- id: typehash
  bytecode: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: compare
  bytecode: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  has: 896001600160a01b0316816001600160a01b031614610ac2576040516325c0072360e11b
  says: permit compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  bytecode: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  fn: approve(address,uint256)
  says: the code has approve, a direct call that sets the caller's allowance
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: supply
  call: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no AWETP tokens exist at the block
  for:
  - evidence-2
  - what
- id: duration
  call: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  data: '0x93e9a084'
  is: '0x0000000000000000000000000000000000000000000000000000000000716100'
  says: the deposit window lasts 7,430,400 seconds, so it ended at 1730469923 (2024-11-01)
  for:
  - what
- id: duration-setter
  bytecode: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  has: 5b610551610e0d565b600a805490829055
  says: the setter 0x42e33b22 runs the owner check, then writes slot 10 (duration)
  for:
  - what
- id: mint-window
  bytecode: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  has: 5b600a54600954610708919061197c565b421115
  says: mint reverts when block.timestamp exceeds slot 9 + slot 10 (start + duration)
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block time is after the window's end
  for:
  - what
- id: only-owner
  bytecode: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  has: 5b6008546001600160a01b03163314
  says: the owner check compares CALLER with slot 8
  for:
  - what
- id: start
  call: '0x1fd708474f8333744cc2d7ec4440d277d227aa9f'
  data: '0x790ca413'
  is: '0x0000000000000000000000000000000000000000000000000000000066b37f23'
  says: the deposit window started at 1723039523 (2024-08-07)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1fd70847, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the notice should state the dormancy: minting closed since 2024-11-01, and the owner
    (a live EOA) can reopen it with the duration setter; facts: the contract is named Alpha-WETP-Token on chain
    (name()), not unnamed (the card was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AWETP token, unverified: permit uses OpenZeppelin 5.x ERC20Permit, ECDSA only, no ERC-1271; approve
    stays direct. LOW to INFORMATIONAL signed-shortcut notice (PQ-19), candidate (bytecode). Correction on the refuter''s
    objection: no tokens exist and minting closed on 2024-11-01 (owner can reopen with its duration setter); the
    card now says so. The on-chain token name (Alpha-WETP-Token) is not a contract name, so the header name stays
    empty.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless the ecrecover signer is the owner, no ERC-1271 (compare, ecrecover, no-1271); approve is direct (approve-sel); minting closed but reopenable (mint-window, duration-setter)"
  claims: "27e39027f66a32c20f65bc1baa499c6f1b2f6b26185118d546f0fca6883dee11"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's owner-bound ECDSA comparison, the absent ERC-1271 selector, the direct approve and the closed-but-reopenable mint window are all checked"
  claims: "69a2eb90ed982da0120903cecf239193498ed8a3a71e85efaaac07482c511f9e"
related: []
---

## What happens

AWETP's permit sets a holder's allowance on an ECDSA signature recovering to that holder; approve does the same by direct call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No AWETP tokens exist, and minting closed on 2024-11-01; the owner can reopen it.

## Evidence

- The [contract code](https://etherscan.io/address/0x1fd708474f8333744cc2d7ec4440d277d227aa9f#code) reverts permit unless the ECDSA-recovered address equals the owner, and has no ERC-1271 call.
- The [token's](https://etherscan.io/token/0x1fd708474f8333744cc2d7ec4440d277d227aa9f) total supply is zero at the block.

## Reviewer notes

### Mechanism

The code was judged from its disassembly. permit (0xd505accf) reverts with ERC2612ExpiredSignature after the deadline (0x99a), hashes the EIP-2612 Permit typehash with the owner's nonce (slot 7 mapping, incremented, 0x9c6-0xa0d), builds the EIP-712 digest (0xfbd), recovers it at 0xfea, and at 0xa7e-0xaa1 compares the recovered address with the owner argument, reverting with ERC2612InvalidSigner (0x4b800e46, pushed shifted as 0x25c00723 << 1) when they differ. The recovery is OpenZeppelin's ECDSA.tryRecover (STATICCALL to precompile 1 forwarding all gas at 0x13d4; ECDSAInvalidSignature 0xf645eedf and ECDSAInvalidSignatureS 0xfce698f7 errors present), the pattern of OpenZeppelin 5.x ERC20Permit (OwnableUnauthorizedAccount 0x118cdaa7 and eip712Domain present); the exact 5.x minor version cannot be read from bytecode. OpenZeppelin ERC20Permit uses ECDSA only, never SignatureChecker or ERC-1271. approve (0x095ea7b3) sets the caller's allowance with no signature. The signed path has no pause, window or role guard beyond the deadline and nonce, so it is live; nothing exists to approve today because total supply is zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the isValidSignature selector 0x1626ba7e does not occur in the code, so no code-first check exists.
- Ruled out: a fixed gas amount (rated finding): the precompile call forwards GAS (5a fa at 0x13d3), not a constant.
- Ruled out: a rechecked signature: permit uses the signature in the same call, so it is not a signature another party later relies on.
- Ruled out: a proxy: the tool read no proxy slots, no DELEGATECALL and no upgrade selector; the address runs its own code.
- Ruled out: copies: the row says three addresses run this code, but the dossier lists none, so their state was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
