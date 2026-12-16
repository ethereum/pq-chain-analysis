---
id: frxbtc-6ca2338a-signed-shortcut-lost
format: 2
title: FrxBTC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  name: FrxBTC
  project: frax-finance
  code: verified
  code_url: https://etherscan.io/address/0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell FrxBTC holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: team
  source: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  file: FrxBTC.sol
  line: 24
  has: /// @author Frax Finance
  says: the verified source names Frax Finance as its author
  for:
  - project
  - what
- id: recover
  source: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  file: ERC20Permit.sol
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  file: ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: permit-fn
  selector: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - notes
- id: supply
  call: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  fn: totalSupply()(uint256)
  is: '0'
  says: no FrxBTC exist at the block
  for:
  - evidence-3
  - what
- id: minter-0
  call: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  fn: minters_array(uint256)(address)
  args:
  - '0'
  reverts: true
  says: 'the minter list is empty: no minter was ever added'
  for:
  - evidence-3
  - what
- id: owner
  call: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  fn: owner()(address)
  is: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  says: the owner, which can add minters
  for:
  - evidence-3
  - what
- id: timelock
  call: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  fn: timelockAddress()(address)
  is: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  says: the timelock is the same account as the owner
  for:
  - notes
- id: owner-code
  code: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  is: contract
  says: the owner is a contract account
  for:
  - evidence-3
  - what
- id: add-minter
  source: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  file: FrxBTC.sol
  lines:
  - 84
  - 89
  has: function addMinter(address minter) public onlyByOwnGov {
  says: the owner or the timelock adds a minter
  for:
  - evidence-3
  - what
- id: gov
  source: '0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95'
  file: FrxBTC.sol
  line: 52
  has: if (msg.sender != owner() && msg.sender != timelockAddress) revert SenderIsNotGov();
  says: only the owner or the timelock passes the governance check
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
- who: r-6ca2338a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. FrxBTC (verified, Frax Finance named in source): dormant, supply 0 and no minter ever added, but
    the owner timelock can add one. Refuter agreed; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only the holder with no ERC-1271 (ERC20Permit.sol:61-66) and approve stays (ERC20.sol:132-136); supply 0, no minter, gov can addMinter (FrxBTC.sol:84-89): dormant"
  claims: "1b4e80e3f6780d7a66ecac297b97b36f884a5a3e92cbcd1928231fa67bde509e"
related: []
---

## What happens

Frax Finance's FrxBTC token sets an allowance by approve, or by permit when ECDSA recovers the holder. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. It is dormant: no FrxBTC exist and no minter was ever added, but its owner can add one.

## Evidence

- [permit](https://etherscan.io/address/0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x6ca2338a21b2fe9dd39040d2fe06aad861f77f95#readContract) has no supply and no minter; its owner, a contract, can add minters.

## Reviewer notes

### Mechanism

FrxBTC (FrxBTC.sol) inherits OpenZeppelin v5 ERC20Permit, ERC20Burnable, Ownable2Step and Frax's Timelock2Step, and overrides neither permit nor approve. permit (ERC20Permit.sol, lines 44-67) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 132-136) sets the caller's own allowance with no signature, so a holder whose account takes real code sets the same allowance by a direct call. Minters (set by the owner or the timelock, FrxBTC.sol lines 84-112) mint, and burn from a holder only within that holder's allowance (minter_burn_from calls burnFrom, which spends the allowance: ERC20Burnable.sol lines 35-38); that allowance can come from approve as well as permit. At block 26,438,999 totalSupply is 0 and minters_array(0) reverts, so no minter was ever added and no FrxBTC exist. owner() and timelockAddress() are the same contract account, which can call addMinter (lines 84-89; the gov check is line 52); the token is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 44-67); the runtime code holds neither isValidSignature selector (selector checks, run in phase 2).
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 142); no fixed gas amount in the verified source.
- Ruled out: a second signed path: the verified source has no other recovery than permit (ERC20Permit.sol line 61); mint, burn by minters and the minter and timelock settings are gated by msg.sender, not by a signature.
- Ruled out: a proxy: no EIP-1967 or other proxy slot and no DELEGATECALL in the code (the tool's reads).
- Ruled out: a path closed for good: supply is 0 and no minter was ever added, but the owner, a contract account, can add a minter, so the token can start.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
