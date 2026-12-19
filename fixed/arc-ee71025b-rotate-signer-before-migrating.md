---
id: arc-ee71025b-rotate-signer-before-migrating
format: 2
title: Atari ARC voucher signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the voucher signer's account takes real code; the owner can replace that key at any time.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  name: ARC
  project: atari
  code: verified
  code_url: https://etherscan.io/address/0xee71025bf3f08e43a5698b44bf456670a4ed5c0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Have the owner set a new signer with setSigner before this signer's account takes real code.
evidence_level: source
checks:
- id: voucher
  source: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  file: arc.sol
  line: 76
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher")
  says: mints other than the public type require a voucher checked against the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  file: arc.sol
  lines:
  - 107
  - 108
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature)
  says: the voucher is a plain ECDSA signature and the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: signer-init
  source: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  file: arc.sol
  line: 24
  has: address private signer = 0x2f2A13462f6d4aF64954ee84641D265932849b64;
  says: the constructor set the voucher signer to this address
  for:
  - what
- id: signer-slot
  storage: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000f'
  is: '0x0000000000000000000000002f2a13462f6d4af64954ee84641d265932849b64'
  says: the stored signer is still the constructor's address at the block, so the key was never rotated
  for:
  - evidence-2
  - justification
  - what
- id: burnto
  call: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  fn: futureBurnContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the address variable stored just before the signer slot is the unset burn contract, which pins the signer
    to the next slot
  for:
  - what
- id: signer-code
  code: '0x2f2a13462f6d4af64954ee84641d265932849b64'
  is: empty
  says: the voucher signer's account is an externally owned account today
  for:
  - what
- id: ma0
  storage: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  slot: '0x13649b2456f1b42fef0f0040b3aaeabcd21a76a0f3f5defd4f583839455116e8'
  is: 0
  says: mint type 0 (Atari 50 claim) is off; the slot is keccak256(abi.encode(uint256(0), uint256(12)))
  for:
  - what
- id: ma1
  storage: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  slot: '0xd421a5181c571bba3f01190c922c3b2a896fc1d84e86c9f17ac10e67ebef8b5c'
  is: 0
  says: mint type 1 (Atari set claim) is off; the slot is keccak256(abi.encode(uint256(1), uint256(12)))
  for:
  - what
- id: ma2
  storage: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  slot: '0x5d6016397a73f5e079297ac5a36fef17b4d9c3831618e63ab105738020ddd720'
  is: 0
  says: mint type 2 (partner) is off; the slot is keccak256(abi.encode(uint256(2), uint256(12)))
  for:
  - what
- id: ma3
  storage: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  slot: '0xc0da782485e77ae272268ae0a3ff44c1552ecb60b3743924de17a815e0a3cfd7'
  is: 0
  says: mint type 3 (public) is off; the slot is keccak256(abi.encode(uint256(3), uint256(12)))
  for:
  - what
- id: minted
  storage: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 666
  says: the mint counter reads 666, so 666 tokens have been minted
  for:
  - what
- id: cap
  source: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  file: arc.sol
  line: 29
  has: uint256 constant MAX_SUPPLY = 2600;
  says: the total supply is capped at 2,600
  for:
  - what
- id: unmute
  source: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  file: arc.sol
  line: 173
  has: function setMintActive(MintType mintType, bool state) public onlyOwner
  says: the owner can turn a mint type back on
  for:
  - what
- id: setsigner
  source: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  file: arc.sol
  lines:
  - 111
  - 112
  has: function setSigner(address _signer) external onlyOwner
  says: the owner can replace the stored signer with one call
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  fn: owner()(address)
  is: '0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c'
  says: the owner that can call setSigner and setMintActive
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c'
  is: empty
  says: the owner is an externally owned account, able to send transactions
  for:
  - action
  - what
