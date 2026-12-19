---
id: ninjadaoentertainmentpassport-14797927-rotate-signer-before-migrating
format: 2
title: Paused passport mint stops if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  name: NinjaDaoEntertainmentPassport
  code: verified
  code_url: https://etherscan.io/address/0x14797927532dc29abda5d1b82b41fbd1fdd22417#code
  copies: 1
  upgradeable: 'no'
  admin: '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: mintfn
  source: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  file: contracts/NinjaDaoEntertainmentPassport.sol
  lines:
  - 68
  - 72
  has: isValidSignature(_tokenId, _signature)
  says: mint is payable and requires the pause off, a priced token, enough ETH and a valid signature
  for:
  - what
- id: recover
  source: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  file: contracts/NinjaDaoEntertainmentPassport.sol
  lines:
  - 55
  - 56
  has: require(recoveredAddress == signer, "Invalid Signature");
  says: the signed message is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ozrecover
  source: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 90
  - 94
  has: _throwError(error);
  says: OpenZeppelin recover reverts when no address is recovered
  for:
  - what
- id: setsigner
  source: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  file: contracts/NinjaDaoEntertainmentPassport.sol
  lines:
  - 123
  - 124
  has: function setSigner(address _value) external onlyRole(ADMIN) {
  says: an ADMIN role holder can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: unpause
  source: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  file: contracts/NinjaDaoEntertainmentPassport.sol
  lines:
  - 137
  - 138
  has: function unpause() public onlyRole(ADMIN) {
  says: an ADMIN role holder can lift the pause
  for:
  - what
- id: adminrole
  call: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e000000000000000000000000000000000000000000000000000000'
  - '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
  is: true
  says: the owner holds the ADMIN role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  code: '0x630f461cf7aab18c5b7a7e16083b49a1ea93a10b'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: paused
  call: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: mintpaused
  call: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  fn: mint(uint256,bytes)
  args:
  - 1
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Pausable: paused'
  says: a mint attempt at the block reverts because the contract is paused
  for:
  - what
- id: withdrawslot
  storage: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  slot: 6
  is: '0x0000000000000000000000005a3a1da08439cbea70f5e478f80f416b3ba0e501'
  says: slot 6 holds withdrawAddress, which anchors the layout before the signer
  for:
  - notes
- id: withdrawget
  call: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  fn: withdrawAddress()(address)
  is: '0x5a3a1da08439cbea70f5e478f80f416b3ba0e501'
  says: the withdrawAddress getter returns the value in slot 6
  for:
  - notes
- id: signer
  storage: '0x14797927532dc29abda5d1b82b41fbd1fdd22417'
  slot: 7
  is: '0x000000000000000000000000336059fba515721b0af1397de22bb13ee6c6a5e6'
  says: slot 7, the private signer after withdrawAddress, holds a set key
  for:
  - what
- id: signercode
  code: '0x336059fba515721b0af1397de22bb13ee6c6a5e6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-14797927, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ninja DAO Entertainment Passport: paid mints need an ECDSA signature of one stored signer (slot 7,
    no code, nonce 0, presumed live); minting is paused at the block but the live owner, who holds ADMIN, can unpause
    and replace the signer with setSigner. Migration notice, PQ-17, INFORMATIONAL (re-rated from the study''s LOW),
    path dormant. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs ECDSA recover == stored signer (lines 48-58, 68-76); setSigner and unpause are ADMIN, held by the codeless owner; paused true and mint reverts: dormant, reopenable"
  claims: "f838868d80b68e16847d89b713cc931e02a1948f80b32b1a206edd46eb272218"
related: []
---

## What happens

Buyers mint this ERC-1155 passport by paying and showing an ECDSA signature from one stored signer key. Minting is paused at this block; the owner holds the admin role, which can unpause it. If the signer's account takes real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x14797927532dc29abda5d1b82b41fbd1fdd22417#code) recovers the buyer's mint signature with ECDSA and requires the stored signer.
- [setSigner](https://etherscan.io/address/0x14797927532dc29abda5d1b82b41fbd1fdd22417#code) lets an account with the admin role replace the signer.

## Reviewer notes

### Mechanism

mint (lines 68-76) runs whenNotPaused, tokenExists (mintCosts > 0), enoughEth and isValidSignature. isValidSignature (lines 48-58) hashes msg.sender, the token id and the current day, recovers it with OpenZeppelin 4.7.3 ECDSA.recover (reverts when nothing is recovered) and requires the private signer in slot 7. Under EIP-8151 a signer account with real code recovers nothing, so every signed mint reverts. setSigner (line 123) is onlyRole(ADMIN); grantRole and revokeRole (lines 142-147) are onlyOwner. At the block: paused is true (slot 4, byte 20), token ids 1-4 cost 0.022 ETH, mintLimitPerTerm is 1 with 1 left today, signer is 0x336059fba515721b0af1397de22bb13ee6c6a5e6 (an account without code, nonce 0), owner 0x630f...a10b is an account without code (nonce 264) and holds ADMIN. Slot 7 is placed between withdrawAddress (slot 6, matches its getter) and mintLimitPerTerm (slot 8).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature compares the recovered address only (lines 48-58).
- Ruled out: a closed path: the pause is lifted by unpause (line 137-139), callable by the ADMIN role the live owner holds.
- Ruled out: a direct path for buyers: airdrop (lines 77-83) mints without a signature but is ADMIN only.
- Ruled out: an unset key: slot 7 holds a nonzero signer address.
- Ruled out: a rated issue: nothing breaks under EIP-8151 unless the signer's account takes real code; no fixed gas amount (OpenZeppelin recover uses the ecrecover builtin).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
