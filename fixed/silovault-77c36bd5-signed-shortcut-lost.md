---
id: silovault-77c36bd5-signed-shortcut-lost
format: 2
title: Vault share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; approve() still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77c36bd53a309830277d0e9262298b360e3fc99b'
  name: SiloVault
  code: verified
  code_url: https://etherscan.io/address/0x77c36bd53a309830277d0e9262298b360e3fc99b#code
  copies: 1
  admin: '0x9180a1f65e85fbfce0d21ee7abee292332ca4858'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to set allowances with approve() instead of permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x77c36bd53a309830277d0e9262298b360e3fc99b'
  file: lib/silo-contracts-v2/gitmodules/openzeppelin-contracts-5/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to be the owner, then approves the spender
  for:
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x77c36bd53a309830277d0e9262298b360e3fc99b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: approve
  source: '0x77c36bd53a309830277d0e9262298b360e3fc99b'
  file: lib/silo-contracts-v2/gitmodules/openzeppelin-contracts-5/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x77c36bd53a309830277d0e9262298b360e3fc99b'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist at the block
  for:
  - what
- id: assets
  call: '0x77c36bd53a309830277d0e9262298b360e3fc99b'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault manages no assets at the block
  for:
  - notes
- id: owner-eoa
  code: '0x9180a1f65e85fbfce0d21ee7abee292332ca4858'
  is: empty
  says: the vault owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x9180a1f65e85fbfce0d21ee7abee292332ca4858'
  is: 25
  says: the owner account has sent 25 transactions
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
- who: r-77c36bd5, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SiloVault, an empty vault: permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter
    agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the vault share's permit is ECDSA-only, approve stays open, and no share exists at the block: PQ-19, INFORMATIONAL."
  claims: "33f8e0d154f293ed8c08fea380ec9e8d8ec7fac267e9870903d6d7e9ad1ce781"
related: []
---

## What happens

This vault's shares support permit: an approval signed with ECDSA that anyone can submit. A holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working, and approve() still works. The vault has issued no shares at this block.

## Evidence

- [permit](https://etherscan.io/address/0x77c36bd53a309830277d0e9262298b360e3fc99b#code) recovers the signer with ECDSA and requires it to equal the share owner.
- [approve](https://etherscan.io/address/0x77c36bd53a309830277d0e9262298b360e3fc99b#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

SiloVault inherits OpenZeppelin 5 ERC20Permit. permit (ERC20Permit.sol, lines 44-67) builds the EIP-712 hash, calls ECDSA.recover (which calls the ecrecover precompile) and reverts unless the recovered address equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. ERC20.approve (lines 132-136) sets the same allowance for msg.sender with no signature, so a holder whose account takes real code keeps the act through a direct call. Under the amended EIP-8151 the holder's account can vouch for its signature in the transaction that uses it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the verified sources have no isValidSignature; permit uses ECDSA.recover only (ERC20Permit.sol line 61).
- Ruled out: another recovery: the only ECDSA.recover call in the verified sources is in permit.
- Ruled out: a gas amount fixed in code: ECDSA.recover uses the ecrecover builtin with all gas, so nothing breaks with nobody migrating.
- Ruled out: a holder at risk today: totalSupply() and totalAssets() are 0 at the block; the asset is WETH and the owner is an account without code with nonce 25.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
