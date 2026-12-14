---
id: hyperdao-011ef1d6-signed-shortcut-lost
format: 2
title: 'HyperDAO token: accounts that take real code lose relayed calls'
status: confirmed
severity: INFORMATIONAL
justification: Breaks for an account only once it takes real code; the same calls stay open to it directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  name: HyperDAO
  code: verified
  code_url: https://etherscan.io/address/0x011ef1d6f8f78becbdbe8b0a94275e42144548e5#code
  copies: 7
  family: f583cb28bd30620cd2ed2b49fd43fef1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call the token directly once their account takes real code; relayed executeMetaTransaction
  calls stop for it.
evidence_level: source
checks:
- id: entry
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  lines:
  - 861
  - 867
  has: ) public payable returns (bytes memory) {
  says: 'executeMetaTransaction is public: anyone can submit a user''s signed call'
  for:
  - what
- id: verify-req
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  lines:
  - 874
  - 877
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relayed call requires the signature to verify for the user named in the call
  for:
  - evidence-1
  - what
- id: recover
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  lines:
  - 925
  - 932
  has: signer == ecrecover(
  says: verify accepts only when ecrecover returns the named user; no other signature scheme is tried
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  lines:
  - 889
  - 891
  has: abi.encodePacked(functionSignature, userAddress)
  says: the token calls itself with the signed call data followed by the user's address
  for:
  - what
- id: sender-relay
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  line: 946
  has: if (msg.sender == address(this)) {
  says: 'when the token calls itself, the sender is read from the end of the call data: the user who signed'
  for:
  - evidence-2
  - what
- id: sender-direct
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  line: 957
  has: sender = msg.sender;
  says: on any other call the sender is the caller itself, whatever code it has
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  line: 1491
  has: return ContextMixin.msgSender();
  says: the token's _msgSender() is that sender rule
  for:
  - evidence-2
- id: transfer-direct
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  line: 533
  has: _transfer(_msgSender(), recipient, amount);
  says: 'transfer moves the balance of _msgSender(): the signer of a relayed call or the direct caller'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-role
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  line: 1481
  has: function mint(address user, uint256 amount) external override only(PREDICATE_ROLE) {
  says: mint is reserved to holders of PREDICATE_ROLE
  for:
  - evidence-3
  - what
- id: no-mint-at-deploy
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  line: 1474
  has: //_mint(_msgSender(), 10**10 * (10**18));
  says: 'the constructor''s mint is commented out: the token starts with no supply'
  for:
  - notes
- id: grant
  source: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  file: contracts/hyperDAO2.sol
  lines:
  - 1344
  - 1348
  has: 'require(hasRole(_roles[role].adminRole, _msgSender()), "AccessControl: sender must be an admin to grant");'
  says: a holder of a role's admin role can grant that role to another account
  for:
  - notes
- id: supply
  call: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - evidence-3
  - what
- id: minter-count
  call: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  is: 1
  says: PREDICATE_ROLE, the minting role, has one member
  for:
  - evidence-3
  - what
- id: minter
  call: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x12ff340d0cd9c652c747ca35727e68c547d0f0bfa7758d2e77f75acef481b4f2'
  - 0
  is: '0x892f3c142a2f0ec6a68c3ea8dc549e0a2fa80ebe'
  says: the account that holds the minting role
  for:
  - evidence-3
  - what
- id: admin-count
  call: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: DEFAULT_ADMIN_ROLE, which can grant the minting role, has one member
  for:
  - notes
- id: admin
  call: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x892f3c142a2f0ec6a68c3ea8dc549e0a2fa80ebe'
  says: the admin role is held by the same account as the minting role
  for:
  - notes
- id: minter-code
  code: '0x892f3c142a2f0ec6a68c3ea8dc549e0a2fa80ebe'
  is: empty
  says: 'the role holder is an account without code: a key'
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  has: '0x1626ba7e'
  absent: true
  says: 'the runtime code does not hold the ERC-1271 selector: an account with code is never asked'
  for:
  - evidence-1
- id: no-pause
  selector: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  fn: paused()
  absent: true
  says: the token has no pause
  for:
  - what
- id: domain
  call: '0x011ef1d6f8f78becbdbe8b0a94275e42144548e5'
  fn: getDomainSeperator()(bytes32)
  is: '0xe16c316d8eeb39e535de499d3182a085c0a7454e134a510f1339d42f2f147414'
  says: 'the signing domain is set: name HyperDAO V2, version 1, this address, chain 1'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-011ef1d6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HyperDAO is an ERC-20 with executeMetaTransaction: anyone relays a call that a user signed, recovered
    with ecrecover and compared with the user named, no ERC-1271 path; every relayed act is also open by a direct
    call. PQ-19, INFORMATIONAL (was LOW): an account that takes real code loses only the relayed path. Dormant at
    the block: no tokens exist at this address, and the minting and admin roles are held by one account without
    code, which can still mint. The address is its own deployment (not logic a proxy runs), so it keeps a card;
    the refuter tested that and agreed. The same deployer''s second deployment of this source, 0xfa0aad4a5beaf11e3a625fa1141f0ae95339f443,
    has a supply at the block and gets a row of its own. No team is named. No correction by the reader.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (hyperDAO2.sol 917-933) needs ecrecover == userAddress; msgSender (941-960) gives each relayed act a direct twin; no guard on the path; supply 0 and the one role holder are read."
  claims: "423f558b9a11e20feb207aad288f7c734588b75b5609024e78bc0e8a68e4f52f"
related: []
---

## What happens

This token lets anyone relay a call a user signed with ECDSA; the call then runs as that user. An account that takes real code loses this relayed path and keeps the direct calls; an EIP-7702 delegation keeps working. The path is open but dormant: no tokens exist; one key holds the minting role.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x011ef1d6f8f78becbdbe8b0a94275e42144548e5#code) recovers the signer with ecrecover and requires it to equal the user named in the call; it has no ERC-1271 branch.
- The [token's functions](https://etherscan.io/address/0x011ef1d6f8f78becbdbe8b0a94275e42144548e5#code) take the sender from the relayed call when the token calls itself and from msg.sender otherwise, so a direct call does the same act.
- Total supply is zero at the block; mint is reserved to the minting role, held by [one account](https://etherscan.io/address/0x892f3c142a2f0ec6a68c3ea8dc549e0a2fa80ebe) without code.

## Reviewer notes

### Mechanism

executeMetaTransaction (contracts/hyperDAO2.sol, lines 861-895) is public and has no flag, window or pause. verify (917-933) requires userAddress to be non-zero and equal to ecrecover of the EIP-712 hash of (nonces[userAddress], userAddress, functionSignature). The function then adds one to that nonce (880) and calls the token itself with functionSignature followed by userAddress (889-892), requiring success. _msgSender (1485-1492) is ContextMixin.msgSender (941-960): the last 20 bytes of calldata when the token calls itself, msg.sender otherwise. transfer, approve, transferFrom, increaseAllowance and decreaseAllowance (532-608), mint (1481, PREDICATE_ROLE) and grantRole, revokeRole and renounceRole (1344-1383) all act on _msgSender(), so each relayed act has its direct twin, open to an account with real code. The constructor (1466-1476) mints nothing (1474 is commented out), gives DEFAULT_ADMIN_ROLE and PREDICATE_ROLE to the deployer and sets the domain separator. At the block: total supply 0; each role has one member, the same account, without code. The relayed path is live in code; with no token in existence it moves nothing until the role holder mints, or grants the minting role (grantRole, 1344-1348).

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for accounts with real code: the one source file has no isValidSignature call, and the runtime code lacks the selector 1626ba7e.
- Ruled out: a pause, deadline or flag on the relayed path: lines 861-895 require only the signature and the inner call's success; the runtime code has no paused() selector.
- Ruled out: a trusted stored key: the recovered address is compared with the userAddress argument (line 875), not with storage.
- Ruled out: an implementation used only behind proxies: the address is not a proxy, the dossier lists no proxy or dependent of it, and its own constructor set its roles and its domain separator, which names this address and chain 1.
- Ruled out: the 6 other addresses with this code: the dossier names none; each is a row of its own.
- Ruled out: a replay: the study has none for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
