---
id: white-ecaba117-signed-shortcut-lost
format: 2
title: WHITE token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost, and only for a holder that moves to real code; approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecaba11748f4614cf977c13e09b9aee6c3825956'
  name: White
  code: verified
  code_url: https://etherscan.io/address/0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133#code
  proxy_of: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  copies: 1
  upgradeable: 'yes'
  admin: '0x287ecebd1223e235b929217fe596c905a11752ae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve rather than permit once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  file: contracts/White.sol
  line: 308
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-compare
  source: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  file: contracts/White.sol
  line: 310
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  file: contracts/White.sol
  line: 314
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve-twin
  source: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  file: contracts/White.sol
  lines:
  - 124
  - 125
  has: function approve(address spender, uint256 amount) public override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the same allowance for the caller by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  file: contracts/White.sol
  lines:
  - 301
  - 306
  has: if (block.timestamp > deadline) {
  says: the only checks before the recovery are the signed deadline and the owner's nonce, both set by the signer
  for:
  - what
- id: ecdsa-lib
  source: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile and asks no contract
  for:
  - what
- id: symbol
  source: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  file: contracts/White.sol
  line: 88
  has: _symbol = "WHITE";
  says: the token is initialized with the symbol WHITE
  for:
  - what
- id: symbol-now
  call: '0xecaba11748f4614cf977c13e09b9aee6c3825956'
  fn: symbol()(string)
  args: []
  is: WHITE
  says: the proxy answers as the WHITE token at the block
  for:
  - what
- id: impl-slot
  storage: '0xecaba11748f4614cf977c13e09b9aee6c3825956'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  says: the proxy's EIP-1967 implementation slot points to White
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature selector, plain or shifted
  for:
  - evidence-1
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
- who: r-ecaba117, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this WHITE token proxy runs White 0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133,
    whose permit checks ECDSA only; approve stays open. Live. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (White.sol 302-314) only checks the signer-set deadline and nonce, then needs ecrecover to equal owner; approve (124-125) sets the same allowance directly; no ERC-1271; impl slot points to White"
  claims: "46c65193a9096165ee6650c602c343afbb75f5fe1b3e7ebc58e14b4fc2105ac7"
related: []
---

## What happens

This WHITE token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer permit; approve still works, and an EIP-7702 delegation keeps permit working. Permit has no pause or flag and is live.

## Evidence

- [permit](https://etherscan.io/address/0x5e54e3f5aa090a6b26ef59698e48912b0eb1e133#code) recovers the signer with ECDSA only and requires the owner; approve sets the same allowance directly.
- [This proxy](https://etherscan.io/address/0xecaba11748f4614cf977c13e09b9aee6c3825956#code) runs that code: its EIP-1967 implementation slot points to it.

## Reviewer notes

### Mechanism

The proxy delegates to White (EIP-1967 slot). permit (White.sol 293-315) checks the deadline (302), uses the owner's nonce (306), recovers the signer with ECDSAUpgradeable.recover (308; ecrecover at ECDSAUpgradeable.sol 139) and reverts unless it equals the named owner (310), then sets the allowance (314). approve (124-127) sets the same allowance for the caller by a direct call. No stored flag, pause, window or cap sits on the permit path; the blacklist applies only in _transfer (154). The owner can upgrade the code through UUPS (_authorizeUpgrade onlyOwner, 223).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit uses ECDSA only (308) and the implementation's bytecode has no isValidSignature selector.
- Ruled out: a stored signer (PQ-17): the recovered address is compared with the owner named in the call (310).
- Ruled out: an unused implementation: this address is the proxy users call; its implementation slot points to White.
- Ruled out: a pause, phase or cap on permit: none in White.sol lines 293-315; the blacklist gates only transfers (154).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
