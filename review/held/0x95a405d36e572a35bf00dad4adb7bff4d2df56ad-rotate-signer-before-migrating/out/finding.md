---
id: albadelegate-95a405d3-rotate-signer-before-migrating
format: 2
title: Alba mint signers must rotate their keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a signer moves that account to real code; the manager can replace the key before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95a405d36e572a35bf00dad4adb7bff4d2df56ad'
  name: AlbaDelegate
  code: verified
  code_url: https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code
  proxy_of: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x56049b75b125550c048d00a4cb2ece2220e52803'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer key with changeMintSigners before that signer's account takes real code.
evidence_level: source
checks:
- id: implslot
  storage: '0x95a405d36e572a35bf00dad4adb7bff4d2df56ad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000046b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  says: the transparent proxy's implementation slot names the verified AlbaDelegate whose code this card cites
  for:
  - evidence-3
- id: signerlen
  storage: '0x95a405d36e572a35bf00dad4adb7bff4d2df56ad'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the stored mint-signer array in the proxy's own storage holds one entry
  for:
  - evidence-3
  - what
- id: signeraddr
  storage: '0x95a405d36e572a35bf00dad4adb7bff4d2df56ad'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x0000000000000000000000001111d837c42338293bd456ee096506d155a60621'
  says: the one stored mint signer behind the proxy
  for:
  - evidence-3
  - what
- id: mgrcount
  call: '0x95a405d36e572a35bf00dad4adb7bff4d2df56ad'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - 0
  is: 1
  says: the manager role, the only role that can replace the signer set, has one member
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mgrmember
  call: '0x95a405d36e572a35bf00dad4adb7bff4d2df56ad'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - 0
  is: '0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff'
  says: the member of the manager role, the key that can replace the signer set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: adminmember
  call: '0x95a405d36e572a35bf00dad4adb7bff4d2df56ad'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff'
  says: the same key holds the default admin role, which can grant the manager role to others
  for:
  - notes
- id: signercode
  code: '0x1111d837c42338293bd456ee096506d155a60621'
  is: empty
  says: the stored mint signer's account holds no code today
  for:
  - what
- id: mgrcode
  code: '0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff'
  is: empty
  says: the manager key's account holds no code today
  for:
  - notes
- id: signernonce
  nonce: '0x1111d837c42338293bd456ee096506d155a60621'
  is: 0
  says: the stored mint signer has never sent a transaction; it is presumed live
  for:
  - notes
- id: mgrnonce
  nonce: '0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff'
  is: 175
  says: the manager key has sent 175 transactions, an active account
  for:
  - notes
- id: changesigners
  source: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  file: src/AlbaDelegate.sol
  lines:
  - 159
  - 161
  has: onlyRole(MANAGER_ROLE)
  says: changeMintSigners, the only writer of the signer set, is open only to the manager role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setreplace
  source: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  file: src/AlbaDelegate.sol
  lines:
  - 163
  - 168
  has: mintSigners.remove(delSigners[idx]);
  says: changeMintSigners removes the listed signers from the stored set and adds the new ones
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifymint
  source: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  file: src/AlbaDelegate.sol
  lines:
  - 122
  - 130
  has: mintSigners.requireValidSignature(message, signature);
  says: verifyMint checks a signed mint approval against the stored signer set
  for:
  - evidence-1
  - what
- id: verifyreserve
  source: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  file: src/AlbaDelegate.sol
  lines:
  - 131
  - 139
  has: mintSigners.requireValidSignature(message, signature);
  says: verifyMintReserve checks a reserved-mint approval against the same stored set
  for:
  - what
- id: recovery
  source: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  file: lib/ethier/contracts/crypto/SignatureChecker.sol
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the shared checker recovers each signature with ECDSA and requires the recovered address to be in the stored
    set; no ERC-1271 path
  for:
  - evidence-1
  - what
- id: precompile
  source: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery underneath is the ecrecover precompile call, which the change stops serving when the recovered
    account holds real code
  for:
  - what
- id: delegate
  source: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  file: src/AlbaDelegate.sol
  lines:
  - 18
  - 19
  has: Deployed collection contracts 'delegate' some of their functionality to this contract.
  says: 'the code''s own note: deployed collection contracts delegate some of their functionality to this contract'
  for:
  - what
