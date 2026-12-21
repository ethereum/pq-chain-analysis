---
id: hookmind-0784b641-signed-shortcut-lost
format: 2
title: Hookmind permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder with real code can still approve by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  name: Hookmind
  code: bytecode
  code_url: https://etherscan.io/address/0x0784b641a12ca9b419a5321ea0a2b8f360130bf8#code
  copies: 2
  family: 14828e2ec3d747edb39063e2d51709d5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and to call approve directly.
evidence_level: bytecode
checks:
- id: name
  call: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  fn: name()(string)
  is: Hookmind
  says: the token's name read from the chain
  for:
  - name
- id: permit-sel
  selector: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  has: 60015afa156102d0576001600160a01b035f51168281159182156102c5575b50506102b657
  says: permit calls the ecrecover precompile with all gas and reverts unless the recovered address is non-zero
    and equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: approve-sel
  selector: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - justification
- id: approve-code
  bytecode: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  has: 335f52600160205260405f208282165f526020528260405f2055
  says: approve stores the allowance under the caller's own address, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-tx
  tx: '0x442320110e490773ca0547d1506acc013a311fd1efbb0b0c149a1c1c8b381b17'
  to: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  ok: true
  says: a holder set an allowance by calling approve directly
  for:
  - action
  - evidence-2
- id: holder-nonce
  call: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  fn: nonces(address)(uint256)
  args:
  - '0x5fcaf5f2e023433b9ab572cd5c9a57289f44997b'
  is: '0'
  says: the largest holder has never used permit
  for:
  - evidence-2
- id: holder-balance
  call: '0x0784b641a12ca9b419a5321ea0a2b8f360130bf8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fcaf5f2e023433b9ab572cd5c9a57289f44997b'
  is: '899999999999999999999999999'
  says: this account holds all but one unit of the 900,000,000 supply
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0784b641, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hookmind (unverified): permit accepts only an ECDSA signature recovering the holder, no ERC-1271,
    no pause; approve stays open. Live. Migration notice: INFORMATIONAL (PQ-19), from LOW. Refuter agreed. Candidate:
    bytecode only, whose open.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2d0c30355ba647d327cb397b297160bddceffe0399591207001ce06a221c7cf8"
related: []
---

## What happens

Hookmind's permit sets an allowance from an ECDSA signature that must recover to the holder, with no ERC-1271 path and no pause, so it is live. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [Runtime code](https://etherscan.io/address/0x0784b641a12ca9b419a5321ea0a2b8f360130bf8#code): permit recovers the signer with ECDSA and reverts unless it is the holder; approve keys the allowance on the caller.
- [The largest holder](https://etherscan.io/tx/0x442320110e490773ca0547d1506acc013a311fd1efbb0b0c149a1c1c8b381b17) set its allowance by a direct approve call; its permit nonce is 0.

## Reviewer notes

### Mechanism

Unverified code (hash 0x838ca729..., matching the dossier). Selector 0xd505accf jumps to 0x012c: reverts if deadline < block.timestamp, reads and increments nonces[owner] (slot 2 mapping), builds the struct hash with typehash 0x76d62d7a... and the 0x1901 digest with the domain separator, then STATICCALLs precompile 1 with all gas (PUSH1 1 GAS STATICCALL). The recovered address must be non-zero and equal owner, else it reverts with 0xa5614959; on success it writes allowance[owner][spender] and emits Approval. No owner or pause guard sits on this path. approve (0x095ea7b3, at 0x093f) writes allowance[msg.sender][spender] with no guard. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the code.
- Ruled out: A fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: A proxy: the EIP-1967 implementation slot is empty and the code holds no DELEGATECALL.
- Ruled out: The permit typehash is 0x76d62d7a..., not the EIP-2612 string's 0x6e71edae...; this changes which typed data signers sign, not the EIP-8151 effect.
- Ruled out: Transfers and transferFrom first ask an external contract 0x9614f389c48874fba143d0b8d1d5432e341ef246 (selector 0xd2d0d6b7) about the sender; approve and permit do not, and this is outside this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
