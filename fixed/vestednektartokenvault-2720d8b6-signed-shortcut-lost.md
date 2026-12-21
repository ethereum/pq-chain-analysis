---
id: vestednektartokenvault-2720d8b6-signed-shortcut-lost
format: 2
title: veNET holders whose accounts take real code lose delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; delegate still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  name: VestedNektarTokenVault
  code: verified
  code_url: https://etherscan.io/address/0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0d7afe75b00145aca7e14a7c08b481bf20dd410'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell veNET holders that delegateBySig stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: source
checks:
- id: name
  call: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: name()(string)
  is: Vested Nektar Token
  says: the token at this address is named Vested Nektar Token
  for:
  - what
- id: dbs-recover
  source: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and then delegates the signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: dbs-fn
  selector: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - what
- id: delegate-body
  source: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  file: src/VestedNektarTokenVault.sol
  lines:
  - 192
  - 193
  has: _delegate(msg.sender, _delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: delegate(address)
  says: the runtime code has a direct delegate
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: totalSupply()(uint256)
  is: '0'
  says: no veNET exists at the block
  for:
  - what
- id: lastid
  call: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: lastId()(uint256)
  is: '0'
  says: no deposit has ever been created in the vault
  for:
  - what
- id: symbol
  call: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: symbol()(string)
  is: veNET
  says: the token's symbol is veNET
  for:
  - notes
- id: approve-reverts
  call: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  reverts_with: '0x9cbe2357'
  says: approve reverts with NonTransferable
  for:
  - notes
- id: transfer-reverts
  call: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  reverts_with: '0x9cbe2357'
  says: transfer reverts with NonTransferable
  for:
  - notes
- id: transferfrom-reverts
  call: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0'
  reverts_with: '0x9cbe2357'
  says: transferFrom reverts with NonTransferable
  for:
  - notes
- id: approve-body
  source: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  file: src/VestedNektarTokenVault.sol
  lines:
  - 162
  - 164
  has: revert NonTransferable();
  says: approve always reverts NonTransferable
  for:
  - notes
- id: inherits
  source: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  file: src/VestedNektarTokenVault.sol
  line: 22
  has: contract VestedNektarTokenVault is ERC20Votes, ERC165, INETVault, Ownable {
  says: the vault inherits ERC20Votes, not ERC20Permit
  for:
  - notes
- id: no-permit
  selector: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the runtime code has no permit
  for:
  - notes
- id: merkle-claim
  source: '0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb'
  file: src/VestedNektarTokenVault.sol
  line: 287
  has: if (!MerkleProof.verify(_proofs, merkleRoots[_period], node))
  says: the rewards claim is checked with a Merkle proof, not a signature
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
- who: r-2720d8b61, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA.recover/ecrecover (Votes.sol:153, ECDSA.sol:142), no 1271 selector; direct delegate (vault lines 192-193) remains; supply and lastId read 0"
  claims: "8bb438c0f3c11dff088c9ceb59b12cc2d1df4b3bd8caa66a1305ddb62c94d77b"
related: []
---

## What happens

The Vested Nektar Token (veNET) vault lets a holder delegate votes with an ECDSA-signed delegateBySig or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working. The vault has no deposits and no veNET supply.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb#code) recovers the signer with ECDSA and delegates its votes; the code never asks the holder's account.
- [delegate](https://etherscan.io/address/0x2720d8b60551eb13cbb4a7dda00415f0583ef7bb#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (OpenZeppelin Votes.sol, lines 142-160) checks the expiry, recovers the signer of the EIP-712 delegation with ECDSA.recover (line 153), which calls ecrecover (ECDSA.sol line 142), uses the signer's nonce and delegates the signer's votes. VestedNektarTokenVault overrides delegate (lines 192-193) to delegate msg.sender's votes directly. Under EIP-8151 ecrecover returns no address for an account with real code, so ECDSA.recover reverts and that holder's signatures are refused; a delegated EIP-7702 account still recovers. veNET is non-transferable (approve, transfer and transferFrom revert NonTransferable at the block) and the token is ERC20Votes without ERC20Permit (no permit selector in the code). The rewards claim uses a Merkle proof, not a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and Votes.delegateBySig has no such branch.
- Ruled out: a permit path: the vault inherits ERC20Votes and ERC20, not ERC20Permit, and approve reverts NonTransferable (lines 162-164).
- Ruled out: a proxy or another runner of this code: the EIP-1967, EIP-1822, beacon and ZeppelinOS slots are empty per the scaffold, and the study's runs table lists only this address for the code.
- Ruled out: a gas fault: ECDSA.recover calls ecrecover with all remaining gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
