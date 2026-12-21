---
id: pegaballproxy-b8fcabf7-rotate-signer-before-migrating
format: 2
title: PegaBall prize claims stop if the draw wallet's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: claims work until the verifier key''s account takes real code; the admin can
  grant a fresh key first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  name: PegaBallProxy
  project: pegaball
  code: verified
  code_url: https://etherscan.io/address/0x29003dd6b9970ad658314fffb61e42f352c41630#code
  proxy_of: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 8
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the draw wallet's account takes real code, grant the verifier role to a fresh address with grantRole.
evidence_level: source
checks:
- id: recover
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 4060
  has: (address _signer, ECDSA.RecoverError _error,) = ECDSA.tryRecover(msgHash, _claimInfo.signature);
  says: the claim check recovers the signature with OpenZeppelin's ECDSA
  for:
  - evidence-1
  - what
- id: verify
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 4062
  has: bool isVerifier = hasRole(keccak256("VERIFIER_ROLE"), _signer);
  says: the recovered address must hold the verifier role for the claim to pass
  for:
  - evidence-1
  - what
- id: precompile
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 509
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile through Solidity's builtin, with no fixed gas operand
  for:
  - justification
  - what
- id: rolemap
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  lines:
  - 1454
  - 1457
  has: return $._roles[role].hasRole[account];
  says: the role check is a plain lookup of the stored membership
  for:
  - evidence-1
