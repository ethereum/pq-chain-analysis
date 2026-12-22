---
id: aavetokenv3-7fc66500-signed-shortcut-lost
format: 2
title: AAVE permit and metaDelegate stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only an account that moves to real code loses them, and approve and delegate stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  name: AaveTokenV3
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x5d4aa78b08bc7c530e21bf7447988b1be7991322#code
  proxy_of: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  copies: 1
  upgradeable: 'yes'
  admin: '0x86c3ffee349a7cff7ca88c449717b1b133bfb517'
value:
  usd: 10946
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell AAVE users whose accounts will take real code to call approve and delegate directly; permit and metaDelegate
  stop for them.
evidence_level: source
checks:
- id: impl
  storage: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005d4aa78b08bc7c530e21bf7447988b1be7991322'
  says: the proxy runs the AaveTokenV3 code at 0x5d4aa78b
  for:
  - evidence-3
  - what
- id: impl-today
  storage: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005d4aa78b08bc7c530e21bf7447988b1be7991322'
  at: 26538999
  says: the proxy still runs the same implementation at block 26,538,999
  for:
  - what
- id: name
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: name()(string)
  is: Aave Token
  says: the token's name is Aave Token
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: symbol()(string)
  is: AAVE
  says: the token's symbol is AAVE
  for:
  - what
- id: supply
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: totalSupply()(uint256)
  is: '16000000000000000000000000'
  says: 16,000,000 AAVE are in supply
  for:
  - evidence-3
