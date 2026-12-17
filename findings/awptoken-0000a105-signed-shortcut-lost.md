---
id: awptoken-0000a105-signed-shortcut-lost
format: 2
title: AWP Token holders whose accounts take real code lose permit; approve stays
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  name: AWPToken
  code: verified
  code_url: https://etherscan.io/address/0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing permits once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal the owner, then sets the owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: permit-sel
  selector: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: supply
  call: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  fn: admin()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the admin is the zero address at the block
  for:
  - evidence-2
  - what
- id: renounce
  source: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  file: src/token/AWPToken.sol
  lines:
  - 73
  - 76
  has: admin = address(0);
  says: renounceAdmin sets the admin to the zero address and nothing sets it again
  for:
  - evidence-2
  - what
- id: addminter
  source: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  file: src/token/AWPToken.sol
  lines:
  - 67
  - 69
  has: if (msg.sender != admin) revert NotAdmin();
  says: only the admin can add a minter
  for:
  - evidence-2
- id: initial
  call: '0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1'
  fn: initialMinted()(bool)
  args: []
  is: 'true'
  says: initialMint has already been used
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
- who: r-0000a105, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AWPToken: permit accepts only an ECDSA signature recovering to the owner named in the call, beside
    a direct approve, with no ERC-1271 path: PQ-19, INFORMATIONAL. Dormant at the block: totalSupply 0, admin renounced
    (zero), initial mint done; any minter added before the renounce could still mint up to the cap, which needs
    logs: an open question keeps it a candidate. Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner with no ERC-1271 branch (ERC20Permit.sol:61-66) beside signature-free approve (ERC20.sol:127-131); supply 0, admin 0, initialMinted true read at block"
  claims: "cdeeaa795073ed86c7e9fb08b716c9f7e013d03e4049d97234757ccc9d3502bd"
related: []
---

## What happens

AWP Token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No tokens exist at the block, and the admin has renounced.

## Evidence

- [permit](https://etherscan.io/address/0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1#code) recovers the signer with ECDSA and requires the owner; approve takes no signature.
- In the [contract](https://etherscan.io/address/0x0000a1050acf9dea8af9c2e74f0d7cf43f1000a1#code), total supply is 0 and admin is the zero address, so no new minter can be added.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover, which calls ecrecover (ECDSA line 148), and requires it to equal owner before _approve sets the allowance. No ERC-1271 branch exists. approve (ERC20, lines 127-131) sets the caller's own allowance with no signature, so the same act stays open by a direct call. Under EIP-8151 an owner whose account has real code recovers nothing and permit reverts; an EIP-7702 delegation still recovers. At the block totalSupply is 0 and initialMinted is true, so initialMint cannot run again; the constructor mints nothing. admin is the zero address after renounceAdmin (lines 73-76), so addMinter (lines 67-70) can no longer be called; mint and mintAndCall (lines 81-99) stay open to any address added as a minter before, up to the 10 billion cap. The contract is not a proxy and has no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit lines 57-66).
- Ruled out: a failure under EIP-8151 with nobody migrating: the recovery is a plain ecrecover with no fixed gas, and the dossier lists no replays.
- Ruled out: path closed for good: the supply is 0, but minters added before the admin renounced can still mint, and addMinter emits no event, so the minter set cannot be listed from logs.

### Questions

- Which addresses are minters? addMinter emits no event; the transactions that called addMinter before renounceAdmin would show them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
