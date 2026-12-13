---
id: fiat-586aa273-signed-shortcut-lost
format: 2
title: FIAT token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; the direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  name: FIAT
  code: verified
  code_url: https://etherscan.io/address/0x586aa273f262909eef8fa02d90ab65f5015e0516#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 1198
  has: constructor() Guarded() ERC20("Fixed Income Asset Token", "FIAT") ERC20Permit("Fixed Income Asset Token")
    {}
  says: the token is named Fixed Income Asset Token, symbol FIAT
  for:
  - what
- id: decimals
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 218
  has: return 18;
  says: the token has 18 decimals
  for:
  - evidence-3
- id: permit-fn
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  lines:
  - 1045
  - 1053
  has: function permit(
  says: permit is defined here, a public function with no modifier
  for:
  - notes
- id: deadline
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 1054
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's time guard is the deadline the caller passes, not a stored window
  for:
  - notes
- id: nonce
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 1056
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: the signed message carries the owner's own nonce, which permit uses up
  for:
  - notes
- id: recover
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 1060
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 812
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover ends in a plain ecrecover call
  for:
  - evidence-1
  - what
- id: match
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 1061
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 1063
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
  - whose
- id: approve-fn
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 266
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a public function with no signature argument
  for:
  - evidence-2
  - what
- id: approve-caller
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  lines:
  - 267
  - 268
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance, the same act as permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msg-sender
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 132
  has: return msg.sender;
  says: _msgSender is the direct caller
  for:
  - evidence-2
- id: holder-transfer
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  lines:
  - 243
  - 245
  has: address owner = _msgSender(); _transfer(owner, to, amount);
  says: 'each holder moves its own balance: the tokens at stake are the holders'''
  for:
  - whose
- id: mint-guard
  source: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  file: FIAT.sol
  line: 1206
  has: function mint(address to, uint256 amount) external override checkCaller {
  says: mint is open only to callers that pass checkCaller; permit has no such modifier
  for:
  - notes
- id: supply
  call: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  fn: totalSupply()(uint256)
  is: '4263665149300207947753'
  says: tokens exist at this address at the block, so holders can use permit
  for:
  - evidence-3
  - what
- id: is-contract
  code: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  is: contract
  says: the address holds contract code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - notes
- id: approve-sel
  selector: '0x586aa273f262909eef8fa02d90ab65f5015e0516'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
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
- who: r-586aa273, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FIAT token: permit recovers with ECDSA only and requires the holder, approve does the same act directly:
    PQ-19 INFORMATIONAL, live (supply about 4,263.67 FIAT at block 26438999; only the deadline and nonce guard permit).
    whose users from the holder-only transfer and permit-approve source lines. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (FIAT.sol:1045-1064) requires ECDSA.recover == owner with no 1271 path; approve (266-268) sets the caller's allowance; no other card; totalSupply > 0 shows the path live"
  claims: "a978d6c95abde90ffda0792f14b40a65b8c7ad0d34a2c8beee3ee18843e1076b"
related: []
---

## What happens

This FIAT token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Tokens exist here at the block, so the permit path is live.

## Evidence

- [permit](https://etherscan.io/address/0x586aa273f262909eef8fa02d90ab65f5015e0516#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x586aa273f262909eef8fa02d90ab65f5015e0516#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0x586aa273f262909eef8fa02d90ab65f5015e0516#readContract) has a supply of about 4,263.67 FIAT at the block.

## Reviewer notes

### Mechanism

permit (FIAT.sol, lines 1045-1064) is public with no modifier. It requires block.timestamp <= deadline, the caller's argument (1054), hashes the request with the owner's nonce, which it uses up (1056), recovers the signer with ECDSA.recover (1060; ecrecover on line 812) and requires it to equal owner (1061) before _approve(owner, spender, value) (1063). No stored flag, window, cap or pause is on that path, and nothing calls the owner's account. approve (266-270) sets the allowance of msg.sender, the same act by a direct call. At block 26,438,999 totalSupply() is 4263665149300207947753 base units (18 decimals), so holders exist and the signed path is live. Mint is behind checkCaller (1149-1153, canCall at 1177), whose rights the ANY_SIG root grants (allowCaller, 1159-1160); it does not gate permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the path dormant or closed: permit's only guards are the deadline argument, the owner's nonce and the signer check (lines 1054-1061), no stored flag is read, and the supply is above zero at the block.
- Ruled out: an ERC-1271 path for holders with real code: permit calls only ECDSA.recover (line 1060), and neither isValidSignature selector is in the runtime code.
- Ruled out: another signed function: ECDSA.recover is called once in the source, in permit.
- Ruled out: a rated issue: ecrecover is a plain Solidity call that forwards all gas (line 812), and no signature is checked later on behalf of another party.
- Ruled out: this being an unused copy: the earlier deployment 0x2d9579552cd679943cbbc23bddd9467840c98c75 has its own card; this address has the supply (4263665149300207947753 base units at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