- id: team
  source: '0xee71025bf3f08e43a5698b44bf456670a4ed5c0c'
  file: arc.sol
  line: 38
  has: ERC721A("Atari Redemption Certificate", "ARC")
  says: the collection's full name names Atari as the project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee71025b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ARC (verified source): the claim and partner mints require a voucher from the stored signer (slot
    15 = the constructor''s 0x2f2a...9b64, never rotated, an EOA), and that path dies for those vouchers once the
    signer''s account takes real code until the live owner (0xd48d...E01C) replaces it with setSigner. PQ-17, INFORMATIONAL
    (the row was LOW): the migration-notice shape. Dormancy stated, not closed: all four mint types are OFF at the
    block and only 666 of 2,600 tokens are minted — the signed path is dormant but reopenable by the owner (setMintActive
    plus headroom), which is why this stays a finding, not a removal. PQ-15 ruled out (the voucher is checked in
    the same call that uses it) and PQ-14 ruled out (the recovery forwards all remaining gas); the old row''s claim
    that revokeOperatorFilterRegistry/updateOperatorFilterRegistryAddress replace the signer is wrong (only setSigner
    does; those rotate the registry). The signer slot was pinned by cross-checks (slot 14 = the futureBurnContract
    getter = 0; slot 15 = the constructor constant; mintCost/maxMint at slots 11/13 match the constructor). Refuter
    agreed with no objections (22 re-reads including the slot-layout pinning and the minted/burned counts; a second
    refuter''s run was cut short as unnecessary for a card); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Voucher claim settled: arc.sol:76 and 107-108 recover to the stored signer; node read of slot 15 returned the constructor-set 0x2f2a13...9b64; setSigner (111-112, owner EOA) rotates it, and all four mintActive slots read 0 with 666/2600 minted, so the dormant path is reopenable as the card states."
  claims: "ffc5dcd086ee39958c8fa89a911180a8708e19dba55a041ca522708aaf4a5dfb"
related: []
---

## What happens

Claim and partner mints need a voucher signed by a stored signer address. If that signer's account takes real code, the voucher check fails; an EIP-7702 delegation still works. All mint types are off at this block; 666 of the 2,600 tokens are minted, so the owner can turn one back on.

## Evidence

- [mint()](https://etherscan.io/address/0xee71025bf3f08e43a5698b44bf456670a4ed5c0c#code) requires a voucher whose ECDSA signature recovers to the stored signer, for every mint except the public type.
- [setSigner](https://etherscan.io/address/0xee71025bf3f08e43a5698b44bf456670a4ed5c0c#code) lets the owner replace the signer; the stored signer still holds the address the constructor set.

## Reviewer notes

### Mechanism

mint(voucher, mintType) requires the type to be active, msg.sender == tx.origin, total minted under the 2,600 cap and the wallet unclaimed. For every type except the public one it hashes the caller and the type, and requires the voucher's ECDSA signature to recover to the stored signer variable: signer == ECDSA.recover(toEthSignedMessageHash(hash), voucher) (lines 75-76, 107-108). The library reaches the precompile with all remaining gas, so the recovery price alone does not break the mint. Under EIP-8151, once the signer's account holds real code the precompile returns nothing, the library reverts with 'ECDSA: invalid signature', and the mint fails; an EIP-7702 delegation still recovers. The signer sits in storage slot 15: slot 14 is futureBurnContract, whose getter reads the zero address, and slot 15 reads 0x2f2a13462f6d4af64954ee84641d265932849b64, the address the constructor set (line 24), so the key was never rotated. setSigner (owner-only, lines 111-112) replaces it at any time; the owner is 0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c, an externally owned account. At the block all four mint types are off, 666 of 2,600 tokens are minted, and the burn contract is unset, so the voucher path is dormant but the owner can re-enable a type.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: none; the check is a raw recover compared with the stored address (lines 107-108).
- Ruled out: A fixed gas amount on the recovery: the library call forwards all remaining gas to the precompile, so a price change alone does not fail the mint.
- Ruled out: A rated signature finding: the voucher is checked in the same call that uses it, so nothing is re-checked later against a migrated signer.
- Ruled out: A direct path that survives the migration: the owner-only mintAdmin (line 86) mints without a voucher, but the signer itself can do nothing by direct call, and mintAdmin skips the per-wallet claim guard.
- Ruled out: The signed path closed for good: it is dormant (all four types off) but the owner's setMintActive (line 173) can re-enable a type, and 666 of 2,600 tokens leave room.
- Ruled out: The operator filter for transfers and approvals reads a registry and checks no signature; the burn function takes only a call from a stored burn address (unset) and no signature.
- Ruled out: The mint's msg.sender == tx.origin gate (line 62): not filed on its own; an account with code can still be tx.origin.
- Ruled out: Wrong code or another copy: the checks run at this address's verified source, and the code family holds this one address.
- Ruled out: No real transaction of this family is known to fail under the change on its sender's gas limit (no replays are listed for it).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
