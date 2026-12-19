---
id: l1mantletoken-3c3a81e8-signed-shortcut-lost
format: 2
title: MNT holders whose accounts take real code lose permit and signed delegation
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
  address: '0x3c3a81e81dc49a522a592e7622a7e711c06bf354'
  name: L1MantleToken
  project: mantle
  code: verified
  code_url: https://etherscan.io/address/0xcd368c1d80120b0dd92447c87eb570154f8e685c#code
  proxy_of: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0cac2b1a172ac24012621101634dd5abd6399add'
value:
  usd: 529
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: symbol
  call: '0x3c3a81e81dc49a522a592e7622a7e711c06bf354'
  fn: symbol()(string)
  is: MNT
  says: the token's symbol is MNT
  for:
  - what
- id: supply
  call: '0x3c3a81e81dc49a522a592e7622a7e711c06bf354'
  fn: totalSupply()(uint256)
  is: '6219316794889999291248757829'
  says: '6,219,316,794 MNT are outstanding at the block: the token is in use here'
  for:
  - what
- id: impl
  storage: '0x3c3a81e81dc49a522a592e7622a7e711c06bf354'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cd368c1d80120b0dd92447c87eb570154f8e685c'
  says: the proxy runs L1MantleToken at the block
  for:
  - evidence-1
  - evidence-2
  - evidence-3
  - what
- id: permit-sel
  selector: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: bysig-sel
  selector: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: permit-recover
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: approve-direct
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-recover
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 161
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 168
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
- id: delegate-direct
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 146
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa-zero
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 152
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an error, which recover turns into a revert
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: team
  source: '0xcd368c1d80120b0dd92447c87eb570154f8e685c'
  file: L1MantleToken.sol
  line: 12
  has: '@author 0xMantle'
  says: 'the verified source names the team: @author 0xMantle'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c3a81e8, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $529 at this address is stray USDT (511.94) and USDC (1) sent to the token''s own
    address, stuck because L1MantleToken has no function to move other tokens out; it is not users'' money. Leave
    value.whose empty (not established), as the other filed permit-token notices do, instead of ''users''. (the
    card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (MNT proxy of the removed L1MantleToken 0xcd36...685c): permit and delegateBySig
    ECDSA only (no ERC-1271) beside approve and delegate; ~6.22B MNT held by others. INFORMATIONAL PQ-19, liveness.
    Refuter objected only to whose (the $529 is stablecoin stuck at the token address); the reader unset it and
    resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team mantle rests on `team`: L1MantleToken.sol lines 12-12: /// @author 0xMantle"
  claims: "7a50a1045b2c34999a8346c21bc3e93d28e73a08c874ca2e95ed588d5124051d"
related: []
---

## What happens

The Mantle token lets holders of its 6,219,316,794 MNT approve a spender and delegate votes by ECDSA signature (permit, delegateBySig) or by direct approve and delegate calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xcd368c1d80120b0dd92447c87eb570154f8e685c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xcd368c1d80120b0dd92447c87eb570154f8e685c#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0xcd368c1d80120b0dd92447c87eb570154f8e685c#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is a transparent ERC-1967 proxy whose implementation slot holds L1MantleToken at the block; its admin slot holds 0x0cac2b1a172ac24012621101634dd5abd6399add. L1MantleToken overrides neither permit nor the votes functions (it adds mint, setMintCapNumerator and hooks). permit (draft-ERC20PermitUpgradeable 56-75) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (71), requires it to equal the owner named in the call (72) and sets that owner's allowance (74). approve (ERC20Upgradeable 141-145) sets the caller's own allowance with no signature. delegateBySig (ERC20VotesUpgradeable 152-169) recovers the signer (160), checks and uses the signer's nonce and delegates the signer's votes (168). delegate (145-147) delegates the caller's own votes. ECDSAUpgradeable.tryRecover calls the precompile (152) and returns an error on a zero result (153-154), which recover turns into a revert. Under EIP-8151 the recovery returns nothing for an account with real code, so both signed functions revert for it; an EIP-7702 delegation still recovers. Nothing calls the holder's account: neither isValidSignature selector is in the implementation's code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and permit and delegateBySig have no such branch.
- Ruled out: another signed function left out: the source recovers a signature only in permit and delegateBySig; L1MantleToken overrides neither.
- Ruled out: a fixed gas amount on the recovery: ECDSAUpgradeable uses Solidity's plain ecrecover, which sets no fixed gas amount.
- Ruled out: something that breaks with nobody migrating: the dossier lists no replay or traced recovery for this address (a row added in review); no sender-gas-limits lead was given.
- Ruled out: the held value as the exposure: the tool's figure is what the token address itself holds (14,848 MNT among it); holders' own balances make up the 6,219,316,794 MNT supply, and nothing of theirs is locked since approve and delegate stay open.
- Ruled out: the implementation 0xcd368c1d80120b0dd92447c87eb570154f8e685c as its own row: it was removed in review as not used on its own; this proxy is where holders' balances live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