- id: permit
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseAaveTokenV2.sol
  line: 66
  has: require(owner == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit requires the ECDSA-recovered address to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseAaveTokenV2.sol
  line: 58
  has: require(owner != address(0), 'INVALID_OWNER');
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - justification
  - what
- id: permit-approve
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseAaveTokenV2.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseAaveToken.sol
  lines:
  - 74
  - 76
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: meta-delegate
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseDelegation.sol
  line: 191
  has: require(delegator == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: metaDelegate delegates only when the ECDSA-recovered address is the delegator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: meta-delegate-type
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseDelegation.sol
  line: 168
  has: require(delegator == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: metaDelegateByType delegates only when the ECDSA-recovered address is the delegator
  for:
  - evidence-2
  - what
- id: delegate
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseDelegation.sol
  lines:
  - 93
  - 95
  has: _delegateByType(msg.sender, delegatee, GovernancePowerType.PROPOSITION);
  says: delegate delegates both powers of the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-type
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseDelegation.sol
  line: 89
  has: _delegateByType(msg.sender, delegatee, delegationType);
  says: delegateByType delegates one power of the caller without a signature
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: no-1271
  bytecode: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: approve-call
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address can call approve directly at the block
  for:
  - justification
  - what
- id: approve-call-today
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  at: 26538999
  says: approve still works from a plain address at block 26,538,999
  for:
  - what
- id: delegate-call
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can call delegate directly at the block
  for:
  - justification
  - what
- id: c-permit-approve
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseAaveTokenV2.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's own allowance
  for:
  - whose
- id: c-supply
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: totalSupply()(uint256)
  is: '16000000000000000000000000'
  says: 16,000,000 AAVE are held by its holders
  for:
  - whose
- id: c-self-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  is: '86419782634496820200'
  says: the token contract holds 86.42 AAVE of its own token, sent to it by transfers
  for:
  - whose
- id: c-transfer-to
  source: '0x5d4aa78b08bc7c530e21bf7447988b1be7991322'
  file: src/BaseAaveToken.sol
  line: 118
  has: 'require(to != address(0), ''ERC20: transfer to the zero address'');'
  says: a transfer refuses only the zero address, so users can send AAVE to the token's own address
  for:
  - whose
- id: team
  source: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  file: VersionedInitializable.sol
  line: 16
  has: '@author Aave'
  says: 'the verified source names the team: @author Aave'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fc66500, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says ''whose funds not established''; it should say users. The $10,946 held is
    mainly 86.42 AAVE stray-transferred to the token''s own address (no AaveTokenV3 function moves it out), and
    the notice concerns holders'' own allowances and voting power (permit/metaDelegate act only for the owner/delegator
    named in the call); the stkAAVE card on the same code says users. Back it with checks c-self-aave, c-transfer-to,
    c-permit-approve and c-supply. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Aave Token AAVE, the in-use copy of the removed unused AaveTokenV3 proxy).
    permit and metaDelegate/metaDelegateByType accept only ECDSA from the owner/delegator (no ERC-1271); approve,
    delegate and delegateByType are direct calls. Users (86.42 AAVE stray at the token''s own address; holders''
    own allowances and votes). INFORMATIONAL PQ-19, liveness; matches stakedaavev3-4da27a54. Refuter objected only
    to whose; the reader set it with the refuter''s checks and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team aave rests on `team`: contracts/utils/VersionedInitializable.sol lines 16-16: * @author Aave, inspired by the OpenZeppelin Initializable contract"
  claims: "1dbc0efc7dcc5ebcef6e267cea00d8af39e3ea617497747aaf13da52e2bbde4d"
related: []
---

## What happens

The AAVE token lets an account approve a spender, or delegate its voting and proposition power, by an ECDSA signature that anyone can submit. An account that takes real code loses this signed path; an EIP-7702 delegation keeps it, and approve and delegate keep working.

## Evidence

- [permit](https://etherscan.io/address/0x5d4aa78b08bc7c530e21bf7447988b1be7991322#code) approves only if the ECDSA-recovered address is the owner; approve does the same for the caller.
- [metaDelegate](https://etherscan.io/address/0x5d4aa78b08bc7c530e21bf7447988b1be7991322#code) and metaDelegateByType require the recovered address to be the delegator; delegate needs no signature.
- [Aave Token](https://etherscan.io/address/0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9#code) runs this code, with 16,000,000 AAVE in supply.

## Reviewer notes

### Mechanism

The proxy 0x7fc66500 (EIP-1967 slot -> AaveTokenV3 0x5d4aa78b, admin 0x86c3ffee) runs BaseAaveTokenV2.permit: it requires a non-zero owner (line 58) and an unexpired deadline, builds the EIP-712 digest with the owner's nonce, requires owner == ECDSA.recover(digest, v, r, s) (line 66), then _approve(owner, spender, value) (line 71). BaseDelegation.metaDelegateByType and metaDelegate require delegator == ECDSA.recover (lines 168, 191) and then delegate. OpenZeppelin ECDSA.recover calls the ecrecover precompile with no fixed gas amount (ECDSA.sol line 139) and reverts on the zero address, so under EIP-8151 an owner or delegator whose account has real code gets a revert; an EIP-7702 delegation still recovers. The direct equivalents use msg.sender: BaseAaveToken.approve (lines 74-76), BaseDelegation.delegateByType (line 89) and delegate (lines 93-95). Calls of approve and delegate from a plain address succeed at the block, and approve still does at block 26,538,999 with the same implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit and metaDelegate compare only with ECDSA.recover (lines 66, 168, 191), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards no fixed gas amount; nothing breaks here without an account migrating.
- Ruled out: an unused implementation: this address is the proxy in use, with 16,000,000 AAVE in supply; the implementation 0x5d4aa78b08bc7c530e21bf7447988b1be7991322 is used through this proxy.
- Ruled out: Staked Aave's stakeWithPermit (0x4da27a545c0c5b758a6ba100e3a049001de870f5) calls this permit; its own card (stakedaavev3-4da27a54) says a failed permit is caught there and stake() with a prior approve is the direct path; no conflict.
- Ruled out: conflict with filed cards: stakedaavev3-4da27a54 files the same permit and metaDelegate code (shared aave-token-v3 library) as an INFORMATIONAL notice; this card keeps the same rating and wording.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
