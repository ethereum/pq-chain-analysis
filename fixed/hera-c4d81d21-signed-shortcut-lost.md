---
id: hera-c4d81d21-signed-shortcut-lost
format: 2
title: HERA holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve sets the same allowance with
  no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  name: HERA
  code: verified
  code_url: https://etherscan.io/address/0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809#code
  copies: 2
  family: 31d4bcc591bbf048f3e1e1e4343cc36e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  file: HERA.sol
  line: 1505
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: require-owner
  source: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  file: HERA.sol
  lines:
  - 1506
  - 1508
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
- id: permit-here
  selector: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit entry point
  for:
  - what
- id: approve
  source: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  file: HERA.sol
  lines:
  - 1192
  - 1196
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - notes
- id: no-1271-legacy
  selector: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - notes
- id: plain-recover
  source: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  file: HERA.sol
  line: 433
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call that fixes no gas amount
  for:
  - notes
- id: owner-absent
  selector: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  fn: owner()(address)
  absent: true
  says: the token has no owner function, so no owner path can replace or waive the signed check
  for:
  - notes
- id: hera-body
  source: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  file: HERA.sol
  lines:
  - 1547
  - 1552
  has: contract HERA is ERC20, ERC20Permit, AccessControl {
  says: the contract adds only a constructor, so nothing beside the stock token, permit and role code can replace
    the signed check
  for:
  - notes
- id: supply
  call: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  fn: totalSupply()(uint256)
  is: '2500000000000000000000000000'
  says: 2,500,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: mint
  logs: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000697f2563bf57e8de7682a72a526cc942e37a6777'
  from: 15363192
  to: 15363192
  has: 0813f3978f89409844000000
  says: the whole 2,500,000,000 supply was minted to 0x697f2563bf57e8de7682a72a526cc942e37a6777 in the deployment
    block
  for:
  - what
- id: minter-balance
  call: '0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809'
  fn: balanceOf(address)(uint256)
  args:
  - '0x697f2563bf57e8de7682a72a526cc942e37a6777'
  is: '0'
  says: the deployment recipient holds none of the supply at the block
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
- who: r-c4d81d21, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HERA (stock OpenZeppelin 4.7.3 ERC20, 2,500,000,000 supply at the block, holds nothing priced): the
    EIP-2612 permit recovers the holder with plain ecrecover (HERA.sol line 433) and requires it to name the owner,
    with no ERC-1271 selector or code-size branch in the deployed code, and approve sets the same allowance with
    no signature. Kept as a PQ-19 migration notice, INFORMATIONAL: a holder whose account takes real code loses
    only permit, direct approve keeps working and an EIP-7702 delegation still recovers; the address holds nothing
    priced. Fix: tell holders permit stops once their account takes real code. No corrections: author and refuter
    agreed; 19 checks re-ran (supply 2.5e27, 18 decimals, deployment recipient balance 0 with permit nonce 0, mint
    log). One open question stays: which addresses hold the 2.5B supply (log-only; the card claims only that the
    supply exists), so the card files as a candidate; the row''s copies:2 lead is unbacked by the dossier or study
    results and goes to the lane task.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 12 checks re-ran ok; source shows plain ecrecover with require(signer == owner) (HERA.sol 433), no ERC-1271 selector or code-size branch, approve direct; supply 2.5e27 at the block with the deployment recipient holding 0"
  claims: "5a536316d7617e0878930afefb3050f7c7410cc3705ba725bb8877d92ff2eceb"
related: []
---

## What happens

The HERA token sets an allowance when the holder calls approve, or when a permit signature recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works. 2,500,000,000 tokens exist at the block; the deployment recipient holds none.

## Evidence

- [permit](https://repo.sourcify.dev/1/0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://repo.sourcify.dev/1/0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809) sets the caller's own allowance directly, with no signature.
- [The token](https://repo.sourcify.dev/1/0xc4d81d2103cf5522e4356a6cc0eb11aa97cd3809) has 2,500,000,000 tokens in supply at the block.

## Reviewer notes

### Mechanism

HERA is OpenZeppelin v4.7 ERC20 with ERC20Permit and AccessControl; the contract itself adds only a constructor, which mints 2,500,000,000 HERA to the deployer and grants that address the admin role. permit (lines 1490-1509) checks the deadline, hashes the EIP-712 permit with the owner's next nonce, and recovers the signer with ECDSA.recover, a plain ecrecover call that fixes no gas amount (line 433). It reverts unless the recovered address equals the owner named in the call (line 1506), then sets that owner's allowance (line 1508). There is no ERC-1271 branch, and the runtime code holds neither isValidSignature selector. approve (lines 1192-1196) sets the caller's own allowance from msg.sender with no signature, so a holder whose account takes real code sets the same allowance by a direct call. At block 26,438,999 totalSupply is 2,500,000,000 tokens (18 decimals); the deployment recipient 0x697f2563bf57e8de7682a72a526cc942e37a6777 holds none and its permit nonce is 0, so the supply sits with later holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 1505-1506) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: the recovery is a plain ecrecover call that fixes no gas amount (line 433), so permit keeps working until a holder's account takes real code; no replay or real failure is recorded for this address.
- Ruled out: a second signed path beside permit: the contract adds only a constructor (lines 1547-1552), so the only recovery in the code is the one permit makes; transfer, approve and the role functions take no signature.
- Ruled out: an owner or admin path that replaces the signed check: the code holds no owner() selector, and the role functions only grant and revoke roles, none of which changes how permit checks a signature.
- Ruled out: implementation code unused on its own: not a proxy (the scaffold read no delegatecall or upgrade selector), the whole supply was minted at this address in block 15,363,192, and it is still in supply at the block.

### Questions

- Which addresses hold the 2,500,000,000 HERA at the block? The holder list needs a transfer-log scan, which the pinned node does not serve; the card claims only that the supply exists and the deployment recipient holds none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
