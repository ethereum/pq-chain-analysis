---
id: convexlusdv3crvstaker-9650821b-signed-shortcut-lost
format: 2
title: Staking token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9650821b3555fe6318586be997cc0fb163c35976'
  name: ConvexLUSDv3CRVStaker
  code: verified
  code_url: https://etherscan.io/address/0x91ecb2ffcea991b47052429393b6901c0a8a1cfd#code
  proxy_of: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to set allowances with approve, since permit will refuse their
  signatures.
evidence_level: source
checks:
- id: permit-recover
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's first guard is the signature's deadline
  for:
  - what
- id: permit-nonce
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 67
  has: _useNonce(owner)
  says: permit consumes the holder's nonce
  for:
  - what
- id: approve-body
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 320
  - 323
  has: _allowances[owner][spender] = amount;
  says: _approve only requires non-zero owner and spender, then sets the allowance
  for:
  - what
- id: approve-twin
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile that EIP-8151 changes
  for:
  - what
- id: deposit-mint
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: contracts/staker/BorrowStaker.sol
  lines:
  - 101
  - 102
  has: _mint(to, amount);
  says: deposit pulls the underlying token from the caller and mints the staking token to the depositor's chosen
    address
  for:
  - what
- id: withdraw-burn
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: contracts/staker/BorrowStaker.sol
  lines:
  - 130
  - 132
  has: asset().safeTransfer(to, amount);
  says: withdraw burns the staking token and returns the underlying token
  for:
  - what
- id: initializer
  source: '0x91ecb2ffcea991b47052429393b6901c0a8a1cfd'
  file: contracts/staker/BorrowStaker.sol
  line: 53
  has: ) internal initializer {
  says: initialization runs once
  for:
  - what
- id: impl-slot
  storage: '0x9650821b3555fe6318586be997cc0fb163c35976'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000091ecb2ffcea991b47052429393b6901c0a8a1cfd'
  says: the proxy's EIP-1967 implementation slot names the staking token implementation
  for:
  - evidence-2
  - what
- id: init-slot
  storage: '0x9650821b3555fe6318586be997cc0fb163c35976'
  slot: '0x0'
  is: '0x000000000000000000125bc6bef80da563ebf6df6d6913513fa9a7ec89be0001'
  says: the proxy is initialized (low byte 1) with its access-control contract set; its reward checkpoint time is
    still 0
  for:
  - what
- id: supply
  call: '0x9650821b3555fe6318586be997cc0fb163c35976'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the staking token has no supply at the block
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
- who: r-9650821b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this staking token proxy''s permit recovers
    the holder with ECDSA only, beside the direct approve. Live in code; the proxy is set up and has no supply at
    the block. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (draft-ERC20PermitUpgradeable.sol:71-72); approve (ERC20Upgradeable.sol:141-145) sets the same allowance directly; impl slot and supply 0 match"
  claims: "6b5f024b42f9e006601d44fde275ba93f59c1d592dd78682538135ed0fa25a18"
related: []
---

## What happens

This proxy runs a staking token that deposits mint and withdrawals burn. It is set up, with no supply at the block. Its permit is live: it sets an allowance when an ECDSA signature recovers to the holder. Holders with real code lose permit but keep approve; EIP-7702 delegations still work.

## Evidence

- [permit](https://etherscan.io/address/0x91ecb2ffcea991b47052429393b6901c0a8a1cfd#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the same allowance directly.
- The [proxy](https://etherscan.io/address/0x9650821b3555fe6318586be997cc0fb163c35976#readProxyContract)'s EIP-1967 implementation slot names this code.

## Reviewer notes

### Mechanism

The proxy (TransparentUpgradeableProxy, ERC1967) delegates to the staking token implementation. permit (ERC20PermitUpgradeable, lines 56-75) checks the deadline, consumes the holder's nonce, recovers the signer with ECDSAUpgradeable.recover (ecrecover, ECDSAUpgradeable line 171) and requires it to equal owner, then calls _approve. _approve (ERC20Upgradeable 315-326) only requires non-zero owner and spender. approve (141-145) sets the same allowance for the caller. The allowance also lets a spender withdraw the underlying for the holder (BorrowStaker 116-134).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none and the implementation source has no isValidSignature (lines 56-75).
- Ruled out: PQ-16 or PQ-17: the recovered address is compared with the holder named in the call, and approve does the same act directly.
- Ruled out: a pause or cap on permit: permit and _approve have no such guard (lines 56-75, 315-326).
- Ruled out: the implementation as the address in use: it was removed as not in use at its own address; this proxy is the only runner listed for it.
- Ruled out: a fault from an open initializer: slot 0 shows the proxy initialized (initializer, BorrowStaker line 53).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
