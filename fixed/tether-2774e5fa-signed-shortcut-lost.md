---
id: tether-2774e5fa-signed-shortcut-lost
format: 2
title: TETHER token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses signed permits but keeps approve, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  name: TETHER
  code: verified
  code_url: https://etherscan.io/address/0x2774e5fad6477e608a5bf45689519b6d7dff586c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0226b2d1bcd3f79c8698300142968ad1563f6d2a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct call once their accounts take real code; permit signatures
  stop working.
evidence_level: source
checks:
- id: name
  source: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  file: TETHER
  line: 15
  has: ERC20("TETHER", "USDT")
  says: the verified source names the token TETHER with symbol USDT
  for:
  - what
- id: permit-recover
  source: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 63
  has: if (signer != owner)
  says: permit reverts unless the recovered signer is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks an account through ERC-1271
  for:
  - what
- id: permit-sel
  selector: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: no-proxy
  storage: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: supply
  call: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: ten billion tokens of 18 decimals are in circulation at the block
  for:
  - notes
- id: owner-eoa
  code: '0x0226b2d1bcd3f79c8698300142968ad1563f6d2a'
  is: empty
  says: the owner and token bridge is an account without code
  for:
  - notes
- id: bridge
  call: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  fn: TOKEN_BRIDGE()(address)
  is: '0x0226b2d1bcd3f79c8698300142968ad1563f6d2a'
  says: the token bridge is 0x0226b2d1
  for:
  - notes
- id: owner
  call: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  fn: owner()(address)
  is: '0x0226b2d1bcd3f79c8698300142968ad1563f6d2a'
  says: the owner is the same address as the token bridge
  for:
  - notes
- id: owner-mint
  source: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  file: TETHER
  lines:
  - 30
  - 31
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint without a signature
  for:
  - notes
- id: bridge-check
  source: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  file: TETHER
  lines:
  - 26
  - 27
  has: if (caller != TOKEN_BRIDGE) revert Unauthorized();
  says: bridge functions are open only to TOKEN_BRIDGE
  for:
  - notes
- id: bridge-mint
  source: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  file: '@openzeppelin/community-contracts/contracts/token/ERC20/extensions/ERC20Bridgeable.sol'
  line: 31
  has: function crosschainMint(address to, uint256 value) public virtual override onlyTokenBridge {
  says: the bridge can mint
  for:
  - notes
- id: bridge-burn
  source: '0x2774e5fad6477e608a5bf45689519b6d7dff586c'
  file: '@openzeppelin/community-contracts/contracts/token/ERC20/extensions/ERC20Bridgeable.sol'
  line: 39
  has: function crosschainBurn(address from, uint256 value) public virtual override onlyTokenBridge {
  says: the bridge can burn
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
- who: r-2774e5fa1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (ERC20Permit.sol:61-63), approve needs no signature (ERC20.sol:127-129), no 1626ba7e in code"
  claims: "750e59e57dee327d51d01370d44c9f2a6548ab49a5bca3ac2483724dbd94444f"
related: []
---

## What happens

This token, named TETHER with symbol USDT, lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. Once a holder's account takes real code, its permits stop counting while approve keeps working; an EIP-7702 delegation keeps permits working.

## Evidence

- [permit](https://etherscan.io/address/0x2774e5fad6477e608a5bf45689519b6d7dff586c#code) recovers the signer with ECDSA and requires it to be the holder; approve takes no signature.

## Reviewer notes

### Mechanism

The token is OpenZeppelin ERC20 with ERC20Permit, ERC20Bridgeable and Ownable. permit (ERC20Permit.sol lines 44-67) checks the deadline, uses the holder's nonce, recovers the signer with ECDSA.recover (line 61) and reverts unless it equals the holder (lines 62-63), then sets the allowance. There is no ERC-1271 path, so under EIP-8151 a holder whose account has real code recovers nothing and its permits revert. approve (ERC20.sol lines 127-131) sets the same allowance for the caller with no signature. The supply at the block is 10 billion tokens (18 decimals). The owner, also the token bridge, is an account without code; it can mint, and the bridge can mint and burn, none of which uses a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no 0x1626ba7e selector and permit calls only ECDSA.recover (lines 61-63).
- Ruled out: a proxy or other runners of this code: the EIP-1967 implementation slot is empty and the study's copies and runs tables list no other address with this code.
- Ruled out: a rated issue: permit is checked in the same call that uses it, and the recovery forwards all gas (no fixed gas amount).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
