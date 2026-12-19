---
id: synbocoin-9f789177-signed-shortcut-lost
format: 2
title: SynboCoin permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  name: SynboCoin
  code: verified
  code_url: https://etherscan.io/address/0x9f789177bcb66b4b5f98a603c6b90a320df224d6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 822
impact: liveness
action: Tell holders who move their accounts to real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-body
  source: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  file: SynboCoin.sol
  line: 4760
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  file: SynboCoin.sol
  line: 4777
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  file: SynboCoin.sol
  lines:
  - 4778
  - 4779
  has: if (signer != owner)
  says: the recovered address must be the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  file: SynboCoin.sol
  line: 4782
  has: _approve(owner, spender, value);
  says: permit sets the holder's own allowance
  for:
  - what
  - whose
- id: ecrecover
  source: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  file: SynboCoin.sol
  line: 947
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  file: SynboCoin.sol
  lines:
  - 433
  - 435
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-override
  source: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  file: SynboCoin.sol
  line: 5605
  has: contract SynboCoin is ERC20, ERC20Permit, ERC20Burnable, BaseControlNonUpgradeable
  says: SynboCoin inherits permit and approve from OpenZeppelin
  for:
  - notes
- id: not-paused
  call: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: no-proxy
  storage: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: permit-sel
  selector: '0x9f789177bcb66b4b5f98a603c6b90a320df224d6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f789177, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SynboCoin (about 34M SYNBO supply): permit, inherited from OpenZeppelin 5.6.1, accepts only an
    ECDSA signature from the holder, no ERC-1271 path, and approve stays open by direct call. A holder that takes
    real code loses only permit: INFORMATIONAL PQ-19 (re-rated from LOW). Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and match (SynboCoin.sol:4777-4779) are ECDSA-only with no ERC-1271; approve-body (433-435) keeps a direct approve, the PQ-19 shape"
  claims: "92b25d23bf8a38900ced1777033274f880f056e47ffd2d55079df29cb8c99430"
related: []
---

## What happens

The SynboCoin token lets a holder approve a spender by signing a permit, checked with ECDSA against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x9f789177bcb66b4b5f98a603c6b90a320df224d6#code) recovers the signer with ECDSA and reverts unless it is the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x9f789177bcb66b4b5f98a603c6b90a320df224d6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

SynboCoin inherits OpenZeppelin 5.6.1 ERC20, ERC20Permit, ERC20Burnable and a BaseControlNonUpgradeable (AccessControl, Pausable). It overrides neither permit nor approve (contract body lines 5605-5639). ERC20Permit.permit (lines 4760-4783) checks the deadline, hashes the EIP-712 struct with the owner's nonce, calls ECDSA.recover (tryRecover calls ecrecover with all gas, line 947) and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then calls _approve(owner, spender, value). ERC20.approve (lines 433-437) sets the allowance of msg.sender. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve still works. Nothing is locked: transfers and approve take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4760-4783).
- Ruled out: an override of permit or approve in SynboCoin: the contract body (lines 5605-5639) defines only the constructor, MINTER_ROLE, PARAM_CAP and mint.
- Ruled out: a pause guard on the signed path: permit and transfers carry no whenNotPaused modifier, and paused() is false at the block.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty at the block and the code has no upgrade function.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all gas; the dossier lists no replay that fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
