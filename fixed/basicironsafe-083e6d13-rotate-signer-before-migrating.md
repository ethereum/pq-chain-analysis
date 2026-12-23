---
id: basicironsafe-083e6d13-rotate-signer-before-migrating
format: 2
title: Ferrum Iron Safe signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; the signers can add a new key and remove the old one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  name: BasicIronSafe
  project: ferrum-network
  code: verified
  code_url: https://etherscan.io/address/0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb#code
  copies: 4
  family: 938eacd5a0b971a135fa944b4ba0e293
  upgradeable: 'no'
  admin: '0xcc2d804590b2f7abb8c3b4cce016158814ef2b89'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Add a new key (and its veto if needed) and remove the old one before a signer's account moves to real code.
evidence_level: source
checks:
- id: wallet
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/ironSafe/BasicIronSafe.sol
  line: 10
  has: IronSafe is a multisig wallet with a veto functionality
  says: the contract is a multisig wallet; what it holds is its signers' own
  for:
  - what
  - whose
- id: team
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/ironSafe/BasicIronSafe.sol
  line: 14
  has: string constant public NAME = "FERRUM_BASIC_IRON_SAFE";
  says: the verified source names Ferrum as its maker
  for:
  - project
- id: ecdsa
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/common/signature/MultiSigCheckable.sol
  lines:
  - 442
  - 450
  has: address _signer = ECDSA.recover( digest, signatures[0].v, signatures[0].r, signatures[0].s ); signers[0]
    = _signer; address quorumId = quorumSubscriptions[_signer].id;
  says: each signature is recovered with ECDSA and matched against the stored quorum members
  for:
  - evidence-1
  - justification
  - what
- id: minsig
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/common/signature/MultiSigCheckable.sol
  line: 483
  has: signatures.length >= q.minSignatures,
  says: at least minSignatures members must sign
  for:
  - evidence-1
  - what
- id: veto
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/ironSafe/BasicIronSafe.sol
  lines:
  - 171
  - 179
  has: 'if (vetoRights[signers[i]]) { return; } } require(vetoRightsLength == 0, "BIS: no veto signature");'
  says: while vetoes exist, one signer must hold a veto
  for:
  - evidence-1
  - what
- id: quorum
  call: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  fn: quorums(address)(address,uint64,uint16,uint8)
  args:
  - '0x0000000000000000000000000000000000000001'
  is:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 3
  - 0
  says: the wallet's quorum needs 3 signatures
  for:
  - evidence-1
  - what
