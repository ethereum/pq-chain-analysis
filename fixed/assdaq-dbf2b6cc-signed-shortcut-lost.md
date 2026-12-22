---
id: assdaq-dbf2b6cc-signed-shortcut-lost
format: 2
title: ASSDAQ holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: approve and delegate stay open by direct call, and nothing is
  locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  name: ASSDAQ
  code: verified
  code_url: https://etherscan.io/address/0xdbf2b6cc13deb203b52bff5777d7541e6342ee31#code
  copies: 2
  family: 583dd42925f88e28b290db7524621f52
  admin: '0x5682d9ad746eb4991effda9245b2893213520054'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly instead of signing permits.
evidence_level: source
checks:
- id: permit-recover
  source: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 53
  - 57
  has: if (block.timestamp > deadline) {
  says: permit's only guards before the recovery are the signer's deadline and nonce
  for:
  - what
- id: permit-approve
  source: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: a permit approves spending of the signing holder's own tokens
  for:
  - whose
- id: deleg-recover
  source: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 153
  - 160
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that holder's own votes
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: approve
  source: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 135
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 134
  - 137
  has: address account = _msgSender();
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - justification
  - what
- id: sel-permit
  selector: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: sel-dbs
  selector: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - what
- id: sel-approve
  selector: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - action
  - justification
  - what
- id: sel-delegate
  selector: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  fn: delegate(address)
  says: the deployed code has delegate
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xdbf2b6cc13deb203b52bff5777d7541e6342ee31'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no ASSDAQ tokens exist at the block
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
- who: r-dbf2b6cc, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ASSDAQ: permit and delegateBySig check ECDSA only, guarded only by deadline and nonce, with no ERC-1271
    path and no pause; approve and delegate still work directly. Confirmed INFORMATIONAL PQ-19, live: supply is
    0 but the minter, an unpaused Wormhole NTT manager, can mint. whose users: a permit approves the signer''s own
    tokens. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:61-66) and delegateBySig (Votes.sol:153-160) use ecrecover-only ECDSA; approve and delegate act for msg.sender; ASSDAQ.sol adds no guard; supply 0 read"
  claims: "a27c63a58b5f4fbe0804de8361e981ce059e9828a9d5e3d3b496d67abebe8de9"
related: []
---

## What happens

ASSDAQ lets a holder approve a spender or delegate votes by an ECDSA signature, open with no pause, or by calling approve or delegate. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation still signs. No tokens exist at the block: its supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0xdbf2b6cc13deb203b52bff5777d7541e6342ee31#code) recovers the signer with ECDSA and requires it to be the owner named in the call.
- [delegateBySig](https://etherscan.io/address/0xdbf2b6cc13deb203b52bff5777d7541e6342ee31#code) delegates the votes of whoever the ECDSA signature recovers.
- The [token page](https://etherscan.io/token/0xdbf2b6cc13deb203b52bff5777d7541e6342ee31) shows a total supply of zero.

## Reviewer notes

### Mechanism

ERC20Permit.permit (lines 53-66) checks the deadline, recovers the signer with ECDSA.recover over the EIP-712 hash with the owner's nonce, requires it to equal owner, then calls _approve(owner, spender, value). Votes.delegateBySig (lines 150-160) checks the expiry, recovers the signer, consumes its nonce and delegates the signer's votes. ECDSA.recover calls ecrecover only; there is no ERC-1271 branch. The direct equivalents are ERC20.approve (lines 132-135) and Votes.delegate (lines 134-137), which act for msg.sender. ASSDAQ.sol adds only a minter role (mint by minter, setMinter by owner); no pause or other guard sits on either signed path. At the block totalSupply is 0; minter() is a contract and owner() an EOA with an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: ECDSA.recover only calls ecrecover (ECDSA.sol line 142); no isValidSignature call in permit or delegateBySig.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the verified source has no upgrade function.
- Ruled out: a pause or cap on the signed paths: ASSDAQ.sol (lines 16-76) adds none; permit checks only the deadline and nonce.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and no other party holds a signature that is checked later; nothing is locked since approve and delegate are direct.
- Ruled out: holdings: not claimed on the card; ETH balance and own-token balance read 0 and Etherscan lists no token transfers to it (a lead only).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
