---
id: morphotokenethereum-58d97b57-signed-shortcut-lost
format: 2
title: MORPHO holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  name: MorphoTokenEthereum
  project: morpho
  code: verified
  code_url: https://etherscan.io/address/0x4364fd2371b6318159366abfa51f190df5c24852#code
  proxy_of: '0x4364fd2371b6318159366abfa51f190df5c24852'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcba28b38103307ec8da98377fff9816c164f9afa'
value:
  usd: 561
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateWithSig stop once their account takes real code; direct approve and
  delegate keep working.
evidence_level: source
checks:
- id: symbol
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: symbol()(string)
  is: MORPHO
  says: the token's symbol is MORPHO
  for:
  - what
- id: supply
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: totalSupply()(uint256)
  is: '999999999801032726017310661'
  says: '999,999,999 MORPHO are outstanding at the block: the token is in use here'
  for:
  - what
- id: impl
  call: '0x58d97b57bb95320f9a05dc918aef65434969c2b2'
  fn: getImplementation()(address)
  is: '0x4364fd2371b6318159366abfa51f190df5c24852'
  says: the proxy runs MorphoTokenEthereum at the block
  for:
  - evidence-1
  - evidence-2
  - evidence-3
  - what
- id: permit-sel
  selector: '0x4364fd2371b6318159366abfa51f190df5c24852'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: bysig-sel
  selector: '0x4364fd2371b6318159366abfa51f190df5c24852'
  fn: delegateWithSig((address,uint256,uint256),(uint8,bytes32,bytes32))
  says: the code has delegateWithSig
  for:
  - what
- id: permit-recover
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: approve-direct
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 152
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-recover
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: src/DelegationToken.sol
  lines:
  - 108
  - 116
  has: address delegator = ECDSA.recover(
  says: delegateWithSig recovers the delegator with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: src/DelegationToken.sol
  line: 121
  has: _delegate(delegator, delegation.delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
- id: delegate-direct
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: src/DelegationToken.sol
  lines:
  - 100
  - 102
  has: _delegate(delegator, newDelegatee);
  says: delegate delegates the caller's own balance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa-zero
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when the recovery returns no address
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x4364fd2371b6318159366abfa51f190df5c24852'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4364fd2371b6318159366abfa51f190df5c24852'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: team
  source: '0x4364fd2371b6318159366abfa51f190df5c24852'
  file: MorphoTokenEthereum.sol
  line: 7
  has: '@author Morpho Association'
  says: 'the verified source names the team: @author Morpho Association'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-58d97b57, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $561 held is 490.50 USDC and 70.39 USDT stranded at the token''s own address (no rescue
    function; only an owner upgrade could move them). It is not users'' money and permit/delegateWithSig do not
    govern it. Set whose to null (as the other filed PQ-19 token cards do) so the header does not show ''$561, users''
    funds''; if whose is kept, it describes the holders'' MORPHO, which needs basis market-cap, and MORPHO is not
    a priced token. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (MORPHO proxy of the removed MorphoTokenEthereum 0x4364...4852): permit
    and delegateWithSig ECDSA only (no ERC-1271) beside approve and delegate; ~1B MORPHO held by others. INFORMATIONAL
    PQ-19, liveness. Refuter objected only to whose (the $561 is USDC/USDT stuck at the token address); the reader
    unset it and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team morpho rests on `team`: src/MorphoTokenEthereum.sol lines 7-7: /// @author Morpho Association"
  claims: "047627896d0ee899fd9b804c34d0b481f4efdd5bcc9fac5c7059d838a8eeb96b"
related: []
---

## What happens

The MORPHO token lets holders of its 999,999,999 MORPHO approve a spender and delegate votes by ECDSA signature (permit, delegateWithSig) or by direct approve and delegate calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4364fd2371b6318159366abfa51f190df5c24852#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateWithSig](https://etherscan.io/address/0x4364fd2371b6318159366abfa51f190df5c24852#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0x4364fd2371b6318159366abfa51f190df5c24852#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation at the block is MorphoTokenEthereum (getImplementation). permit (ERC20PermitUpgradeable 49-72) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (66), reverts unless it equals the owner named in the call (67-69) and sets that owner's allowance (71). approve (ERC20Upgradeable 150-152) sets the caller's own allowance with no signature. delegateWithSig (DelegationToken 108-122) recovers the delegator with ECDSA.recover (111), checks and bumps that signer's delegation nonce, and delegates the signer's balance (121). delegate (100-103) delegates the caller's own balance. ECDSA.recover calls the precompile (ECDSA 148) and reverts on a zero result (173). Under EIP-8151 the recovery returns nothing for an account with real code, so both signed functions revert for it; an EIP-7702 delegation still recovers. Nothing calls the holder's account: neither isValidSignature selector is in the implementation's code. The owner can upgrade the implementation (UUPS, onlyOwner); owner() is 0xcba28b38103307ec8da98377fff9816c164f9afa.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and permit and delegateWithSig have no such branch.
- Ruled out: another signed function left out: the source recovers a signature only in permit and delegateWithSig.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses Solidity's plain ecrecover, which sets no fixed gas amount.
- Ruled out: something that breaks with nobody migrating: the dossier lists no replay or traced recovery for this address (a row added in review); no sender-gas-limits lead was given.
- Ruled out: the held value as the exposure: the tool's figure is what the token address itself holds (1,666 MORPHO among it); holders' own balances make up the 999,999,999 MORPHO supply, and nothing of theirs is locked since approve and delegate stay open.
- Ruled out: the implementation 0x4364fd2371b6318159366abfa51f190df5c24852 as its own row: it was removed in review as not used on its own; this proxy is where holders' balances live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
