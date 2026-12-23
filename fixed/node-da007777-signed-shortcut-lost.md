---
id: node-da007777-signed-shortcut-lost
format: 2
title: NODE holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  name: NODE
  code: verified
  code_url: https://etherscan.io/address/0xda007777d86ac6d989cc9f79a73261b3fc5e0da0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1000
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Tell holders to use approve and transfer directly once their account takes real code; the signed paths stop.
evidence_level: source
checks:
- id: recover
  source: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  file: contracts/Token/DNDAOToken.sol
  line: 75
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  file: contracts/Token/DNDAOToken.sol
  line: 78
  has: recoveredAddress != address(0) && recoveredAddress == signer
  says: the recovered address must equal the named signer
  for:
  - evidence-1
- id: permit-fn
  selector: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: twa-fn
  selector: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the deployed code has transferWithAuthorization
  for:
  - what
- id: approve-fn
  selector: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - justification
- id: transfer-fn
  selector: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  fn: transfer(address,uint256)
  says: the deployed code has a direct transfer
  for:
  - justification
- id: approve-body
  source: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  file: contracts/Token/DNDAOToken.sol
  line: 167
  has: _approve(msg.sender, spender, value);
  says: approve acts for the caller with no signature
  for:
  - action
  - evidence-2
  - what
- id: transfer-body
  source: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  file: contracts/Token/DNDAOToken.sol
  line: 176
  has: _transfer(msg.sender, to, value);
  says: transfer acts for the caller with no signature
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xda007777d86ac6d989cc9f79a73261b3fc5e0da0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da007777, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NODE holders whose accounts take real code lose permit and signed transfers. NODE accepts a holder''s
    ECDSA signature for permit and transferWithAuthorization. A holder whose account takes real code can no longer
    use them; an EIP-7702 delegation keeps working. Direct approve and transfer calls still work. Filed INFORMATIONAL
    PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignedData requires ecrecover == signer (DNDAOToken.sol:75,78), no ERC-1271, and direct approve/transfer use msg.sender; all checks ok."
  claims: "a2f4cbed49449612de5dcd2c0aa981549c9411f5f8787df76a83f07560dbe2b8"
related: []
---

## What happens

NODE accepts a holder's ECDSA signature for permit and transferWithAuthorization. A holder whose account takes real code can no longer use them; an EIP-7702 delegation keeps working. Direct approve and transfer calls still work.

## Evidence

- [_validateSignedData](https://etherscan.io/address/0xda007777d86ac6d989cc9f79a73261b3fc5e0da0#code) recovers the signer with ecrecover and requires it to equal the named holder.
- [approve](https://etherscan.io/address/0xda007777d86ac6d989cc9f79a73261b3fc5e0da0#code) sets an allowance from msg.sender with no signature.

## Reviewer notes

### Mechanism

permit (lines 194-216) and transferWithAuthorization (218-250) call _validateSignedData (65-81), which recovers the signer with ecrecover and requires it to equal the owner or from address; there is no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an account with real code, so those two calls revert for it. approve (162-169) and transfer (171-178) use msg.sender and need no signature, so the holder keeps moving and approving by direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the deployed code has neither isValidSignature selector.
- Ruled out: a minter-only or admin path that matters here: the code has no upgrade path (not a proxy), and the minter slot is zero at the block, so no one can mint.
- Ruled out: a fixed-gas recovery: the code calls ecrecover as a plain Solidity call, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
