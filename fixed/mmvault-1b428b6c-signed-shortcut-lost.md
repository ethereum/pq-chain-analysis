---
id: mmvault-1b428b6c-signed-shortcut-lost
format: 2
title: mCVX vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; a direct
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  name: MMVault
  code: verified
  code_url: https://etherscan.io/address/0x1b428b6c389e25133bf0f466fc5d3e2764f3582b#code
  copies: 2
  family: 707d5a09af9d5dc156e32086d56b54c0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: token-kind
  source: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  file: MMVault.sol
  line: 1096
  has: contract MMVault is ReentrancyGuard, ERC20Permit, IERC3156FlashLender {
  says: the vault is an ERC20Permit token, so its own shares carry EIP-2612 permit
  for:
  - what
- id: permit-fn
  selector: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code contains the EIP-2612 permit function
  for:
  - what
- id: permit-body
  source: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  file: MMVault.sol
  line: 870
  has: function permit(address owner, address spender, uint256 amount, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) public virtual override {
  says: permit takes the owner, spender, amount, deadline and an ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  file: MMVault.sol
  line: 892
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  file: MMVault.sol
  lines:
  - 893
  - 896
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  file: MMVault.sol
  line: 898
  has: _approve(owner, spender, amount);
  says: a matching signature sets the owner's allowance to the spender
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  fn: approve(address,uint256)
  says: the deployed code contains a direct approve function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  file: MMVault.sol
  lines:
  - 544
  - 545
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  fn: symbol()(string)
  is: mCVX
  says: the vault's share token symbol is mCVX
  for:
  - what
- id: supply
  call: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  fn: totalSupply()(uint256)
  is: 90284790369
  says: the vault has shares outstanding at this address
  for:
  - what
- id: no-1271
  bytecode: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  has: 1626ba7e
  absent: true
  says: the code has no final ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x1b428b6c389e25133bf0f466fc5d3e2764f3582b'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
- id: cvx-no-permit
  bytecode: '0x4e3fbd56cd56c3e72c1403e103b45db9da5b9d2b'
  has: d505accf
  absent: true
  says: the underlying CVX token has no permit selector in its code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1b428b6c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MMVault mCVX: ERC20Permit permit recovers the owner with ecrecover (MMVault.sol 870-899) and
    approve sets the allowance directly (544-545); the 7-argument deposit''s CVX permit path is inert because CVX
    has no permit selector. LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses only
    permit. Shares outstanding: 90,284,790,369 base units. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MMVault.sol 870-899 recovers permit with ecrecover and requires equality with the owner, with no ERC-1271 branch; approve (544-545) sets the caller's allowance directly; the mCVX token has shares outstanding; the PQ-19 migration notice holds."
  claims: "1a7390df98744a33c8a94c183cf8e8ba911f8dc124a8f10bfb29599092583fa5"
related: []
---

## What happens

This vault is an ERC-20 token (mCVX) with an EIP-2612 permit that sets an allowance from an ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The holder can still approve by calling approve directly. The vault has shares outstanding.

## Evidence

- [permit](https://etherscan.io/address/0x1b428b6c389e25133bf0f466fc5d3e2764f3582b#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x1b428b6c389e25133bf0f466fc5d3e2764f3582b#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

MMVault is an ERC20Permit token: its permit (MMVault.sol lines 870-899) builds the EIP-712 digest from PERMIT_TYPEHASH, owner, spender, amount, nonces[owner]++, deadline and DOMAIN_SEPARATOR, recovers the signer with ecrecover (line 892), requires signer != address(0) && signer == owner (lines 893-896), and sets the allowance with _approve(owner, spender, amount) (line 898). ERC20.approve (lines 544-545) sets the caller's allowance directly with _approve(_msgSender(), spender, amount). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit reverts for an owner whose account takes real code while approve still works; an EIP-7702 delegation still recovers. The seven-argument deposit (lines 1325-1329) forwards to IERC2612(address(token)).permit for msg.sender; that is the underlying CVX token's permit, and CVX has no permit selector, so this path does not work today. No ERC-1271 selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the code has no final (0x1626ba7e) or legacy (0x20c13b0b) isValidSignature selector, so a contract owner is never asked another way.
- Ruled out: Direct path: approve (lines 544-545) sets the caller's own allowance without any signature, so nothing is locked; this is the signed-shortcut-lost shape.
- Ruled out: Deposit with permit: the seven-argument deposit (lines 1325-1329) calls permit on the underlying CVX token, which has no permit selector in its code, so it is not a working signed path today and not an EIP-8151 loss.
- Ruled out: Activation day: the source calls ecrecover directly (line 892) with no assembly gas cap, and the dossier holds no replays for this address, so no failure with nobody migrating is shown.
- Ruled out: Copies: the row records one other address running this code; this card is about this address alone, whose own totalSupply is 90,284,790,369 base units at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
