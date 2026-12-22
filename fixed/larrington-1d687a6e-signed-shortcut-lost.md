---
id: larrington-1d687a6e-signed-shortcut-lost
format: 2
title: LARR holders whose accounts take real code lose permit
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
  address: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  name: Larrington
  code: verified
  code_url: https://etherscan.io/address/0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  is: contract
  bytes: 4923
  says: the address holds 4,923 bytes of contract code
  for:
  - notes
- id: permit-sel
  selector: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-sel
  selector: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  fn: approve(address,uint256)
  says: the runtime code has the approve function
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance
  for:
  - notes
- id: approve-body
  source: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has zero supply at the block
  for:
  - what
- id: owner
  call: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  fn: owner()(address)
  is: '0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc'
  says: the owner is 0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc
  for:
  - what
- id: mint
  source: '0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa'
  file: contracts/Larrington.sol
  line: 37
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint tokens
  for:
  - what
- id: owner-eoa
  code: '0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc'
  is: empty
  says: the owner holds no code, an externally owned account
  for:
  - what
- id: owner-nonce
  nonce: '0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc'
  min: 1
  says: the owner has sent transactions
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
- who: r-1d687a6e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LARR ERC-20 at 0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa: permit recovers the holder with ecrecover
    and requires it to equal the owner (ERC20Permit.sol lines 59-60); approve (ERC20.sol lines 120-123) sets the
    caller''s own allowance. LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses
    only permit; approve still works. totalSupply is 0 at block 26,438,999; owner is an EOA (nonce 47) that can
    still mint. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit permit recovers the signer and requires equality (line 60), while approve sets the caller's own allowance; totalSupply is 0 and the owner EOA can mint; the PQ-19 migration notice holds."
  claims: "7f16657b20088ea24e92a36468dca1442b946d07153a9108ced97ca09ccb53a6"
related: []
---

## What happens

The LARR token has no supply at this block; its owner can still mint. It lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1d687a6e9b0f6e26618db6039e3ad598b80c6ffa#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 42-65) builds the EIP-712 digest and recovers the signer with ECDSA.recover at line 59; line 60 requires signer == owner, and line 64 sets the allowance. approve (ERC20.sol lines 120-124) sets the caller's own allowance. Nothing calls the holder's account: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts with ECDSAInvalidSignature and permit stops working; a 7702 delegation still recovers. The token has totalSupply 0 at the block; the owner is an EOA (nonce 47) that can call mint (Larrington.sol line 37, onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with code: neither isValidSignature selector is in the runtime code, and permit has no such branch.
- Ruled out: an unused implementation or retired copy: this address holds its own token code (4,923 bytes), is not a proxy, and its owner is an EOA with nonce 47 that can still call mint.
- Ruled out: another signed function left out: in the verified source the only ECDSA recovery is permit's; transfer, approve, owner transfer and the bridge mint/burn take no signature.
- Ruled out: a later on-chain check of a signature: permit is checked in the same call that sets the allowance, and no signature is kept for a later step.
- Ruled out: a gas amount fixed below the new recovery price: the code forwards all gas to ecrecover through the ECDSA library and has no call with a fixed gas limit; the dossier holds no replay.
- Ruled out: a direct-call alternative for the same act: approve sets the caller's own allowance without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
