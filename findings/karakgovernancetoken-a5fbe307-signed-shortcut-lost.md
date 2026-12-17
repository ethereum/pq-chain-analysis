---
id: karakgovernancetoken-a5fbe307-signed-shortcut-lost
format: 2
title: KAR holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5fbe307a321367e083ff43d899357677495cd09'
  name: KarakGovernanceToken
  project: karak
  code: verified
  code_url: https://etherscan.io/address/0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0#code
  proxy_of: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: team
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: src/KarakGovernanceToken.sol
  line: 16
  has: security@karak.network
  says: the verified source names Karak's security contact
  for:
  - project
- id: impl-slot
  storage: '0xa5fbe307a321367e083ff43d899357677495cd09'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000087f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  says: the EIP-1967 implementation slot names 0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0
  for:
  - notes
- id: no-1271
  bytecode: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-3
  - what
- id: approve-body
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-fn
  selector: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-2
  - what
- id: bysig-body
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 165
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
- id: bysig-recover
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 183
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-fn
  selector: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - evidence-3
  - what
- id: delegate-body
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 160
  has: address account = _msgSender();
  says: delegate sets the caller's own delegatee without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa-ecrecover
  source: '0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: an empty recovery from ecrecover is treated as an invalid signature
  for:
  - justification
  - what
- id: name
  call: '0xa5fbe307a321367e083ff43d899357677495cd09'
  fn: name()(string)
  is: Karak Token
  says: the token's name is Karak Token
  for:
  - what
- id: symbol
  call: '0xa5fbe307a321367e083ff43d899357677495cd09'
  fn: symbol()(string)
  is: KAR
  says: the token's symbol is KAR
  for:
  - what
- id: supply
  call: '0xa5fbe307a321367e083ff43d899357677495cd09'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-works
  call: '0xa5fbe307a321367e083ff43d899357677495cd09'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd7e100dcfc38702edf544f69f763fa35c221ab3c'
  - '0x000000000000000000000000000000000000beef'
  - '1000'
  - '2000000000'
  - 27
  - '0x8e76899bf3aca244d5c261ab6afb4b5c84916383974316e6d4a8ecb732e9edd6'
  - '0x1ae2e0f83e74b1cd99277b0189b1c09938bdddf3e977b48996ef430e4e36f987'
  is: null
  says: 'a valid permit signature for a fresh key returns without reverting: the signed path is live'
  for:
  - notes
- id: bysig-works
  call: '0xa5fbe307a321367e083ff43d899357677495cd09'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0'
  - '2000000000'
  - 28
  - '0x57a5601285f88b89fb2e6bd9c7102e28bbc25b517560c9fa4e23fa3977d8513f'
  - '0x4c95910c9d2f865d5c75ece1dff5ab037e7bd38c23211e176f50d0cbdd75aa3d'
  is: null
  says: 'a valid delegateBySig signature for a fresh key returns without reverting: the signed path is live'
  for:
  - notes
- id: approve-works
  call: '0xa5fbe307a321367e083ff43d899357677495cd09'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0xd7e100dcfc38702edf544f69f763fa35c221ab3c'
  is: true
  says: a direct approve call from any address returns true without a signature
  for:
  - notes
- id: delegate-works
  call: '0xa5fbe307a321367e083ff43d899357677495cd09'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xd7e100dcfc38702edf544f69f763fa35c221ab3c'
  is: null
  says: a direct delegate call from any address returns without a signature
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
- who: r-a5fbe307, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KAR token proxy: permit recovers with ECDSA (ERC20PermitUpgradeable 66-67) and delegateBySig
    recovers with ECDSA (VotesUpgradeable 176, 183), while approve and delegate act for the caller (ERC20Upgradeable
    155-159; VotesUpgradeable 157-160). No ERC-1271 selector; name Karak Token, symbol KAR, supply 10,000,000,000.
    Re-rated LOW to INFORMATIONAL (PQ-19): only signed shortcuts stop when a holder''s account takes real code;
    direct approve and delegate remain. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: The KAR proxy runs KarakGovernanceToken; permit and delegateBySig recover with ECDSA and compare to the holder, while direct approve and delegate act for the caller; no ERC-1271 selector is present and the token has supply."
  claims: "58845a311096f361a6300c6dcb4c04881b85d29b280e56757059713186c4c6d9"
related: []
---

## What happens

The KAR token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit or delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 49) builds its digest and recovers the signer with ECDSA.recover on line 66; the recovered address must equal the holder (line 67) before the allowance is set. approve (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol, line 155) sets the caller's own allowance. delegateBySig (lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol, line 165) recovers the signer with ECDSA.recover on line 176 and delegates that signer's votes on line 183. delegate (line 157) delegates the caller's own votes. ECDSA.tryRecover (lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol, lines 142-144) treats an empty recovery as an invalid signature, so under EIP-8151 a holder whose account has real code gets a revert from permit and delegateBySig; an account with an EIP-7702 delegation still recovers. Nothing in the code calls the holder's account: neither isValidSignature selector is present.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused address: totalSupply() through the proxy is 10,000,000,000,000,000,000,000,000,000 base units, symbol() is KAR and name() is Karak Token; the EIP-1967 implementation slot names 0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0.
- Ruled out: a signed path closed by state: a valid permit and a valid delegateBySig signature for a fresh key both return without reverting at the block, and direct approve and delegate calls succeed from a fresh address.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls the ecrecover builtin directly (ECDSA.sol line 142) with no gas cap, so no path fails under the change with nobody migrating.
- Ruled out: a different implementation: the EIP-1967 slot names 0x87f2b5d100bb8d00ac8bef35bad5c7c26b3bd2d0, whose verified source is KarakGovernanceToken with ERC20PermitUpgradeable and ERC20VotesUpgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
