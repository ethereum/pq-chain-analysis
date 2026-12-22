---
id: contract-68dbaac1-signed-shortcut-lost
format: 2
title: Bot's signatures stop counting once its fixed operator takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the operator takes real code; it still acts by a direct delegate() call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  code: bytecode
  code_url: https://etherscan.io/address/0x68dbaac14efd3f9843be43a338bcd0fe6f11966f#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep operator 0xad7149…9b21 off real code while signed orders are needed; an EIP-7702 delegation keeps working.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  fn: isValidSignature(bytes32,bytes)
  says: the contract exposes the ERC-1271 check
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114
  says: the precompile at address 1 is called with all gas and its result compared with the constant 0xad7149…9b21
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  has: 73ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114156106d757630b135d3f60e11b8252602082f3
  says: the magic value 0x1626ba7e is returned only when the recovered address equals the constant operator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: functions check the caller against the same constant operator address
  for:
  - evidence-2
  - whose
- id: dcall
  bytecode: '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  has: 60401c6001600160a01b03165af4
  says: the operator-gated function delegatecalls an address taken from calldata
  for:
  - evidence-2
- id: signer
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the operator account holds an EIP-7702 delegation, not real code
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: sel-dcall
  bytecode: '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  has: 63c89e4361811461033457
  says: the dispatcher sends selector 0xc89e4361 to 0x0334
  for:
  - justification
  - what
- id: dcall-gate
  bytecode: '0x68dbaac14efd3f9843be43a338bcd0fe6f11966f'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461077f565b60171936018060188537838482868660401c6001600160a01b03165af490
  says: that function requires CALLER to equal the constant key 0xad71…9b21, then DELEGATECALLs an address read
    from calldata with all gas
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-68dbaac1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot, not upgradeable: isValidSignature (65- and 64-byte forms) answers yes only when
    ecrecover gives the operator 0xad71…9b21, a code constant, and delegate() (0xc89e4361) admits only that key
    as caller, then delegate-calls caller-chosen code. Moved signer-upgrade-only MEDIUM -> signed-shortcut-lost
    INFORMATIONAL PQ-19 (as its author first proposed). Operator holds an EIP-7702 delegation; holds no ETH. Candidate
    on bytecode evidence. Refuter agreed with the PQ-17 card; reader added the direct-path checks. Re-filed 2026-12-09
    by the lead''s correction on #776 (patterns.md step 3, raised on #818): the key holder keeps a key-gated direct
    path for the same act, so PQ-19 with checks of that path, not PQ-17 under the earlier bot-row ruling.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both ecrecover paths (0x6aa, 0x73c) compare only with constant 0xad71\u20269b21; delegate() 0xc89e4361 gates CALLER on it and DELEGATECALLs, so PQ-19 fits"
  claims: "f9c82d32e9e79c166f2851aa70ba18a51aaf1d30405ab6083fe43a1d7a42965b"
related: []
---

## What happens

It answers ERC-1271 checks by recovering the signer with ECDSA and comparing it with one operator address fixed in its code. If the operator's account takes real code, its signatures stop counting; it still moves funds by calling delegate() (0xc89e4361). It holds no ETH at the block.

## Evidence

- [Bytecode](https://etherscan.io/address/0x68dbaac14efd3f9843be43a338bcd0fe6f11966f#code): isValidSignature recovers with ECDSA and compares with the constant 0xad7149…9b21.
- [Bytecode](https://etherscan.io/address/0x68dbaac14efd3f9843be43a338bcd0fe6f11966f#code): a function lets 0xad7149…9b21, as caller, run code of its choice in the contract.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x1626ba7e (isValidSignature) jumps to 0x640: it copies the hash, v, r, s, checks s is in the low half, STATICCALLs precompile 1 with all gas and returns the magic value 0x1626ba7e only when the recovered address equals the PUSH20 constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (0x6ad-0x6d7, and the 64-byte form at 0x73d-0x769). Nothing is read from storage, so the operator key cannot change without new code. Selector 0xc89e4361 (0x335) requires CALLER == the same constant and then DELEGATECALLs an address taken from calldata (0x371); selector 0x83197ef0 is gated the same way and self-destructs. So the operator acts directly as the caller, a check that does not depend on ECDSA. The operator account holds an EIP-7702 delegation at the block, which still recovers under EIP-8151. Reader (lead's ruling on bot rows): an ERC-1271 answer for a signed order that a counterparty fills is a different act from the operator's direct calls, so the notice is PQ-17, not PQ-19. Reader, 2026-12-09: the key holder keeps a direct path for the same act (selector 0xc89e4361 (dispatch to 0x0334): at 0x0338 it requires CALLER == 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (the same constant) and at 0x0370 DELEGATECALLs an address taken from calldata with all gas, so the key holder runs any code of its choice as this contract, including approve and tran), so the notice is PQ-19 (patterns.md step 3; the lead's correction on #776).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the old root issue): the contract has no proxy slot and reads the key from a constant; the operator keeps a direct-call path (CALLER check), so this is a lost signed path, not a key only an upgrade replaces.
- Ruled out: fixed gas to the precompile: the recovery STATICCALL passes GAS (all remaining gas), bytes 60015afa.
- Ruled out: the operator already having real code: its account holds an EIP-7702 delegation, which still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