- id: subs
  call: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  fn: quorumsSubscribers(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 7
  says: the quorum has 7 members
  for:
  - what
- id: vetolen
  call: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  fn: vetoRightsLength()(uint256)
  is: 3
  says: 3 members hold a veto
  for:
  - evidence-1
  - what
- id: add
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/common/signature/MultiSigCheckable.sol
  lines:
  - 111
  - 136
  has: quorumSubscriptions[_address] = q;
  says: addToQuorum adds a member on the quorum's own signatures
  for:
  - action
  - justification
- id: remove
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/common/signature/MultiSigCheckable.sol
  lines:
  - 87
  - 94
  has: function removeFromQuorum(
  says: removeFromQuorum removes a member on the quorum's own signatures
  for:
  - action
  - justification
- id: setveto
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/ironSafe/BasicIronSafe.sol
  lines:
  - 65
  - 73
  has: verifyMsg(message, salt, multiSignature); vetoRights[to] = true;
  says: setVeto grants a veto to a member on the quorum's signatures
  for:
  - action
- id: noforce
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/common/signature/PublicMultiSigCheckable.sol
  lines:
  - 35
  - 38
  has: 'revert("PMSC: Not supported");'
  says: the admin's forced removal of a member is disabled
  for:
  - what
- id: noinit
  source: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  file: contracts/ironSafe/BasicIronSafe.sol
  line: 54
  has: 'revert("BIS: not supported");'
  says: no new quorum can be created after deployment
  for:
  - what
- id: tx
  tx: '0x5cdd47089b2c091aac946caa2dc9511012e49f34c0b6faa890ebcb5535173ecd'
  to: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  ok: true
  says: a signed token transfer from the wallet succeeded
  for:
  - evidence-2
- id: s1
  call: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  fn: quorumSubscriptions(address)(address,uint64,uint16,uint8)
  args:
  - '0x023be2eb576097f3f386e129cad4a0fea28a7462'
  is:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 3
  - 0
  says: the first address recovered from that transaction's signatures is a member
  for:
  - evidence-2
- id: s2
  call: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  fn: quorumSubscriptions(address)(address,uint64,uint16,uint8)
  args:
  - '0x1a5aff7d6684149c0b393b7e211e08fe107f0a20'
  is:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 3
  - 0
  says: the second address recovered is a member
  for:
  - evidence-2
- id: s3
  call: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  fn: quorumSubscriptions(address)(address,uint64,uint16,uint8)
  args:
  - '0xcc2d804590b2f7abb8c3b4cce016158814ef2b89'
  is:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 3
  - 0
  says: the third address recovered is a member
  for:
  - evidence-2
- id: v1
  call: '0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb'
  fn: vetoRights(address)(bool)
  args:
  - '0x023be2eb576097f3f386e129cad4a0fea28a7462'
  is: true
  says: the first signer holds a veto
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-083e6d13, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the 2 USDC transfer was signed when no veto existed (vetoRightsLength 0 at block
    19926270); the signer 0x023b got its veto later, so the bullet should not say a veto holder was required or
    present in that transfer, e.g. ''went through on three ECDSA signatures from this quorum'' (the card was edited
    after this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, with the reader''s correction. Ferrum''s BasicIronSafe multisig 0x083e6d13 sends ETH and tokens
    when 3 of its 7 quorum members sign with ECDSA, one of them a veto holder (3 hold one at block 26,438,999),
    with no ERC-1271; the quorum can add a new key and remove the old one, so a signer can rotate before its account
    takes real code: PQ-17 migration notice, INFORMATIONAL. Impact funds-locked: if all 3 veto holders, or 5 of
    the 7 signers, move unprepared, no set passes, and the admin''s forced removal and initialize both revert. Project
    ferrum-network from the source constant FERRUM_BASIC_IRON_SAFE. The refuter objected that the cited transfer
    did not need a veto signer (none existed then); the reader removed the veto claim from that evidence bullet,
    which now says only that the transfer went through on three ECDSA signatures from this quorum.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMsg (BasicIronSafe.sol:160-180) needs 3 ECDSA quorum signers incl. a veto (3 vetoes, 7 members on node); addToQuorum/removeFromQuorum/setVeto rotate keys; no ERC-1271 or admin bypass"
  claims: "9e476eeb2fa4d9fb0b2c539c778ae355f124085acc702b9a3d8a1f18c5c8c781"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever submits a send or a quorum change calls the signing members'' wallets first in the same transaction, whose code vouches for their signatures, so the 3-of-7 check with its veto passes and the quorum can replace a migrated member; the sends are general calls, so nothing else locks'
related: []
---

## What happens

This multisig wallet sends ETH and tokens when 3 of its 7 signers sign with ECDSA, one of them a veto holder. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. If too many move unprepared, the funds stay locked.

## Evidence

- The [verified source](https://etherscan.io/address/0x083e6d130c5bab5e0ba2e41ad3effaeed45a5bdb#code) recovers each signature with ECDSA and needs 3 quorum signers, one of them holding a veto.
- [A token transfer](https://etherscan.io/tx/0x5cdd47089b2c091aac946caa2dc9511012e49f34c0b6faa890ebcb5535173ecd) went through on three ECDSA signatures from this quorum.

## Reviewer notes

### Mechanism

sendSigned and sendEthSigned call verifyMsg (BasicIronSafe lines 160-180), which hashes the EIP-712 message and calls tryVerifyDigestWithAddress (MultiSigCheckable lines 430-487): each signature is recovered with ECDSA.recover, the recovered address must be subscribed to the one quorum (id 0x...01, group 1, minSignatures 3, 7 subscribers at the block), signers sorted, at least minSignatures of them. While vetoRightsLength is above zero (3 at the block), one signer must hold a veto. No ERC-1271 branch exists. addToQuorum and removeFromQuorum, signed by the same quorum with a veto signer, replace a member; removal needs at least minSignatures+1 members and drops the member's veto; setVeto grants a veto to a subscriber. If a signer moves to real code, its signature recovers nothing usable; the remaining signers can still act while 3 of them, one a veto holder, keep ECDSA keys. If all 3 veto holders, or 5 of 7 signers, move unprepared, no signature set passes: forceRemoveFromQuorum and initialize revert, and the owner (0xcc2d...2b89, an EOA that is also a signer) can only set the admin, which has no function left.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: tryVerifyDigestWithAddress only recovers with ECDSA.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the precompile with all gas; nothing breaks with nobody migrating.
- Ruled out: an admin rescue path: forceRemoveFromQuorum and initialize are overridden to revert; admin() is the zero address at the block.
- Ruled out: a signature another party relies on later: each signature is checked in the call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