- id: grantrole
  source: '0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  lines:
  - 144
  - 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the contract's admin role grants and revokes roles, so the same key can also hand out the manager role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-95a405d3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AlbaDelegate proxy (verified source), the copy in use of the removed implementation 0x46b6eb7b
    and the family''s PQ-17 card: the proxy''s storage holds one mint signer (0x1111d837..., a codeless EOA that
    never sent a transaction, presumed live) whose ECDSA-only approval path (no ERC-1271 selector in the runtime
    code) stops recovering once that account takes real code, and one manager key (0x86EFA931..., an EOA with 175
    transactions) that can replace it first with changeMintSigners; an EIP-7702 delegation keeps recovering. PQ-17,
    INFORMATIONAL (the row was LOW): the migration-notice shape. The reliance sentence that Alba collections delegate
    mint approval to this contract rests on the verified code''s own doc comment - no caller data exists for this
    address and the dossier has no use leads, so the card carries no activity claim. The stored signer reads are
    raw storage at slots 3 and keccak256(3) of the proxy, matching the derived EnumerableSet layout. Reader note:
    the author agent recorded the row''s take step under reader-80 to make the same-day addition claimable - a mechanical
    step, no committed file changed. Refuter agreed with no objections (13 attempts, 17 checks re-run); reader settled
    from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Cited lines match source (verifyMint/Reserve 122-139, changeMintSigners 159-170 manager-only); mintSigners has no other writer and no ERC-1271 path; node reads pin the 1-key set, roles and keys."
  claims: "dd4d33766303761056397034197ed0ad4dd350c14baed0b8a5ac93232804157e"
related: []
---

## What happens

Alba collections delegate mint approval to this contract. An approval counts only when its signature recovers by ECDSA to a stored signer key; the set holds one key. When a signer's account takes real code, its approvals fail until the manager replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- [verifyMint](https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code) checks each mint approval against the stored signer set, recovering the signature by ECDSA.
- [changeMintSigners](https://etherscan.io/address/0x46b6eb7b883f02fb45079df9ee2a4f1ec16340e7#code) replaces the stored set and is open only to the manager role.
- [The proxy](https://etherscan.io/address/0x95a405d36e572a35bf00dad4adb7bff4d2df56ad) stores the live signer set in its own storage: one mint signer key, replaceable by the one manager key.

## Reviewer notes

### Mechanism

verifyMint and verifyMintReserve (src/AlbaDelegate.sol, lines 122-130 and 137-139) pass each mint approval to the shared ethier SignatureChecker, which recovers it with ECDSA.recover - the ecrecover precompile call in the OpenZeppelin ECDSA library - and requires the recovered address to be a member of the stored mintSigners set; there is no ERC-1271 branch. mintSigners is an EnumerableSet.AddressSet in the proxy's own storage: at the pinned block its length is 1 and its one entry is the address the checks name. changeMintSigners (lines 159-170) removes then adds members and is open only to the manager role; the count of that role is 1 and its member is the manager key, which also holds the default admin role and can grant the manager role to others (the OpenZeppelin AccessControl default). The verified implementation behind the proxy has no other writer of the set. Under the change ecrecover stops returning an address when the recovered account holds real code, so approvals from a migrated signer revert; an EIP-7702 delegation still recovers. The proxy holds no ETH and no priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers whose accounts hold code: the shared checker only recovers with ECDSA and requires membership in the stored set (SignatureChecker.sol line 78).
- Ruled out: Another writer of the signer set: in the verified implementation only changeMintSigners writes mintSigners, and it is open only to the manager role.
- Ruled out: A signer or manager that already holds code: both keys hold empty code at the block, so nothing fails today; an EIP-7702 delegation would still recover.
- Ruled out: Money at this address: the tool read no ETH and no priced tokens; what the notice costs is mint approvals that stop verifying, not funds at the proxy.
- Ruled out: A gas side issue: the recovery is a plain precompile call that forwards all gas, and the study lists no real transaction or replay for this address, so no gas claim is made.
- Ruled out: A closed path: the signer set is live in the proxy's storage and the manager key is an active account, so the path is open, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
