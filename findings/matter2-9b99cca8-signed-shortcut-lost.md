---
id: matter2-9b99cca8-signed-shortcut-lost
format: 2
title: MATTER holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b99cca871be05119b2012fd4474731dd653febe'
  name: MATTER2
  code: verified
  code_url: https://etherscan.io/address/0x08d59467e8fbee7575ed0905bba03903654cfbfd#code
  proxy_of: '0x08d59467e8fbee7575ed0905bba03903654cfbfd'
  copies: 1
  upgradeable: 'no'
  admin: '0x000000000000000000000000000000000000dead'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve on chain once their account takes real code; permit stops working for them.
evidence_level: source
checks:
- id: name
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: name()(string)
  is: Antimatter.Finance Governance Token
  says: the token at this address is named Antimatter.Finance Governance Token
  for:
  - notes
- id: symbol
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: symbol()(string)
  is: MATTER
  says: the token's symbol at this address is MATTER
  for:
  - what
- id: supply
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the token has 100,000,000 tokens of supply here, so it is in use at this address
  for:
  - notes
- id: permit-fn
  source: '0x08d59467e8fbee7575ed0905bba03903654cfbfd'
  file: Include.sol
  line: 1593
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external {
  says: the token has a permit function taking the holder's signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x08d59467e8fbee7575ed0905bba03903654cfbfd'
  file: Include.sol
  line: 1602
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover, which EIP-8151 empties for an account with real code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x08d59467e8fbee7575ed0905bba03903654cfbfd'
  file: Include.sol
  line: 1603
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, 'permit INVALID_SIGNATURE');
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: sets-allowance
  source: '0x08d59467e8fbee7575ed0905bba03903654cfbfd'
  file: Include.sol
  line: 1604
  has: _approve(owner, spender, value);
  says: permit sets the allowance of the holder it recovered
  for:
  - evidence-1
- id: approve-body
  source: '0x08d59467e8fbee7575ed0905bba03903654cfbfd'
  file: Include.sol
  lines:
  - 1361
  - 1362
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-valid
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  data: '0xd505accf000000000000000000000000b4c3c129444bc727b44ab6ebcd87c92eac6b55760000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001bde486344b681811a5b35718118b648b12d13aca2ca13203b10d5b4d9af8a4d7c4c57cc93af7c594b85d6de44b1f0a24b40841a615ae31c9ba3ae800dda370a9e'
  is: 0x
  says: a permit signed by a holder's ECDSA key is accepted at this address today
  for:
  - notes
- id: permit-invalid
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: permit INVALID_SIGNATURE
  says: a permit whose signature does not recover the holder reverts
  for:
  - notes
- id: approve-live
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000003'
  - 0
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: a direct approve from an ordinary account succeeds today
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x08d59467e8fbee7575ed0905bba03903654cfbfd'
  has: 1626ba7e
  absent: true
  says: the code that runs holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x08d59467e8fbee7575ed0905bba03903654cfbfd'
  has: 20c13b0b
  absent: true
  says: the code that runs holds no legacy isValidSignature selector either
  for:
  - notes
- id: admin-call
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: __admin__()(address)
  is: '0x000000000000000000000000000000000000dead'
  says: the proxy's admin is the burn address 0x000000000000000000000000000000000000dEaD
  for:
  - notes
- id: admin-slot
  storage: '0x9b99cca871be05119b2012fd4474731dd653febe'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000000000000000dead'
  says: the EIP-1967 admin slot itself holds that burn address
  for:
  - upgradeable
- id: only-admin
  source: '0x9b99cca871be05119b2012fd4474731dd653febe'
  file: __AdminUpgradeabilityProductProxy__.sol
  line: 356
  has: require (msg.sender == _admin(), 'only admin');
  says: every upgrade and admin function of the proxy requires that admin
  for:
  - notes
- id: upgrade-fn
  selector: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: __upgradeTo__(address)
  says: the proxy carries the upgrade entry point that this admin gate guards
  for:
  - notes
- id: admin-empty
  code: '0x000000000000000000000000000000000000dead'
  is: empty
  bytes: 0
  says: the admin address holds no code
  for:
  - upgradeable
