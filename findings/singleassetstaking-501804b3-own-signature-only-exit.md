---
id: singleassetstaking-501804b3-own-signature-only-exit
format: 2
title: Stake transfers to another account stop if the staker's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the transfer agent sends the transfer call, which needs the staker's ECDSA signature; the staker
  cannot vouch.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  name: SingleAssetStaking
  project: origin-protocol
  code: verified
  code_url: https://etherscan.io/address/0x3675c3521f8a6876c8287e9bb51e056862d1399b#code
  proxy_of: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell stakers to move their stakes with the transfer agent before moving their accounts to real code.
evidence_level: source
checks:
- id: team-proxy
  source: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  file: InitializeGovernedUpgradeabilityProxy.sol
  line: 2
  has: Origin Protocol
  says: the verified proxy source names Origin Protocol
  for:
  - project
- id: team-impl
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/governance/Governable.sol
  line: 9
  has: '@author Origin Protocol Inc'
  says: the verified governance source is authored by Origin Protocol Inc
  for:
  - project
- id: proxy-code
  code: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  is: contract
  bytes: 2480
  says: the proxy has 2,480 bytes of contract code at the block
  for:
  - notes
- id: impl-code
  code: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  is: contract
  bytes: 11421
  says: the implementation has 11,421 bytes of contract code at the block
  for:
  - notes
- id: impl-slot
  storage: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003675c3521f8a6876c8287e9bb51e056862d1399b'
  says: the EIP-1967 implementation slot holds the staking implementation
  for:
  - notes
- id: agent-gate
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  line: 469
  has: require(transferAgent == msg.sender, "must be transfer agent");
  says: transferStakes requires the caller to be the transfer agent
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-sig
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  line: 488
  has: require(ecrecover(hash, v, r, s) == _frmAccount, "Transfer not authed");
  says: the recovered signer must equal the account whose stakes move
  for:
  - action
  - evidence-1
  - justification
  - what
- id: moves-stakes
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  lines:
  - 491
  - 492
  has: userStakes[_dstAccount] = stakes;
  says: transferStakes moves the account's stakes to another account and deletes the old record
  for:
  - evidence-1
  - what
- id: signed-msg
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  lines:
  - 477
  - 487
  has: '"tran",'
  says: the signed message binds this contract, the source account and the destination account
  for:
  - evidence-1
  - what
- id: before-recover
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  lines:
  - 469
  - 488
  has: require(ecrecover(hash, v, r, s) == _frmAccount, "Transfer not authed");
  says: before the recovery, transferStakes only reads its own state and calls no contract
  for:
  - justification
  - what
