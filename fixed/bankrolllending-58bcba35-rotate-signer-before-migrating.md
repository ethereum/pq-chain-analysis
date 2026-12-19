---
id: bankrolllending-58bcba35-rotate-signer-before-migrating
format: 2
title: Deposit signatures rely on an authorized signer account
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: the recovered address must be authorized at the casino; one authorized account
  has no code yet.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  name: BankrollLending
  code: verified
  code_url: https://etherscan.io/address/0x58bcba35086251a1a0d357837a3b2f7479590983#code
  copies: 2
  family: 0b7632ce7883a83a818cace2108dd0d2
  upgradeable: 'no'
  admin: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: decl
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: contract BankrollLending is Owned, SafeMath {
  says: the verified source declares the contract BankrollLending
  line: 62
  for:
  - name
- id: dep-head
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: function deposit(uint _value, StakingRank _rank, uint _allowedMax, uint8 v, bytes32 r, bytes32 s) public
    depositPhase onlyActive
  says: the header of deposit, which takes v, r and s
  line: 279
  for:
  - what
- id: dep-req
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: require(verifySignature(msg.sender, _allowedMax, _rank, v, r, s));
  says: deposit requires verifySignature to pass
  line: 280
  for:
  - what
- id: vs-body
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: ecrecover(
  says: the whole body of verifySignature, which recovers an address with ecrecover
  lines:
  - 542
  - 545
  for:
  - evidence-1
  - justification
  - what
- id: vs-cmp
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: return casino.authorized(signer);
  says: the recovered address is passed to casino.authorized
  line: 544
  for:
  - evidence-1
  - justification
  - what
- id: twin
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: function depositFor(address _address, uint _value, StakingRank _rank, uint _allowedMax) public depositPhase
    onlyActive onlyAuthorized {
  says: the header of depositFor, which needs no signature
  line: 287
  for:
  - notes
- id: auth-mod
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: require(casino.authorized(msg.sender)
  says: onlyAuthorized asks casino.authorized about the caller
  lines:
  - 548
  - 551
  for:
  - notes
- id: phase-mod
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: require(phase == StakingPhases.deposit
  says: depositPhase requires the deposit phase
  lines:
  - 553
  - 556
  for:
  - what
- id: active-mod
  source: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  file: BankrollLending.sol
  has: require(paused == false
  says: onlyActive requires paused to be false
  lines:
  - 563
  - 566
  for:
  - what
- id: casino
  call: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  fn: casino()(address)
  is: '0x764280456ae178591e037e36b01f69a52d9327a7'
  says: the casino address the contract asks
  for:
  - what
- id: phase
  call: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  fn: phase()(uint8)
  is: '0'
  says: phase reads 0
  for:
  - what
- id: paused
  call: '0x58bcba35086251a1a0d357837a3b2f7479590983'
  fn: paused()(bool)
  is: 'false'
  says: paused reads false
  for:
  - what
- id: authz
  call: '0x764280456ae178591e037e36b01f69a52d9327a7'
  fn: authorized(address)(bool)
  args:
  - '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: 'true'
  says: the casino lists this address as authorized
  for:
  - justification
  - what
- id: signer-code
  code: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: empty
  says: that account holds no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xdfec0328a07c399a7e32364defd3be6aab9365d3'
  is: 1276
  says: that account has sent 1276 transactions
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
- who: r-0x58bcba35, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording only (not blocking): the card could name that the authorized account is also the owner and
    that depositFor stays open to it'
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A migration notice: the recovered address must be authorized at the casino;
    one authorized account has no code yet. (candidate); the refuter was agree, with these remarks the reader accepted
    as wording or stated limits: wording only (not blocking): the card could name that the authorized account is
    also the owner and that depositFor stays open to it.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: deposit requires verifySignature (l.279-280), which ecrecovers and passes the signer to casino.authorized (l.542-545); phase 0 = deposit (enum l.96) and paused false read; the admin is authorized, has no code and nonce 1276. Rule 6: live guards are read; who edits the casino's authorized set is left as a stated open question of a candidate."
  claims: "8d09454fa4a31f5cd2110c8789761b33f69fa208fb98046956ced8c9138225bc"
related: []
---

## What happens

deposit recovers an address from a signature and asks the casino whether it is authorized. An authorized address read has no code and has sent 1276 transactions. Phase reads 0 and paused reads false.

## Evidence

- [verifySignature](https://etherscan.io/address/0x58bcba35086251a1a0d357837a3b2f7479590983#code) passes the recovered address to casino.authorized.

## Reviewer notes

### Mechanism

vs-body and vs-cmp: the recovered address goes to casino.authorized. dep-req: deposit requires it. twin: depositFor is a direct call for an authorized caller (auth-mod).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 call: vs-body shows ecrecover and vs-cmp the authorized lookup, with no call to the signer.

### Questions

- Who can add or remove entries of the casino's authorized mapping is not read here (its source is not in the dossier), so no action is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
