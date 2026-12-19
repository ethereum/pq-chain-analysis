---
id: sexytoken-0f0ece8a-signed-shortcut-lost
format: 2
title: SEXY holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed permit and delegation paths only by moving to real code; approve and delegate
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f0ece8a54c26f258d95f9ee5578110707aecebc'
  name: SEXYToken
  code: verified
  code_url: https://etherscan.io/address/0xf5a7e49b1dd6657c4c995e98c38d88897917798d#code
  proxy_of: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  copies: 5
  family: 82f07cc2b16767864974f35e7c7e7d9b
  upgradeable: 'yes'
  admin: '0xb6abc6f9851426f26d8661dae7f08c5d268fc221'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell SEXY holders whose accounts will take real code to use approve and delegate; permit and delegateBySig
  stop working for them.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x0f0ece8a54c26f258d95f9ee5578110707aecebc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f5a7e49b1dd6657c4c995e98c38d88897917798d'
  says: the proxy delegates to the SEXYToken implementation whose source the checks cite
  for:
  - evidence-1
  - evidence-2
  - evidence-3
- id: permit-sel
  selector: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code exposes permit
  for:
  - what
- id: delegateby-sel
  selector: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code exposes delegateBySig
  for:
  - evidence-2
  - what
- id: approve-sel
  selector: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  fn: approve(address,uint256)
  says: the implementation code exposes approve
  for:
  - evidence-3
- id: delegate-sel
  selector: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  fn: delegate(address)
  says: the implementation code exposes delegate
  for:
  - evidence-3
- id: recover-permit
  source: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  file: ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: if (signer != owner)
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-delegate
  source: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  file: VotesUpgradeable.sol
  lines:
  - 177
  - 184
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  file: ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-body
  source: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  file: VotesUpgradeable.sol
  lines:
  - 158
  - 161
  has: address account = _msgSender();
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecrecover
  source: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered through the ecrecover precompile, with no gas limit in the source
  for:
  - what
- id: no-1271
  selector: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  selector: '0xf5a7e49b1dd6657c4c995e98c38d88897917798d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x0f0ece8a54c26f258d95f9ee5578110707aecebc'
  fn: totalSupply()(uint256)
  is: '2204000020000100000000000'
  says: 2,204,000.02 SEXY tokens are in supply at the block
  for:
  - what
- id: transfers
  call: '0x0f0ece8a54c26f258d95f9ee5578110707aecebc'
  fn: transfersEnabled()(bool)
  is: true
  says: transfers are enabled at the block
  for:
  - what
- id: symbol
  call: '0x0f0ece8a54c26f258d95f9ee5578110707aecebc'
  fn: symbol()(string)
  is: SEXY
  says: the token's symbol is SEXY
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
- who: r-0f0ece8a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: SEXYToken (ERC20PermitUpgradeable + VotesUpgradeable) permit and
    delegateBySig recover with ECDSA (no ERC-1271 path); direct approve and delegate stay open; proxy initialized,
    supply 0, no priced value at block'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the proxy delegates to an implementation whose permit and delegateBySig use ECDSA.recover with no ERC-1271 path, while approve and delegate act for the direct caller; supply and value facts match the node. All 16 checks pass."
  claims: "e189050577891d1a2ba1057b340f8d5d3aafeda4411e68d20aeb817c3888434c"
related: []
---

## What happens

SEXY sets allowances with an ECDSA permit signature and delegates votes with a signed delegation. A holder whose account takes real code loses both signed paths but can still call approve and delegate; an EIP-7702 delegation still recovers. Transfers are enabled and about 2.2 million tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0xf5a7e49b1dd6657c4c995e98c38d88897917798d#code) recovers the signer with ECDSA and requires it to equal the holder named in the call.
- [delegateBySig](https://etherscan.io/address/0xf5a7e49b1dd6657c4c995e98c38d88897917798d#code) recovers the signer with ECDSA and delegates that signer's votes.
- [approve](https://etherscan.io/address/0xf5a7e49b1dd6657c4c995e98c38d88897917798d#code) and [delegate](https://etherscan.io/address/0xf5a7e49b1dd6657c4c995e98c38d88897917798d#code) set the caller's allowance and delegation with no signature.

## Reviewer notes

### Mechanism

SEXYToken runs behind an ERC1967 proxy at this address; the EIP-1967 implementation slot holds 0xf5a7e49b1dd6657c4c995e98c38d88897917798d. permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 64) and reverts unless the signer equals the holder argument (lines 65-67), then sets that holder's allowance (line 69). delegateBySig (VotesUpgradeable.sol, lines 166-185) checks expiry, recovers the signer the same way (lines 177-182), uses the nonce and delegates the signer's votes to delegatee (lines 183-184). ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 148) with no gas limit in the source. Neither signed function asks the holder's account: both isValidSignature selectors are absent from the implementation code. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance and delegate (VotesUpgradeable.sol, lines 158-161) delegates the caller's own votes, both with no signature. Under EIP-8151 a recovery of an account with real code returns no address, so both signed paths revert for that holder; an EIP-7702 delegation still recovers. At block 26,438,999 transfersEnabled is true and totalSupply is 2,204,000.0200001 SEXY (2,204,000,020,000,100,000,000,000 base units).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation code, and permit and delegateBySig have no such branch.
- Ruled out: a failure with nobody migrating: the source passes no gas limit to ecrecover (ECDSA.sol line 148) and the dossier lists no replays of this contract, so no fixed gas amount is in the code.
- Ruled out: another signed function left out of this card: the only ECDSA.recover calls in the source are permit and delegateBySig, plus the library they call.
- Ruled out: an unused implementation: this address is the proxy users call; its implementation slot points to the SEXYToken code, transfers are enabled and a supply exists at the block.
- Ruled out: a signature another party holds and the contract checks later: permit and delegateBySig are checked in the same call that uses them, so this is not a rechecked signature.
- Ruled out: other addresses running the same code are separate rows; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