- id: admin-nonce
  nonce: '0x000000000000000000000000000000000000dead'
  is: 0
  says: the admin address has never sent a transaction
  for:
  - upgradeable
- id: upgrade-reverts
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: __upgradeTo__(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: only admin
  says: an upgrade attempted by a stranger reverts with only admin
  for:
  - upgradeable
- id: upgradeandcall-reverts
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: __upgradeToAndCall__(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: only admin
  says: an upgrade and call attempted by a stranger reverts with only admin
  for:
  - upgradeable
- id: changeadmin-reverts
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: __changeAdmin__(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: only admin
  says: a change of admin attempted by a stranger reverts with only admin
  for:
  - upgradeable
- id: reinit-reverts
  call: '0x9b99cca871be05119b2012fd4474731dd653febe'
  fn: __InitializableAdminUpgradeabilityProductProxy_init__(address,address,address,bytes32,bytes)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  from: '0x0000000000000000000000000000000000000002'
  reverts: true
  says: a re-initialisation attempted by a stranger reverts
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b99cca8-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The live MATTER proxy (EIP-1967 implementation 0x08d59467, name Antimatter.Finance Governance Token,
    1e26 supply) with verified source: permit is ecrecover-only and no ERC-1271 selector exists, while a direct
    approve succeeds from an ordinary account, so a holder whose account takes real code loses only the signed shortcut.
    Permit is live at the block (a valid permit returns success, a deadline-0 one reverts permit EXPIRED, a wrong
    one permit INVALID_SIGNATURE). The first refuter objected that upgradeable should read no: the EIP-1967 admin
    slot holds 0x000000000000000000000000000000000000dEaD, which has no code and nonce 0, and __upgradeTo__, __upgradeToAndCall__,
    __changeAdmin__ and the re-init all revert only admin from a stranger, so the author set upgradeable to no with
    those checks and a fresh refuter agreed. The proxy''s /bin/bash is its own ETH and token balance; the 100,000,000
    supply belongs to users and the card is about the proxy, not the unused implementation. The EIP-7702 delegation
    sentence rests on the study''s EIP-8151 rule, not a contract check. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder, no ERC-1271 selector exists, a valid permit succeeds at the block, a direct approve works, and the dead admin cannot upgrade."
  claims: "80e40d06040d318489296f2cd37aab2d8436d9ec516c597b830381b5b45efb88"
related: []
---

## What happens

The MATTER token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Nothing is locked: the holder still approves with a direct call from its account.

## Evidence

- [permit](https://etherscan.io/address/0x08d59467e8fbee7575ed0905bba03903654cfbfd#code) recovers the signer with ecrecover and reverts unless the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0x08d59467e8fbee7575ed0905bba03903654cfbfd#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The token at this address answers name() = Antimatter.Finance Governance Token and symbol() = MATTER; its calls go through an upgradeable proxy to the implementation at 0x08d59467, whose verified source is Include.sol. permit (line 1593) builds the EIP-712 digest over DOMAIN_SEPARATOR() and the holder's nonce, recovers the signer with ecrecover (line 1602) and requires the recovered address to equal the holder named in the call (line 1603) before it sets that holder's allowance (line 1604). approve (lines 1361-1362) sets the caller's own allowance with no signature. At block 26,438,999 a valid ECDSA permit is accepted, one that recovers another address reverts, and approve returns true. The code that runs holds neither ERC-1271 isValidSignature selector, so a holder whose account takes real code has no signed path here. The proxy's admin slot holds 0x000000000000000000000000000000000000dEaD and the upgrade functions require that admin, so the code cannot be changed to add one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code that runs, and permit has no such branch.
- Ruled out: a second signed function: a search of the verified source for ecrecover and isValidSignature finds only permit's recovery (line 1602); approve, transfer and transferFrom take no signature.
- Ruled out: an unused copy: name() answers Antimatter.Finance Governance Token and totalSupply() is 100,000,000 tokens at this address.
- Ruled out: an upgrade that would add a post-quantum or ERC-1271 path: the proxy admin slot holds the burn address 0x000000000000000000000000000000000000dEaD and the upgrade functions require that admin.
- Ruled out: a different root issue: the recovered address is the holder named in the call, not a stored key or the contract itself, and the same act is open by a direct approve call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