- id: exit-fn
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  line: 424
  has: function exit() external requireLiquidity {
  says: exit is callable directly by any account, without a check on who calls it
  for:
  - evidence-3
  - what
- id: exit-pay
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  line: 450
  has: stakingToken.safeTransfer(msg.sender, totalWithdraw);
  says: exit pays the caller its ended stakes
  for:
  - evidence-3
  - what
  - whose
- id: set-agent
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  line: 519
  has: function setTransferAgent(address _agent) external onlyGovernor {
  says: the governor can replace the transfer agent
  for:
  - action
  - evidence-3
- id: stake-record
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  line: 165
  has: Stake[] storage stakes = userStakes[staker];
  says: each stake is recorded under the staker's address
  for:
  - evidence-2
  - whose
- id: stake-total
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  line: 190
  has: totalOutstanding = totalOutstanding.add(_totalExpected(newStake));
  says: a new stake adds its amount and expected reward to totalOutstanding
  for:
  - notes
- id: stake-token
  source: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  file: contracts/staking/SingleAssetStaking.sol
  line: 207
  has: stakingToken.safeTransferFrom(staker, address(this), amount);
  says: staking pulls the staking token from the staker into the contract
  for:
  - evidence-2
  - whose
- id: upgrade-src
  source: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  file: InitializeGovernedUpgradeabilityProxy.sol
  line: 423
  has: function upgradeTo(address newImplementation) external onlyGovernor {
  says: the proxy's upgradeTo is callable only by the governor
  for:
  - evidence-3
  - upgradeable
- id: admin-src
  source: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  file: InitializeGovernedUpgradeabilityProxy.sol
  lines:
  - 407
  - 409
  has: function admin() external view returns (address) { return _governor();
  says: the proxy's admin is its governor
  for:
  - notes
- id: transfer-agent
  call: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: transferAgent()(address)
  is: '0x449e0b5564e0d141b3bc3829e74ffa0ea8c08ad5'
  says: the stored transfer agent at the block is 0x449e0b5564e0d141b3bc3829e74ffa0ea8c08ad5
  for:
  - evidence-2
- id: agent-code
  code: '0x449e0b5564e0d141b3bc3829e74ffa0ea8c08ad5'
  is: empty
  says: the transfer agent account has no code, so it can send transactions
  for:
  - evidence-2
- id: agent-nonce
  nonce: '0x449e0b5564e0d141b3bc3829e74ffa0ea8c08ad5'
  is: 3827
  says: the transfer agent had sent 3,827 transactions at the block
  for:
  - evidence-2
- id: governor
  call: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: governor()(address)
  is: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  says: the stored governor at the block is 0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f
  for:
  - admin
  - evidence-3
  - upgradeable
- id: admin-call
  call: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: admin()(address)
  is: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  says: the proxy's admin is the governor
  for:
  - admin
  - evidence-3
  - upgradeable
- id: governor-code
  code: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  is: contract
  bytes: 7535
  says: the governor has contract code at the block
  for:
  - notes
- id: paused
  call: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: paused()(bool)
  is: false
  says: staking is not paused at the block
  for:
  - notes
- id: token
  call: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: stakingToken()(address)
  is: '0x8207c1ffc5b6804f6024322ccf34f29c3541ae26'
  says: the staking token at the block is 0x8207c1ffc5b6804f6024322ccf34f29c3541ae26
  for:
  - notes
- id: token-symbol
  call: '0x8207c1ffc5b6804f6024322ccf34f29c3541ae26'
  fn: symbol()(string)
  is: OGN
  says: the staking token's symbol is OGN
  for:
  - evidence-2
- id: token-name
  call: '0x8207c1ffc5b6804f6024322ccf34f29c3541ae26'
  fn: name()(string)
  is: OriginToken
  says: the staking token's name is OriginToken
  for:
  - notes
- id: held
  call: '0x8207c1ffc5b6804f6024322ccf34f29c3541ae26'
  fn: balanceOf(address)(uint256)
  args:
  - '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  is: '7846318001458973209780604'
  says: the contract holds about 7.85 million OGN
  for:
  - evidence-2
  - whose
- id: outstanding
  call: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: totalOutstanding()(uint256)
  is: '7846318001458973209780602'
  says: totalOutstanding is about 7.85 million OGN
  for:
  - evidence-2
  - whose
- id: sel-upgrade
  selector: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: upgradeTo(address)
  says: the proxy runtime code holds the upgradeTo selector
  for:
  - upgradeable
- id: sel-transfer
  selector: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  fn: transferStakes(address,address,bytes32,bytes32,uint8)
  says: the implementation runtime code holds the transferStakes selector
  for:
  - notes
- id: no-1271
  bytecode: '0x3675c3521f8a6876c8287e9bb51e056862d1399b'
  has: 1626ba7e
  absent: true
  says: the implementation runtime code holds no ERC-1271 selector
  for:
  - notes
- id: non-agent
  call: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: transferStakes(address,address,bytes32,bytes32,uint8)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: must be transfer agent
  says: transferStakes refuses a sender other than the transfer agent
  for:
  - evidence-1
  - what
- id: exit-random
  call: '0x501804b374ef06fa9c427476147ac09f1551b9a0'
  fn: exit()()
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Nothing staked
  says: exit accepts every account and looks only at the caller's own stakes
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code unless its own code vouched; a 7702 delegation
    recovers
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-501804b3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: SingleAssetStaking proxy 0x501804b3 (EIP-1967 proxy of 0x3675c352, verified): transferStakes
    (SingleAssetStaking.sol 469-488) is transfer-agent-only and recovers the staker''s ECDSA signature with ecrecover;
    no ERC-1271 path. PQ-16 migration notice, INFORMATIONAL, impact liveness, unfixed: no-vouch: the staker whose
    signature is required loses the transfer, the transfer agent sends the call and nothing runs the staker''s account
    before the check. exit() (424-451) stays a direct call and pays ended stakes to the caller. The proxy holds
    about 7.85M OGN, upgradeable yes, admin the governor 0x3591...e69f. Refuter agreed with no objection; reader
    reworded three reviewer-note phrases before the refuter answered.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Transfer-agent-only transferStakes recovers the staker's ECDSA with no ERC-1271 path; exit stays direct; no other card for this proxy."
  claims: "dd18971632894356e6da65288d6ac5c6f7b45cd0e4717d2fe6e7e19f64070201"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Transfer-agent-only transferStakes recovers the staker's ECDSA with no ERC-1271 path; exit stays direct; no other card for this proxy."
  claims: "dd18971632894356e6da65288d6ac5c6f7b45cd0e4717d2fe6e7e19f64070201"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The transfer agent sends the call and is paid nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "697b1589304dade7ae5959c475be45dafe2b15a4fae01b083eb9e0922b408b5d"
related: []
---

## What happens

Stake transfers to a new account need the transfer agent and the staker's ECDSA signature. If the staker's account takes real code the signature no longer recovers; only the transfer agent sends the call, so the staker cannot vouch. Exit still pays ended stakes; an EIP-7702 delegation keeps working.

## Evidence

- [transferStakes](https://etherscan.io/address/0x3675c3521f8a6876c8287e9bb51e056862d1399b#code) is callable only by the transfer agent, recovers the staker's signature and requires it to equal the account the stakes come from.
- The [staking contract](https://etherscan.io/address/0x501804b374ef06fa9c427476147ac09f1551b9a0#code) holds about 7.85 million OGN in users' stakes, and its transfer agent is a live account with no code.
- An [exit](https://etherscan.io/address/0x3675c3521f8a6876c8287e9bb51e056862d1399b#code) by the staker itself still pays ended stakes, and the governor can replace the transfer agent or upgrade the proxy.

## Reviewer notes

### Mechanism

SingleAssetStaking runs behind the proxy 0x501804b374ef06fa9c427476147ac09f1551b9a0 (implementation 0x3675c3521f8a6876c8287e9bb51e056862d1399b). transferStakes (SingleAssetStaking.sol 462-494) requires msg.sender == transferAgent (469), hashes the personal-message prefix over "tran", address(this), _frmAccount and _dstAccount (477-487), requires ecrecover(hash, v, r, s) == _frmAccount (488), then moves userStakes[_frmAccount] to _dstAccount and deletes the old record (491-492). Only the transfer agent can send transferStakes, which moves the stakes between the staker's accounts and pays the agent nothing, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. An EIP-7702 delegation still recovers. At the block: transferAgent 0x449e0b5564e0d141b3bc3829e74ffa0ea8c08ad5 is an account with no code (nonce 3,827); paused is false; totalOutstanding and the OGN held are about 7.85 million. The governor 0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f (a contract) can replace the agent (setTransferAgent, 519) and upgrade the proxy (upgradeTo, proxy source 423).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature path; the only signature check is ecrecover in transferStakes (488), and the runtime code holds no ERC-1271 selector.
- Ruled out: A direct call for the same act: exit (424-451) pays ended stakes to msg.sender and cannot move the staking position; transferStakes refuses every other sender (469).
- Ruled out: A stored signer key to rotate: the recovered address is compared with _frmAccount (488), not with transferAgent; the agent is a caller gate the governor can replace (519).
- Ruled out: Fixed gas: ecrecover is the plain precompile call, forwarding the gas left (488).
- Ruled out: A path closed for good: the transfer agent is set to a live account with no code (nonce 3,827), paused does not gate transferStakes, and the governor can replace the agent.
- Ruled out: A signature re-checked later: it is checked and used in the same call; nothing stores it.
- Ruled out: An implementation or copy: this address is the proxy in use; the implementation runs behind it, and the dossier lists no copies.
- Ruled out: Covered by the amended vouch: the transfer agent alone sends the call and nothing runs the staker's code before the recovery; unfixed no-vouch.
- Ruled out: The 2,300-gas clause: the only payout is an ERC-20 transfer from exit (450), not a 2,300-gas ETH push.
- Ruled out: A sender gas limit: the dossier holds no replay or failed transaction for this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's sender ruling of 2026-12-23: the transfer agent sends the call and is paid nothing, so it stays no-vouch.
