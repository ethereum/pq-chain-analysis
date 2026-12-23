---
id: trinity-23117b14-signed-shortcut-lost
format: 2
title: Token permit stops working once a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless permit stops for a holder with real code; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  name: Trinity
  code: verified
  code_url: https://etherscan.io/address/0x23117b14d93e8b2a4fbeef11cbf20136939c2d34#code
  copies: 2
  family: 2721c7530cd2d71428ddea402dbe4155
  upgradeable: 'no'
  admin: '0x54e9cd9422efa43264bcab2aaf839f089c27b90a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their account to real code.
evidence_level: source
checks:
- id: contract
  source: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  file: 3Trinity_flattened.sol
  lines:
  - 4422
  - 4427
  has: contract Trinity is ERC20, ERC20Burnable, ERC20Pausable, ERC20Permit, Ownable
  says: Trinity is an ERC-20 token with ERC20Permit
  for:
  - what
- id: permit
  source: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  file: 3Trinity_flattened.sol
  lines:
  - 4290
  - 4295
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value);
  says: permit recovers the owner with ECDSA, requires the signer to be the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  file: 3Trinity_flattened.sol
  line: 1046
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  file: 3Trinity_flattened.sol
  lines:
  - 1047
  - 1051
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: an empty answer from ecrecover is returned as an invalid signature
  for:
  - what
- id: revert
  source: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  file: 3Trinity_flattened.sol
  lines:
  - 1067
  - 1077
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts with ECDSAInvalidSignature when no signer comes back
  for:
  - what
- id: approve
  source: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  file: 3Trinity_flattened.sol
  lines:
  - 427
  - 431
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve sets the caller's allowance directly without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed runtime code has the permit function
  for:
  - what
- id: approve-sel
  selector: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  fn: approve(address,uint256)
  says: the deployed runtime code has the approve function
  for:
  - what
- id: no-1271
  bytecode: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
- id: no-1271-legacy
  bytecode: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: code
  code: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  is: contract
  bytes: 8495
  says: the address runs 8,495 bytes of contract code at the block
  for:
  - notes
- id: no-proxy
  storage: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: owner
  call: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  fn: owner()(address)
  is: '0x54e9cd9422efa43264bcab2aaf839f089c27b90a'
  says: the owner at the block is 0x54e9cd9422efa43264bcab2aaf839f089c27b90a
  for:
  - notes
- id: total-supply
  call: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  fn: totalSupply()(uint256)
  is: 50000000000000000000000000
  says: total supply is 50,000,000 3TO
  for:
  - notes
- id: owner-balance
  call: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54e9cd9422efa43264bcab2aaf839f089c27b90a'
  is: 50000000000000000000000000
  says: the owner holds the full 50,000,000 3TO supply
  for:
  - notes
- id: paused
  call: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner-nonce
  call: '0x23117b14d93e8b2a4fbeef11cbf20136939c2d34'
  fn: nonces(address)(uint256)
  args:
  - '0x54e9cd9422efa43264bcab2aaf839f089c27b90a'
  is: 0
  says: the owner's permit nonce is 0 at the block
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
- who: r-23117b14, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Trinity (3TO) at 0x23117b14d93e8b2a4fbeef11cbf20136939c2d34: permit recovers the signer with
    ECDSA/ecrecover and reverts unless the signer equals the named owner (lines 4273-4296); no ERC-1271 path exists.
    approve sets the caller''s own allowance directly (lines 427-431) and pause does not gate approve or permit.
    A holder whose account takes real code loses permit, while an EIP-7702 delegation keeps working and direct approve
    still works. LOW -> INFORMATIONAL PQ-19, liveness. The token is unpaused, owner 0x54e9cd9422efa43264bcab2aaf839f089c27b90a
    holds the full 50,000,000 3TO supply, owner nonce is 0, the contract holds no ETH and is not a proxy with no
    upgrade function. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and reverts unless signer equals owner, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/owner/pause facts match the node."
  claims: "b0ccc646561c01bc58a3986db0ea5a01d6f6210bc2e303aa0478efec396b201f"
related: []
---

## What happens

Trinity is an ERC-20 token whose holders can set an allowance with an EIP-2612 permit signature or by calling approve. Once a holder's account takes real code, permit stops working for that holder; an EIP-7702 delegation still works. Approve stays open, so nothing is locked.

## Evidence

- The [verified source](https://etherscan.io/address/0x23117b14d93e8b2a4fbeef11cbf20136939c2d34#code) recovers the owner with ECDSA in permit, reverts unless the signer equals the owner, and has no contract-signature path.
- In the same source, [approve](https://etherscan.io/address/0x23117b14d93e8b2a4fbeef11cbf20136939c2d34#code) sets the caller's allowance directly with no signature, so that path stays open.

## Reviewer notes

### Mechanism

Trinity inherits OpenZeppelin ERC20 and ERC20Permit (3Trinity_flattened.sol lines 4422-4427). Its only recovery is ECDSA.tryRecover, which calls ecrecover at line 1046 and treats an empty answer as InvalidSignature (lines 1047-1051); ECDSA.recover reverts with ECDSAInvalidSignature on that error (lines 1067-1077). ERC20Permit.permit (lines 4273-4296) checks the deadline, mixes _useNonce(owner) into the EIP-712 digest, calls ECDSA.recover(hash, v, r, s), reverts with ERC2612InvalidSigner unless the signer equals owner, and calls _approve(owner, spender, value). Under EIP-8151 ecrecover returns nothing once owner has real code, so permit reverts for that holder and the nonce increment reverts with it; an EIP-7702 delegation still recovers. ERC20.approve (lines 427-431) sets the same allowance for _msgSender() with no signature, so the direct path stays open. There is no ERC-1271 branch: isValidSignature (0x1626ba7e) and the legacy selector are absent from the runtime code, and permit calls only ECDSA.recover.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 or code-size branch: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit reaches only ECDSA.recover (line 4290).
- Ruled out: No other signature path: ecrecover appears once in the verified source (line 1046), its only caller is permit (line 4290), and no other function in the runtime selectors takes a signature.
- Ruled out: Breaks by itself: the recovery is a plain Solidity call to ecrecover (line 1046) with no fixed gas cap, so permit works on activation day for holders without code; no replay of this contract is listed in the dossier.
- Ruled out: Not a proxy and not upgradeable: the EIP-1967 implementation slot is zero and upgradeTo(address) is absent; the runtime code is 8,495 bytes.
- Ruled out: State at block 26,438,999: owner is 0x54e9cd9422efa43264bcab2aaf839f089c27b90a, totalSupply and balanceOf(owner) are both 50,000,000 3TO, paused is false, and nonces(owner) is 0.
- Ruled out: The row's family lists one other address running this code; this card covers this address alone, with its own state and checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
