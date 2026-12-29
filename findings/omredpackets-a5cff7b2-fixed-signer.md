---
id: omredpackets-a5cff7b2-fixed-signer
format: 2
title: 'OMRedPackets'' claim key can never be rotated: no upgrade role was granted'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose their share and can''t make it vouch; nobody can replace it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  name: OMRedPackets
  code: verified
  code_url: https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code
  copies: 1
value:
  usd: 35
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Tell senders of unclaimed packets to call retrieveFund before this signing key moves to a smart account.
evidence_level: source
checks:
- id: sig
  source: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  file: contracts/RedPackets.sol
  line: 209
  has: return ecrecover(signedHash, v, r, s) == address(0xA6724E3aB587C8915EE357E7e105bC66f7fd86ac);
  says: a claim counts only when the recovery matches a constant address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrap
  source: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  file: contracts/RedPackets.sol
  line: 86
  has: function wrapPacket(uint256 amount, uint256 nReceivers, string calldata message)
  says: anyone can wrap ETH into a red packet
  for:
  - what
- id: claimreq
  source: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  file: contracts/RedPackets.sol
  line: 136
  has: require(_verifyClaimSignature(msg.sender, p.id, signature), "Incorrect signature provided!");
  says: claiming a share needs the fixed key's signature
  for:
  - what
- id: retrieve
  source: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  file: contracts/RedPackets.sol
  line: 191
  has: require(msg.sender == p.sender, "Only origianl red packet owner can retrieve funds");
  says: retrieveFund checks only that the caller is the packet's own sender
  for:
  - action
  - evidence-3
  - what
- id: initblocked
  storage: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  slot: 0
  is: 255
  says: 'the Initializable slot is maxed: the constructor''s _disableInitializers ran, so initialize() can never
    run'
  for:
  - evidence-2
  - justification
  - what
- id: noadmin1
  call: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9B82cffDc1B8a3c79de7Ea0f2dF7733F31A6A060'
  is: false
  says: the first address initialize() would have granted DEFAULT_ADMIN_ROLE to does not hold it
  for:
  - evidence-2
  - justification
  - what
- id: noadmin2
  call: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x13c48d3372e458A73E885f274CDf97593327741D'
  is: false
  says: the second address initialize() would have granted DEFAULT_ADMIN_ROLE to does not hold it
  for:
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: only DEFAULT_ADMIN_ROLE can grant UPGRADER_ROLE, and nobody holds it
  for:
  - justification
  - what
- id: pkt2
  call: '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  fn: viewPacket(uint256)(address,uint256,uint256,uint256,uint256,uint256,string)
  args:
  - 2
  is:
  - '0xf81dd770146f76a588b4b9719932ad69b7a6f158'
  - '20000000000000000'
  - '19312444000000000'
  - 4
  - 3
  - 1663007874
  - Test
  says: packet 2's sender still has 3 of 4 shares unclaimed, amountLeft matching the whole contract balance
  for:
  - evidence-3
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35'
  is: '19312444000000000'
  says: the contract holds 0.0193 ETH, all of it packet 2's unclaimed balance
  for:
  - whose
- id: "who-sends"
  source: "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35"
  file: "contracts/RedPackets.sol"
  line: 136
  has: "require(_verifyClaimSignature(msg.sender, p.id, signature), \"Incorrect signature provided!\");"
  says: "claimPacket acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: sender-reclaims
  call: "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35"
  data: "0x899544080000000000000000000000000000000000000000000000000000000000000002"
  from: "0xf81dd770146f76a588b4b9719932ad69b7a6f158"
  is: "0x"
  says: "packet 2's sender takes the unclaimed ETH back by a direct call, with no signature"
  for:
  - evidence-3
  - justification
  - action
  - what
- id: others-refused
  call: "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35"
  data: "0x899544080000000000000000000000000000000000000000000000000000000000000002"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Only origianl red packet owner"
  says: "nobody else can take it"
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5cff7b2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: OMRedPackets (UUPS proxy whose initializer was disabled, so nobody holds the admin or upgrader role):
    packet claims need the fixed signer''s signature; the packet''s sender can reclaim its balance with retrieveFund
    without a signature. Moved to fixed-signer, PQ-17, INFORMATIONAL, liveness. Refuter agreed with no objection.'
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: RedPackets.sol:209 fixes the signer; slot 0 = 0xff shows initialize() never ran so no role holder can upgrade; retrieveFund from packet 2's sender succeeds"
  claims: "575e2a3e273c2343b5faf4b4ec73935d2c802e45ceffbc851de9a3b799819892"
related: []
---

## What happens

A claimer gets a share of a red packet only with an ECDSA signature from one fixed key. Only an upgrade could replace it, and nobody holds the role to do one. If its account takes real code, claims fail for good and claimants can't make it vouch; senders can still reclaim.

## Evidence

- [_verifyClaimSignature](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) recovers the claim signature and compares it with a hardcoded address.
- No account has DEFAULT_ADMIN_ROLE or UPGRADER_ROLE: [initialize](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) was blocked by the constructor before it could run.
- [retrieveFund](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) lets only the packet's own sender reclaim its unclaimed balance, no signature needed.

## Reviewer notes

### Mechanism

claimPacket (line 122) pays a share of a red packet only when _verifyClaimSignature (lines 205-210) recovers the claimer's signature to the hardcoded address 0xA6724E3aB587C8915EE357E7e105bC66f7fd86ac. The contract inherits UUPSUpgradeable and AccessControlUpgradeable, so in principle a new implementation could replace that address, gated by UPGRADER_ROLE through _authorizeUpgrade (line 73). But its constructor calls _disableInitializers() (storage slot 0 = 0xff at the block), so initialize() -- the only place that ever calls _grantRole -- could never run here: neither of the two addresses it would have granted DEFAULT_ADMIN_ROLE to holds it, and DEFAULT_ADMIN_ROLE is its own admin (getRoleAdmin returns 0x00 for both roles), so nobody can ever grant UPGRADER_ROLE either. The signer can therefore never be replaced. At the block, packet 2 (wrapped by 0xF81Dd770...) holds the contract's whole 0.0193 ETH balance, with 3 of its 4 shares unclaimed. If the signing key's account takes real code, claimPacket will reject every claim for good, but retrieveFund (line 185) lets packet 2's own sender reclaim that balance at any time, checking only msg.sender, not the signer. Amended text: claimants need the key's signature and lose their share of the packet when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade rotating the signer: _authorizeUpgrade needs UPGRADER_ROLE, whose only possible grantor (DEFAULT_ADMIN_ROLE) nobody holds; slot 0 = 0xff shows the constructor's _disableInitializers blocked initialize() before anyone could run it and grant either role.
- Ruled out: funds staying locked after the key migrates: retrieveFund lets packet 2's own sender reclaim its unclaimed balance at any time, independent of the signer.
- Ruled out: a proxy or a copy of this code: the dossier lists 1 address in this family, no proxy_of and no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: census reading: the sender's own way back was run.
