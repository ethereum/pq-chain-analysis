---
id: stakingtoken-7c13bc62-signed-shortcut-lost
format: 2
title: Staked FLX holders with real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and delegations stop for holders whose accounts take real code; direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  name: StakingToken
  code: verified
  code_url: https://etherscan.io/address/0x7c13bc62e279a7c95aaf16b3c15922f19fcac214#code
  copies: 2
  family: 2c6b878735c51b012496da2c1e1bfe98
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and delegate by direct call, not permit or delegateBySig, for any holder account that takes real
  code.
evidence_level: source
checks:
- id: name
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: src/contracts/tokens/StakingToken.sol
  line: 27
  has: contract StakingToken is ERC20, ERC20Permit, ERC20Votes
  says: the verified contract is StakingToken
  for:
  - name
- id: ecrecover
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-signer
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 62
  has: if (signer != owner) {
  says: permit requires the recovered signer to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: permit approves a spender over the owner's own tokens
  for:
  - evidence-1
  - whose
- id: dbs-recover
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: dbs-delegate
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 160
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
- id: approve
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines:
  - 134
  - 136
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  has: 0b135d3f
  absent: true
  says: the other form of the ERC-1271 selector is not in the code either
  for:
  - what
- id: transfers-off
  call: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  fn: transfersEnabled()(bool)
  is: false
  says: transfers are switched off at the block
  for:
  - what
- id: transfers-gate
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: src/contracts/tokens/StakingToken.sol
  line: 91
  has: '!transfersEnabled'
  says: transfers between holders revert while transfersEnabled is false
  for:
  - what
- id: setter
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: src/contracts/tokens/StakingToken.sol
  lines:
  - 120
  - 121
  has: transfersEnabled = _data.toBool();
  says: modifyParameters can set transfersEnabled
  for:
  - what
- id: setter-auth
  source: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  file: src/contracts/utils/Modifiable.sol
  line: 22
  has: function modifyParameters(bytes32 _param, bytes memory _data) external isAuthorized
  says: only an authorized account can call modifyParameters
  for:
  - what
- id: auth
  call: '0x7c13bc62e279a7c95aaf16b3c15922f19fcac214'
  fn: authorizedAccounts(address)(bool)
  args:
  - '0x328cace41eadf6df6e693b8e4810bf97aac4f5ee'
  is: true
  says: an account is authorized at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c13bc62, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Staked FLX (StakingToken): permit and delegateBySig check only ECDSA, while approve and delegate
    work by direct call. PQ-19, INFORMATIONAL. Transfers are off at the block; a live authorized account can switch
    them on. Correction by the reader: the first draft judged from bytecode because the source was verified on Blockscout
    (2026-11-21) after the dossier was built; the first refuter objected to the name and code fields, I refreshed
    the dossier''s source and a fresh author rewrote the card from source lines (feedback.md). The second refuter
    agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:61-66) and delegateBySig (Votes.sol:153-160) need ECDSA from the holder; approve and delegate do the same by direct call; no ERC-1271 in source or code"
  claims: "91f0c0692129c7f53cd4d296593d10722abf2882e61526bbf154a2b6442e9856"
related: []
---

## What happens

This staked token lets a holder approve a spender or delegate votes by an ECDSA signature, or by a direct call. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working. Transfers are switched off at the block; an authorized account can switch them on.

## Evidence

- [permit](https://eth.blockscout.com/address/0x7c13bc62e279a7c95aaf16b3c15922f19fcac214?tab=contract) recovers the signer with ECDSA and requires it to be the owner before approving.
- [delegateBySig](https://eth.blockscout.com/address/0x7c13bc62e279a7c95aaf16b3c15922f19fcac214?tab=contract) delegates the votes of the recovered signer; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol 44-67) builds the EIP-712 hash, calls ECDSA.recover, which calls ecrecover with all gas (ECDSA.sol 142), reverts unless the signer equals owner (61-62), then approves (66). delegateBySig (Votes.sol 142-161) recovers the signer the same way and delegates its votes (160). approve (ERC20.sol 132-135) and delegate (Votes.sol 134-137) do the same acts for msg.sender without a signature. Neither ERC-1271 selector (0x1626ba7e, 0x0b135d3f) is in the runtime code, so a holder with real code has no signed path. StakingToken._update (91) blocks transfers while transfersEnabled is false; modifyParameters (Modifiable.sol 22, isAuthorized) sets it (StakingToken.sol 120-121). At the block transfersEnabled is false and 0x328c...f5ee (an account without code) is authorized, beside the staking manager 0xf4ad...34af8.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: ECDSA.sol line 142 calls ecrecover as a plain Solidity call, which forwards all gas.
- Ruled out: a rechecked signature held by another party: permit and delegateBySig act at once on the signer's own approval or votes; nothing is checked later.
- Ruled out: a closed path: permit and delegateBySig do not depend on transfersEnabled; only transfers do.
- Ruled out: the other address running this code is its own row, and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
