---
id: bchtoken-b5badfa6-signed-shortcut-lost
format: 2
title: vBCH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve and
  transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5badfa6e69728adba44d67c98b05f1d1d40182e'
  name: BchToken
  code: verified
  code_url: https://etherscan.io/address/0xb5badfa6e69728adba44d67c98b05f1d1d40182e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe7db40ac82fa067efd5e065cf6ae07c3f28f972a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 41
impact: liveness
action: Tell holders that permit and transferWithPermit stop once their account takes real code; approve and transfer
  keep working.
evidence_level: source
checks:
- id: ecrecover-eip712
  source: '0xb5badfa6e69728adba44d67c98b05f1d1d40182e'
  file: BchToken.sol
  line: 492
  has: address signer = ecrecover(hash, v, r, s);
  says: the signed path recovers the signer with ecrecover and compares it to the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0xb5badfa6e69728adba44d67c98b05f1d1d40182e'
  file: BchToken.sol
  line: 413
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-fn
  selector: '0xb5badfa6e69728adba44d67c98b05f1d1d40182e'
  fn: transfer(address,uint256)
  says: the code has a direct transfer
  for:
  - action
  - justification
  - what
- id: permit-fn
  selector: '0xb5badfa6e69728adba44d67c98b05f1d1d40182e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: no-1271
  bytecode: '0xb5badfa6e69728adba44d67c98b05f1d1d40182e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb5badfa6e69728adba44d67c98b05f1d1d40182e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5badfa6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit (BchToken.sol 441-484) require ecrecover==holder (492, 498); no ERC-1271, no pause; approve (413) and transfer remain."
  claims: "4f805b94a08c37cee8749e11505d248a6f7786191667268c0717a85f4411a2a3"
related: []
---

## What happens

vBCH lets a holder approve or transfer by an ECDSA signature (permit, transferWithPermit). An account that takes real code can no longer sign this way; direct approve and transfer calls work.

## Evidence

- [verifyEIP712](https://etherscan.io/address/0xb5badfa6e69728adba44d67c98b05f1d1d40182e#code) accepts a signature only if ecrecover returns the holder; no ERC-1271 path.
- [approve](https://etherscan.io/address/0xb5badfa6e69728adba44d67c98b05f1d1d40182e#code) sets the allowance directly for the caller.

## Reviewer notes

### Mechanism

permit and transferWithPermit (BchToken.sol 441-484) call verifyEIP712 or verifyPersonalSign (486-501), each comparing ecrecover's result to the holder. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so the signed path fails for it. The contract has no ERC-1271 path. approve (411) and transfer (513) are the direct equivalents for the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: none, selectors 0x1626ba7e and 0x20c13b0b are absent from the code.
- Ruled out: a fixed gas amount for ecrecover: the Solidity ecrecover builtin forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
