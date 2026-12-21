---
id: eywaerc20token-ff0e3127-signed-shortcut-lost
format: 2
title: EYWA token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  name: EywaERC20Token
  code: verified
  code_url: https://etherscan.io/address/0xff0e3127b5177094593b693c3c8dc55566cc15f7#code
  copies: 2
  family: b9f9ee30d5c0b40cbc3a38f30e0f2d5d
  upgradeable: 'no'
  admin: '0x624e0bd3114e333375f10883b0d7621547939cd5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell EYWA holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: name
  source: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  file: contracts/EywaERC20Token.sol
  line: 11
  has: constructor() ERC20Permit("EYWA") ERC20("EYWA", "EYWA") {
  says: the token's name and symbol are EYWA, and it inherits ERC20Permit
  for:
  - what
- id: recover
  source: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-once
  source: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  file: contracts/EywaERC20Token.sol
  lines:
  - 15
  - 17
  has: 'require(totalSupply() == 0, "EywaERC20Token: mint possible only once");'
  says: the owner can mint 1,000,000,000 tokens to itself only while the supply is zero
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: supply
  call: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'no tokens exist at the block: the owner has not minted'
  for:
  - evidence-3
  - what
- id: owner
  call: '0xff0e3127b5177094593b693c3c8dc55566cc15f7'
  fn: owner()(address)
  is: '0x624e0bd3114e333375f10883b0d7621547939cd5'
  says: the owner, who can call mint while the supply is zero, at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff0e3127, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): EYWA token permit stops working for holders
    whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20Permit.sol:64-65), approve sets the caller's allowance (ERC20.sol:136-140); no 1271 selector; supply 0, owner set"
  claims: "ac3aad650ab96779d875c2e3221c8163655f55e9c5773f82177e01b3a52839cd"
related: []
---

## What happens

The EYWA token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. No tokens exist at the block; the owner can still mint them, once.

## Evidence

- [permit](https://etherscan.io/address/0xff0e3127b5177094593b693c3c8dc55566cc15f7#code) sets the allowance only when ECDSA recovers the holder named in the call, and never asks the holder's account.
- [approve](https://etherscan.io/address/0xff0e3127b5177094593b693c3c8dc55566cc15f7#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xff0e3127b5177094593b693c3c8dc55566cc15f7#readContract) has no supply at the block; its owner can still mint 1,000,000,000 tokens to itself, once.

## Reviewer notes

### Mechanism

EywaERC20Token (contracts/EywaERC20Token.sol, lines 9-19) inherits OpenZeppelin ERC20Permit and Ownable and adds only mint(), which the owner can call once, while totalSupply is zero, to mint 1,000,000,000 tokens to itself. permit (ERC20Permit.sol, lines 49-68) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 139), reverts unless the signer equals the owner argument, and sets that owner's allowance. approve (ERC20.sol, lines 136-140) sets the caller's own allowance with no signature. The only guards on permit are the signature's own deadline and the holder's nonce: no pause, flag or phase, and no owner function touches permit, so permit itself can run at the block. At block 26,438,999 totalSupply is 0: the owner never minted, no tokens exist, and allowances set by permit or approve move nothing. The owner, 0x624e...9cd5, can still mint once, which would put the signed path in use.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 49-68) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 139), no fixed gas amount.
- Ruled out: a second signed path: permit is the only recovery in the source; the token adds only the owner's one-time mint.
- Ruled out: implementation code unused on its own: not a proxy and no initializer; it is a standalone token whose owner can still mint, so the address keeps its card although nothing is minted yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
