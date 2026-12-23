---
id: contract-602092b4-signed-shortcut-lost
format: 2
title: Test Token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  code: bytecode
  code_url: https://etherscan.io/address/0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2#code
  copies: 9
  family: f8b29cf01ad9a2e08ece6cf7e28d1e53
  admin: '0x2dc42b2fc8b1d764081da3d559654cc72b3c3460'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code; permit will
  refuse them.
evidence_level: bytecode
checks:
- id: name
  call: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  fn: name()(string)
  is: Test Token
  says: the token's name on chain is Test Token
  for:
  - what
- id: permit-sel
  selector: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-ecdsa
  bytecode: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  has: 60208060805f60015afa93853d5103610
  says: permit staticcalls the ecrecover precompile with all gas and compares the recovered address with the owner
    argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-permit
  bytecode: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  has: 63ddafbaef5f526004601cfd
  says: a mismatch reverts with InvalidPermit
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve
  bytecode: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  has: 60243590602052637f5e9f20600c52335f52806034600c2055
  says: approve stores the amount as the allowance of the caller for the spender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open
  call: '0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2'
  data: '0xd505accf0000000000000000000000002dc42b2fc8b1d764081da3d559654cc72b3c34600000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a permit with a future deadline and a bad signature reaches the signature check at the block and fails only
    there
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-602092b4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Test Token permit is ECDSA-only, direct approve open; the refuter
    agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9b2aedaad779ca85ff477ceb6dc50993242961870c3bb8b8d2bc0c4879aa96d6"
related: []
---

## What happens

Test Token lets a holder approve a spender by a direct approve call or by an ECDSA-signed permit that anyone can submit. Permit is open at this block and has no ERC-1271 path: a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call; the code asks no signer contract.
- [approve](https://etherscan.io/address/0x602092b4dd2ee37169fa0dca5fc2b05e004fecf2#code) sets the caller's own allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code (a Solady-style ERC20 with a 404-style NFT side). permit (0xd505accf) hashes the EIP-712 permit, stores v, r, s at memory 0x00-0x80 and does staticcall(gas(), 0x01, 0, 0x80, 0x20, 0x20) at pc 0x68d, forwarding all gas; it then subtracts the owner argument from the returned word and jumps to a revert with InvalidPermit (0xddafbaef) when they differ. On a match it writes the allowance and emits Approval. approve (0x095ea7b3) stores allowance[caller][spender] = amount (pc ~0x1cc5: CALLER, allowance seed 0x7f5e9f20, SSTORE), so a holder whose account takes real code can still approve by calling directly. A permit call at the block with a valid deadline and a bad signature reverts with InvalidPermit, which shows the recovery is reached (no pause in front of it). Neither ERC-1271 selector appears in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to 0x01 passes GAS (all remaining gas), so nothing here breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: permit with a future deadline reaches the signature check at the block and reverts only with InvalidPermit.
- Ruled out: other recoveries: the only staticcall to 0x01 is in permit; the three delegatecalls go to a constant library 0x602bb7e5cec4ebb4b6374faaea66f212c54203cf with selectors 0x4dd2f53a and 0x9f3c09cf (trait data), not to a signature check.
- Ruled out: the code read at the block hashes to the dossier's code hash 0xe24b6149eeb50412497795449aeff9129c34e79306c1447dfae5d8d328d5c74a; the 8 other addresses of the family are their own rows.

### Questions

- Whose tokens are at stake: the owner 0x2dc42b2fc8b1d764081da3d559654cc72b3c3460 holds about 579.65 of the 6,666 TEST supply; who holds the rest needs Transfer logs, which this review did not read. whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
