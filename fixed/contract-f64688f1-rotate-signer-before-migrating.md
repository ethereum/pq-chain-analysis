---
id: contract-f64688f1-rotate-signer-before-migrating
format: 2
title: NMT claim signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  code: bytecode
  code_url: https://etherscan.io/address/0xf64688f1e79efe4742b4e19a58d1ab8700d66704#code
  copies: 1
  upgradeable: 'no'
  admin: '0x239e71144d9a24241c64c3d237368c3a3508a0e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  has: 600182868686604051600081526020016040526040516104c19493929190610904565b6020604051602081039080840390855afa1580156104e3573d6000803e3d6000fd5b5050604051601f1901516003549092506001600160a01b03808416911614905061
  says: the code calls the precompile at address 1 with all gas and compares the recovered address with storage
    slot 3
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  fn: signer()(address)
  is: '0x171dCA6D20b4b4e19368b2ab7b63Ae9c14Ab973D'
  says: the stored signer is this account
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x171dca6d20b4b4e19368b2ab7b63ae9c14ab973d'
  is: delegation
  target: '0x88cf071b4bf5facab6712070a671f71282188d46'
  says: the signer's account holds an EIP-7702 delegation at the block, not real code
  for:
  - evidence-2
  - what
- id: owner
  call: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  fn: owner()(address)
  is: '0x239E71144d9A24241c64C3d237368C3a3508A0E8'
  says: the owner is this account
  for:
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x239e71144d9a24241c64c3d237368c3a3508a0e8'
  is: delegation
  target: '0x79db78d92a462fdc32806f5aab8a4e7f6a1971b5'
  says: the owner's account holds an EIP-7702 delegation, so it is a live account
  for:
  - notes
- id: ownernonce
  nonce: '0x239e71144d9a24241c64c3d237368c3a3508a0e8'
  min: 4800
  says: the owner account has sent thousands of transactions
  for:
  - notes
- id: setsigner
  bytecode: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  has: 5b6106556107dc565b6001600160a01b0316610666610429565b6001600160a01b03161461068c5760405162461bcd60e51b815260040161028590610a34565b600380546001600160a01b0319166001600160a01b039290921691
  says: changeSigner requires owner() == msg.sender and then stores the new address in slot 3
  for:
  - evidence-2
  - justification
  - what
- id: setstart
  bytecode: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  has: 5b6102c76107dc565b6001600160a01b03166102d8610429565b6001600160a01b0316146102fe5760405162461bcd60e51b815260040161028590610a34565b600655565b
  says: changeStartAt requires owner() == msg.sender and then stores the value in slot 6
  for:
  - what
- id: window
  bytecode: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  has: 4260065411156105415760405162461bcd60e51b8152600401610285906109eb565b600754600654610550916107e0565b421061056e57
  says: claim requires startAt <= now and now < startAt + duration
  for:
  - what
- id: startat
  call: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  fn: startAt()(uint256)
  is: 1621933200
  says: claims opened on 25 May 2021
  for:
  - what
- id: duration
  call: '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  fn: duration()(uint256)
  is: 172800
  says: the window lasts 48 hours
  for:
  - notes
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is in 2026, long after the window closed
  for:
  - what
- id: allow
  call: '0xd068ae19e3d6c44ec0838a6277acc99641f53c08'
  fn: allowance(address,address)(uint256)
  args:
  - '0x0D614C0326953528F8Ad2b6f842F7e336F6f9CEA'
  - '0xf64688f1e79efe4742b4e19a58d1ab8700d66704'
  is: 0
  says: the token source has approved this contract for nothing
  for:
  - notes
- id: fromcode
  code: '0x0d614c0326953528f8ad2b6f842f7e336f6f9cea'
  is: empty
  says: the token source is an account with no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f64688f1, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the owner is live and changeSigner is known; the card should tell the
    team to replace the signer with changeSigner before its account takes real code'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NMT claim signer must be replaced before its account takes real code. Callers claim NMT by bringing
    an ECDSA signature from one stored signer key. If that signer''s account takes real code, its signature stops
    counting and claims revert; an EIP-7702 delegation keeps working. The claim window ended in May 2021; the owner
    can reopen it and replace the signer. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree,
    objections kept as the reader''s notes, none a failing part: action: left empty, but the owner is live and changeSigner
    is known; the card should tell the team to replace the signer with changeSigner before its account takes real
    code.'
related: []
---

## What happens

Callers claim NMT by bringing an ECDSA signature from one stored signer key. If that signer's account takes real code, its signature stops counting and claims revert; an EIP-7702 delegation keeps working. The claim window ended in May 2021; the owner can reopen it and replace the signer.

## Evidence

- The [unverified code](https://etherscan.io/address/0xf64688f1e79efe4742b4e19a58d1ab8700d66704#code) recovers the signature with the precompile at address 1 and compares it with the stored signer.
- The [signer](https://etherscan.io/address/0x171dca6d20b4b4e19368b2ab7b63ae9c14ab973d) is an account with an EIP-7702 delegation; the owner can replace it.

## Reviewer notes

### Mechanism

claim(v,r,s) requires the caller not to have claimed, hashes data that includes msg.sender, recovers the signer with the ecrecover precompile (address 1, all gas forwarded, bytecode 0x49f-0x505) and reverts unless the result equals storage slot 3, signer(). Then it requires startAt <= now < startAt + duration (slots 6 and 7), marks the caller as claimed and pulls amount (20e18 raw units) of NMTToken from `from` (slot 5) to the caller with transferFrom. Under EIP-8151 an account with real code makes ecrecover return nothing, the compare sees zero, and the call reverts. changeSigner, changeStartAt and the other setters require owner() == msg.sender. At the block the signer holds an EIP-7702 delegation, which keeps recovering. Unverified code: read from bytecode and function selectors, no decompiled source used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: the bytecode calls only the precompile at address 1 for the signature; the one other external call is the token's transferFrom (0x23b872dd).
- Ruled out: Path closed for good: the claim window ended in 2021, but startAt is owner-settable and the owner is a live account (nonce 4847, EIP-7702 delegation), so it can reopen.
- Ruled out: Reopening also needs `from` (an account with no code, holding 4,000,000 NMT raw 4e24) to approve this contract: its allowance is 0 at the block.
- Ruled out: Direct path without a signature: no function claims or pays without the signature check; the contract holds no tokens or ETH.
- Ruled out: Who holds the signer key and whether it is the owner: not shown by any read, so no action is written.
- Ruled out: The one transaction that called this address in the last 90 days (0xf136878b...8313, a Multicall3 batch with EIP-7702 authorizations) was not read call by call; it cannot have been a claim, which reverts outside the window.
- Ruled out: Replay under EIP-8151: none in the dossier for this code; nothing here uses a fixed gas amount (GAS opcode forwards all gas), so no breaks-by-itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