- id: claimsgate
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 4624
  has: function claims(ClaimInfo[] calldata _claimInfo, DateType calldata _date) external nonReentrant isClaimNotLocked
    {
  says: the claim entry is gated only by the claim lock, not by the caller's identity
  for:
  - notes
- id: claimspay
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 4632
  has: '(bool success,) = payable(claimer).call{ value: amountTotal }("");'
  says: a passing claim pays the caller from this contract's ETH
  for:
  - what
  - whose
- id: claimexpiry
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 3932
  has: if(currentTime >= (drawDate + 365 days)) revert TicketIsExpired();
  says: a ticket can be claimed only within 365 days of its draw
  for:
  - notes
- id: lockmodifier
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  lines:
  - 2969
  - 2974
  has: if(currentTime <= $.claimLockPeriod) revert InteractionNotAllowedWhenLocked();
  says: claiming is blocked only while the lock timestamp is in the future
  for:
  - notes
- id: buylockmod
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  lines:
  - 2957
  - 2962
  has: if(currentTime <= $.buyLockPeriod) revert InteractionNotAllowedWhenLocked();
  says: buying is blocked only while the buy-lock timestamp is in the future
  for:
  - notes
- id: grantrole
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 1500
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the verifier role can be granted to a fresh address by whoever holds its admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setwallets
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 3742
  has: function setWallets(address platform) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can also move the platform wallet's roles, the verifier one included, to a new address
  for:
  - notes
- id: initgrant
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  lines:
  - 2752
  - 2753
  has: _grantRole(keccak256("VERIFIER_ROLE"), drawWallet);
  says: initialization granted the verifier role to the draw wallet as well as the platform wallet
  for:
  - notes
- id: buytax
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 4600
  has: $.platformPool += buyTax;
  says: a purchase records only the buy tax to the pools while the full price lands in the balance, so purchases
    push the prize pool back up
  for:
  - notes
- id: receiveline
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 4174
  has: receive() external payable {}
  says: the contract accepts plain ETH transfers, so its balance can grow again
  for:
  - notes
- id: drawprize
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 4651
  has: uint256 _prizePool = prizePool();
  says: draw() reads the prize pool, which underflows at the block, so it cannot record a new draw
  for:
  - notes
- id: teamname
  source: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  file: PegaBallV1Implementation.sol
  line: 4505
  has: the API provided by PegaBall
  says: the verified source names PegaBall as the project
  for:
  - project
- id: proxyname
  source: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  file: PegaBallProxy.sol
  line: 597
  has: contract PegaBallProxy is ERC1967Proxy {
  says: the verified source of this address declares the contract PegaBallProxy
  for:
  - name
- id: no1271
  bytecode: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is nowhere in the 24,562-byte runtime code
  for:
  - what
- id: no1271shl
  bytecode: '0x29003dd6b9970ad658314fffb61e42f352c41630'
  has: '0x0b135d3f'
  absent: true
  says: the shl-encoded form the compiler can produce for that selector is absent too
  for:
  - notes
- id: roleadmin
  call: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the verifier role's admin is the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: walletverifier
  call: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09'
  - '0x45dBBf0C81388F1fD6603872Be907fE7E04DdDC6'
  is: true
  says: the platform wallet holds the verifier role at the block
  for:
  - notes
- id: walletadmin
  call: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x45dBBf0C81388F1fD6603872Be907fE7E04DdDC6'
  is: true
  says: the platform wallet holds the default admin role, so it can grant the verifier role anew
  for:
  - action
  - evidence-3
  - justification
  - what
- id: walletdrawrole
  call: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xef86c39f8ba8cdb1315519475a42dbf3ce56fb6403d6e33b8028559236f1d0f5'
  - '0x45dBBf0C81388F1fD6603872Be907fE7E04DdDC6'
  is: true
  says: the platform wallet holds the draw role, so a live operator can record a new draw
  for:
  - notes
- id: drawwalletverifier
  call: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ce23c3e399818cfee81a7ab0880f714e53d7672b08df0fa62f2843416e1ea09'
  - '0xf6efb8294b504bebe97cae2db6987f33295d1176'
  is: true
  says: the draw wallet holds the verifier role at the block
  for:
  - what
- id: drawwalletcode
  code: '0xf6efb8294b504bebe97cae2db6987f33295d1176'
  is: empty
  says: the draw wallet is an externally owned account, a key that can produce recovering signatures
  for:
  - what
- id: walletcode
  code: '0x45dbbf0c81388f1fd6603872be907fe7e04dddc6'
  is: contract
  bytes: 171
  says: the platform wallet is itself a contract, a Safe proxy, which no plain signature recovers to
  for:
  - notes
- id: safenonce
  call: '0x45dbbf0c81388f1fd6603872be907fe7e04dddc6'
  fn: nonce()(uint256)
  is: 5
  says: the Safe has executed five transactions; it is a working operator
  for:
  - notes
- id: safeversion
  call: '0x45dbbf0c81388f1fd6603872be907fe7e04dddc6'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Safe's version is 1.3.0
  for:
  - notes
- id: drawcount
  storage: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  slot: '0x7016e2633248f863d108ef5372bd8d17605b69dcc639e67e4a43f2ecf3457402'
  is: 12
  says: twelve draws have been recorded; the lottery has run
  for:
  - notes
- id: totalgames
  call: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  fn: totalGames()(uint256)
  is: 40316
  says: 40,316 games have been bought
  for:
  - notes
- id: rewardpool
  storage: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  slot: '0x11c8c3500747212208687d248ead8d1b4ea12bd66d695080a931f4a2e7883402'
  is: 11232000000000000
  says: the recorded unclaimed winnings total 0.011232 ETH
  for:
  - what
  - whose
- id: platformpool
  storage: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  slot: '0x11c8c3500747212208687d248ead8d1b4ea12bd66d695080a931f4a2e7883400'
  is: 2522644800000000000
  says: the recorded platform pool is 2.5226448 ETH
  for:
  - what
- id: claimlock
  storage: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  slot: '0x5e198fdb290fa76a75ef97b18770380f9a9e1e8937370cd15de0a3dc66144001'
  is: 1707369443
  says: the claim lock expired on 2024-02-08, long before this block of 2026-11-18; claiming is unlocked
  for:
  - notes
- id: buylock
  storage: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  slot: '0x5e198fdb290fa76a75ef97b18770380f9a9e1e8937370cd15de0a3dc66144000'
  is: 1707369443
  says: the buy lock expired on 2024-02-08; buying is unlocked
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  is: 4508800000000000
  says: the contract holds 0.0045088 ETH at the block
  for:
  - what
  - whose
- id: prizepool
  call: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  fn: prizePool()(uint256)
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000011'
  says: the prize-pool read underflows at the block (the recorded pools exceed the ETH held)
  for:
  - notes
- id: claimstx
  tx: '0xcfdd8b080491ba0f03f6cdfd3bb31fd90b14774c7eaf41a474186473c130ef2c'
  to: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  ok: true
  says: a real claim call to this contract succeeded on 2024-01-23, so its signature recovered to a verifier role
    holder
  for:
  - evidence-2
  - what
- id: claimstx2
  tx: '0xe7f913f248adca26a2a6b3700960a8d1912ccd91e432cc362d5ad02ec792c68b'
  to: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  ok: true
  says: a second claim call succeeded the same day
  for:
  - what
- id: claimsevent
  logs: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  topic: '0x4e413683ea20bb79ca259dfcaf9a16f3c4807f1b200309737d828569aeeccd0a'
  from: 19069654
  to: 19069654
  has: '0x13f3b8e50f0000'
  says: that claim emitted the payment event for 0.005616 ETH
  for:
  - evidence-2
- id: nogrant1
  logs: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19033243
  to: 19063241
  count: 0
  says: no role was granted to anyone in the first half of the span between initialization and the paid claims
  for:
  - what
- id: nogrant2
  logs: '0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19063242
  to: 19069654
  count: 0
  says: no role was granted to anyone in the second half of the span, up to the block of the paid claims
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b8fcabf7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PegaBall proxy over verified implementation 0x29003dd6: claims pay only against a signature recovering
    to a verifier-role holder, and the signing holder at the block is the draw wallet (a live EOA; the platform
    wallet named in the row''s note holds the role but, being a contract, cannot produce the recovering signature
    — the author corrected this and the refuter confirmed it on chain from the 2024 claim transactions). INFORMATIONAL
    PQ-17 notice, not LOW: if the draw wallet''s account takes real code, claims revert until the admin Safe re-grants
    the role. Dormant (recorded pools exceed the balance and the draw reverts on an arithmetic underflow) but not
    closed (receive accepts ETH, the buy lock has expired); the card states this. No ERC-1271 path in any compiled
    form. Refuter agreed; the signing-holder correction is the only change.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the claim path pays only on a signature recovering to a verifier-role holder, the draw wallet signed the paid 2024 claims, and the admin role can grant the role afresh before that account takes code"
  claims: "3594edb095c9237e434703f48e7f4681577d4733a1f04fe675b759bb0d2b417b"
related: []
---

## What happens

A claim pays only when its signature recovers to a verifier. The draw wallet's key holds the role and signed the paid claims. If that key's account takes real code, its claims revert until the role is regranted; a delegation still recovers. The game is dormant: recorded pools exceed the ETH held.

## Evidence

- [verifyTier](https://etherscan.io/address/0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e#code) pays a claim only when its signature recovers to an address holding the verifier role.
- A [claim of January 2024](https://etherscan.io/tx/0xcfdd8b080491ba0f03f6cdfd3bb31fd90b14774c7eaf41a474186473c130ef2c) paid 0.005616 ETH against such a signature.
- The [code](https://etherscan.io/address/0xb8fcabf7bd88a2489fafbafa5f9a05a0e068cb5e#code) lets the admin role grant the verifier role to a fresh address.

## Reviewer notes

### Mechanism

claims() (4624) is open to any caller, gated only by the expired claim lock (2969-2974). _claims (3923) reverts when the draw is over 365 days past (3932), then calls verifyTier (4056-4066): ECDSA.tryRecover (4060; the all-gas ecrecover builtin at 509) recovers the signature and the recovered address must hold VERIFIER_ROLE (4062). A passing claim pays the caller from this contract's ETH (4632). Under EIP-8151 a recovered account with real code returns nothing, so its claims revert until the role moves; a 7702 delegation still recovers. The role is replaceable: grantRole (1500) is gated by the role's admin. At the block the role is held by the platform Safe (a contract no plain signature recovers to) and by the draw wallet 0xf6efb829...d1176, an EOA granted it at initialization (2752-2753) and still holding it; no role was granted in between (19033243-19069654), so the paid claims' signatures recovered to the draw wallet. The recorded winnings 0.011232 ETH sit on draws of January and February 2024, all over 365 days past, so every claim reverts as expired (3932). The recorded pools exceed the ETH held, so prizePool() underflows and draw() (4651) cannot record a new draw. The path is not closed: the contract accepts ETH again (receive, 4174), purchases add only the buy tax to the pools (4600), and the draw-role holder (the Safe) can record a claimable draw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the claim compares the recovered address with the stored role membership, and no ERC-1271 selector in any compiled form appears in the runtime code.
- Ruled out: a fixed-gas recovery: the recovery is Solidity's ecrecover builtin (line 509), which forwards all gas, so nothing fails on activation day by itself.
- Ruled out: a signature rechecked after reliance: the claim verifies and pays in one transaction.
- Ruled out: the claim path closed for good: the contract accepts ETH again (receive at 4174; the buy lock expired), purchases add only the buy tax to the pools (4600), and the draw-role holder (the Safe) can record a claimable draw.
- Ruled out: the platform Safe as the signing verifier: it is a 171-byte Safe proxy, which no plain ECDSA signature recovers to; the signing key is the draw wallet.
- Ruled out: a sender-gas-limit failure: no fixed gas operand in the recovery and no replay in the dossier; each claimer sets its own gas.
- Ruled out: other copies: the dossier lists none (one address); the card is about this proxy alone.
- Ruled out: the row's note names the platform wallet as the verifier: true as a role holder, but a Safe cannot produce a recovering signature; the draw wallet is the signing holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
