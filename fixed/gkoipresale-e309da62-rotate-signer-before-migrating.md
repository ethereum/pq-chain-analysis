---
id: gkoipresale-e309da62-rotate-signer-before-migrating
format: 2
title: GKoi presale validator must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves to real code; an admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  name: GKoiPresale
  code: verified
  code_url: https://etherscan.io/address/0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the validator role to a new key with grantRole before moving a validator's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  file: src/GKoiPresale.sol
  lines:
  - 96
  - 97
  has: 'require(hasRole(VALIDATOR_ROLE, signer), "GKoiPresale: Invalid signature");'
  says: buyPresale recovers the signer and requires it to hold the validator role
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  file: src/GKoiPresale.sol
  line: 133
  has: return ECDSA.recover(hash, _signature);
  says: the signer is recovered with ECDSA only
  for:
  - what
- id: grant
  source: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  lines:
  - 144
  - 146
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant a role to a new key
  for:
  - action
  - justification
- id: roleadmin
  call: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the validator role is administered by the default admin role
  for:
  - action
  - justification
- id: paused
  call: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  fn: paused()(bool)
  is: 'false'
  says: the presale is not paused at the block
  for:
  - what
- id: avail
  call: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  fn: getAvailableTokenIds()(uint256[])
  is: []
  says: no NFTs are listed for sale at the block
  for:
  - evidence-2
  - what
- id: nftbal
  call: '0x39fc204055262b743ab0641f5599c55c8c1ecea8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  is: '0'
  says: the presale holds no GKoi Battlecards NFTs
  for:
  - evidence-2
  - what
- id: deposit
  source: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  file: src/GKoiPresale.sol
  line: 59
  has: function depositAssets(uint256[] calldata tokenIds) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin can deposit NFTs to refill the sale
  for:
  - what
- id: val
  call: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xb759d3f9520ce94b91138c9cc27431e70dcdd40f'
  is: true
  says: 0xb759d3f9 holds the validator role
  for:
  - notes
- id: valcode
  code: '0xb759d3f9520ce94b91138c9cc27431e70dcdd40f'
  is: empty
  says: the validator account has no code
  for:
  - notes
- id: admin1
  call: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x79027ce234a84a84b88aeeb9051e144b60d3e0f5'
  is: true
  says: 0x79027ce2 holds the default admin role
  for:
  - action
  - justification
- id: admin2
  call: '0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb759d3f9520ce94b91138c9cc27431e70dcdd40f'
  is: true
  says: 0xb759d3f9 also holds the default admin role
  for:
  - action
- id: admincode
  code: '0x79027ce234a84a84b88aeeb9051e144b60d3e0f5'
  is: empty
  says: the first admin account has no code
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e309da62, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GKoiPresale sells GKoi Battlecards NFTs only with an ECDSA signature from a VALIDATOR_ROLE holder;
    a validator whose account takes real code would be refused, and the default admins can grant the role to a new
    key first. Not paused but has no NFTs left to sell at the block; an admin can deposit more. PQ-17 migration
    notice, re-rated from LOW to INFORMATIONAL. Correction before the refuter: I answered the author''s open question
    on role holders from this address''s RoleGranted logs (explorer index, none revoked) and pinned them with hasRole
    calls: admins 0x79027ce2 and 0xb759d3f9, validator 0xb759d3f9, both without code; the card is confirmed. The
    refuter agreed.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyPresale requires hasRole(VALIDATOR_ROLE, ECDSA signer) (GKoiPresale.sol:96-97,133); default admins can grantRole a new validator; not paused, no NFTs listed, all read at block"
  claims: "112c4a371387f95838dba25e460c90d0fc3e46dd39755c1b7aeb456936e2f180"
related: []
---

## What happens

This presale sells GKoi Battlecards NFTs only with a buyer's ECDSA signature from a validator role holder. A validator that moves its account to real code is refused; an EIP-7702 delegation keeps working. It is not paused but has no NFTs left to sell; an admin can deposit more.

## Evidence

- [buyPresale](https://etherscan.io/address/0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc#code) recovers the signature with ECDSA and requires its signer to hold the validator role.
- [getAvailableTokenIds](https://etherscan.io/address/0xe309da6224f760f78fcdb8bd2f810c4ac478c8cc#readContract) returns an empty list: no NFTs are left for sale.

## Reviewer notes

### Mechanism

buyPresale (GKoiPresale.sol, lines 82-102) builds a ClaimMessage for msg.sender with quantity, ETH value and a deadline at most five minutes ahead, recovers the signer with OpenZeppelin ECDSA.recover (lines 129-134; ecrecover at ECDSA.sol line 152) and requires hasRole(VALIDATOR_ROLE, signer) (line 97). It then pops NFTs from _availableTokenIds and transfers them to the buyer. The constructor grants DEFAULT_ADMIN_ROLE to an owner and to the validator, and VALIDATOR_ROLE to the validator (lines 32-37). getRoleAdmin(VALIDATOR_ROLE) is the default admin role, so any default admin can grantRole or revokeRole the validator role (AccessControl.sol lines 144-161). depositAssets (lines 59-68) lets an admin refill the sale. Role holders at the block, from this address's RoleGranted logs (block 23,849,386, none revoked) read with hasRole: DEFAULT_ADMIN_ROLE is held by 0x79027ce2 and 0xb759d3f9, VALIDATOR_ROLE by 0xb759d3f9; both are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: buyPresale and _recoverAddress have none (lines 82-102, 129-134).
- Ruled out: a signature another party holds and the contract checks later: each signature expires within five minutes (line 91) and is used once (lines 92, 99), so nothing is rechecked later.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas (ECDSA.sol line 152).
- Ruled out: a direct path for buyers without a signature: none; admins can move unsold NFTs out directly with withdrawUnsoldTokens (lines 141-143), but there are none at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
