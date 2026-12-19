---
id: hypervisor-24fe0b13-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; a direct approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24fe0b138d9b10a7f0502e213212ee6648926ecb'
  name: Hypervisor
  label: 'Gamma : Vault  rETH-THETA-WETH-500'
  code: verified
  code_url: https://etherscan.io/address/0x24fe0b138d9b10a7f0502e213212ee6648926ecb#code
  copies: 4
  family: 2b38bc180067c68268689e5ad7adaa01
  upgradeable: 'no'
  admin: '0x448d9c9f89c434b4b96332286928d303f06681a7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to set allowances with approve, not permit, once their accounts run real code.
evidence_level: source
checks:
- id: permit
  source: '0x24fe0b138d9b10a7f0502e213212ee6648926ecb'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  lines:
  - 57
  - 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x24fe0b138d9b10a7f0502e213212ee6648926ecb'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0x24fe0b138d9b10a7f0502e213212ee6648926ecb'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x24fe0b138d9b10a7f0502e213212ee6648926ecb'
  file: contracts/Hypervisor.sol
  line: 157
  has: _mint(to, shares);
  says: deposit mints vault shares to the depositor's chosen address
  for:
  - what
  - whose
- id: supply
  call: '0x24fe0b138d9b10a7f0502e213212ee6648926ecb'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24fe0b13, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gamma Hypervisor (verified): share permit recovers the signer with plain ecrecover, no ERC-1271
    or code-size branch; approve sets the same allowance directly: migration notice, INFORMATIONAL (PQ-19), down
    from the study''s LOW. No shares exist at the block, but the whitelisted depositor can mint new ones, so the
    path is open. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and needs signer == owner (ERC20Permit.sol:57-58) while approve sets the caller's allowance unsigned (ERC20.sol:134-135); totalSupply 0 read"
  claims: "bde58ea9006a9fb9741366202131a3310bf22256b0a925faebc2ebadfd0a8777"
related: []
---

## What happens

This Uniswap V3 liquidity vault issues share tokens that holders can approve by a signed permit or by a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. No shares are outstanding at this date.

## Evidence

- [permit](https://etherscan.io/address/0x24fe0b138d9b10a7f0502e213212ee6648926ecb#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x24fe0b138d9b10a7f0502e213212ee6648926ecb#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

Hypervisor inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 40-62) builds the EIP-712 hash of the owner, spender, value, nonce and deadline, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 67) and requires signer == owner before calling _approve. ERC20.approve (line 134-135) sets the same allowance for msg.sender without a signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits revert; approve still works. Shares are minted to depositors by deposit (Hypervisor.sol line 157); withdraw burns only the caller's own shares and takes no signature. totalSupply is 0 at block 26,438,999, so no holder is affected today, but the whitelisted depositor (whitelistedAddress, line 115) can still deposit and mint shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 40-62) and no isValidSignature appears in the source.
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call that forwards all gas (ECDSA.sol line 67).
- Ruled out: a rechecked signature: a permit is consumed when submitted (nonce incremented, line 60); nobody holds it for a later check.
- Ruled out: the three other addresses with this code are their own rows; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
