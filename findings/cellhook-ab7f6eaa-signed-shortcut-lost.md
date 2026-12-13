---
id: cellhook-ab7f6eaa-signed-shortcut-lost
format: 2
title: CELL holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab7f6eaafff791c3ef699a3df271fd4d90389044'
  name: CellHook
  code: verified
  code_url: https://etherscan.io/address/0xab7f6eaafff791c3ef699a3df271fd4d90389044#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2341
  whose: users
  basis: held
activity:
  txs_90d: 353
impact: liveness
action: Tell holders that permit stops for accounts that take real code; they can approve spenders with a direct
  approve call instead.
evidence_level: source
checks:
- id: permit-recover
  source: '0xab7f6eaafff791c3ef699a3df271fd4d90389044'
  file: ../lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xab7f6eaafff791c3ef699a3df271fd4d90389044'
  file: ../lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the owner named in the call; there is no other way to pass
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-selector
  selector: '0xab7f6eaafff791c3ef699a3df271fd4d90389044'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: approve
  source: '0xab7f6eaafff791c3ef699a3df271fd4d90389044'
  file: ../lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth-yield
  source: '0xab7f6eaafff791c3ef699a3df271fd4d90389044'
  file: src/CellHook.sol
  line: 40
  has: is the yield (70% streamed to live mass / 30% to the kill bounty)
  says: the ETH the contract takes in fees is paid to holders
  for:
  - whose
- id: claim-eth
  source: '0xab7f6eaafff791c3ef699a3df271fd4d90389044'
  file: src/CellHook.sol
  lines:
  - 299
  - 302
  has: amount = _claimEth(_idOf(msg.sender), msg.sender);
  says: claimEth pays a holder its cell's accrued ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab7f6eaa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CellHook (verified): its only signature check is the inherited solmate permit (signer must equal
    the owner, line 154), no ERC-1271 path; approve stays direct: migration notice, INFORMATIONAL (PQ-19), down
    from the study''s LOW. The 1.30 ETH equals bloodReserve, holders'' fee yield (whose: users). The refuter agreed.
    Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solmate permit requires ecrecover==owner (ERC20.sol:130,154), no isValidSignature in source; approve (68-69) sets the caller's allowance directly"
  claims: "f5f1812b3a15ac4cf4beaa2ec477c33c588845f8632be5d343ee3b71bc3fe8ff"
related: []
---

## What happens

The CELL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps working, and the direct approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0xab7f6eaafff791c3ef699a3df271fd4d90389044#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xab7f6eaafff791c3ef699a3df271fd4d90389044#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

CellHook inherits solmate's ERC20 and does not override permit. permit (ERC20.sol, lines 116-160) builds the EIP-712 Permit digest with the owner's nonce, recovers the signer with the ecrecover builtin (which forwards all available gas), requires the recovered address to be nonzero and equal to the owner argument, and sets allowance[owner][spender]. There is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so the require fails and permit reverts for that owner. approve (lines 68-69) sets allowance[msg.sender][spender] directly, so the same approval stays open by a direct call. CellHook's own transfer and transferFrom overrides (CellHook.sol lines 187-199) take no signature. The contract's ETH balance is the holders' swap-fee yield, paid out by claimEth to the caller's cell.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: solmate permit has none (lines 116-160).
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin, which forwards all available gas; the scanner records no gas constant.
- Ruled out: other recoveries: CellHook.sol, CellDish.sol, CellNFT.sol and CellRenderer.sol contain no ecrecover; the only recovery is solmate's permit.
- Ruled out: a rated issue: a permit signature is consumed in the same call that checks it, so no party holds a signature that is re-checked later; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
