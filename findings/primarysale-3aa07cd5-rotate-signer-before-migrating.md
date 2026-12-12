---
id: primarysale-3aa07cd5-rotate-signer-before-migrating
format: 2
title: Earthmeta sale merchants must rotate their keys before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a merchant moves its account to real code; its vouchers then revert until the role moves
  to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  name: PrimarySale
  project: earthmeta
  label: 'deployed by Earthmeta: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x0b7a1408fceb951b8e4e5b427c8367f7376204ba#code
  proxy_of: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  copies: 2
  family: f36dcc404f0e2f3b109d116cd87545fc
  upgradeable: 'yes'
value:
  usd: 33
  basis: held
activity:
  txs_90d: 98
impact: liveness
action: Grant MERCHANT_ROLE to a fresh merchant key and revoke the old one before that key's account takes real
  code.
evidence_level: source
checks:
- id: proxy-code
  code: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  is: contract
  bytes: 170
  says: 'the address is a contract: a 170-byte ERC-1967 proxy'
  for:
  - notes
- id: impl
  storage: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  says: the proxy delegates to the sale implementation
  for:
  - notes
- id: settle-sel
  selector: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  fn: settle((address,uint8,uint256,uint256,string,uint256,uint256,address,uint8,address,bytes32,address,bytes32,uint256,uint256),bytes,(address,uint8,uint256,uint256,uint256,address,uint256,uint256),bytes)
  says: the implementation carries the settle entry point
  for:
  - what
- id: settle-merchant
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: project/contracts/payments/PrimarySale.sol
  line: 577
  has: _requireMerchant(_hashTypedDataV4(_hashSaleVoucher(voucher)), merchantSig);
  says: settle checks the merchant signature before anything else
  for:
  - evidence-1
- id: ecdsa
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: project/contracts/payments/PrimarySale.sol
  lines:
  - 1226
  - 1227
  has: address signer = ECDSA.recover(digest, signature); if (!hasRole(Roles.MERCHANT_ROLE, signer)) revert NotAuthorized();
  says: the merchant is recovered with ECDSA and must hold MERCHANT_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: project/contracts/payments/PrimarySale.sol
  line: 795
  has: IEarthmetaERC721(klass.collection).mint(assetId, to, uri);
  says: a settled sale mints the asset on its class collection
  for:
  - what
- id: rotate
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: access/AccessControlUpgradeable.sol
  lines:
  - 141
  - 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: grantRole adds a key to the merchant set
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: access/AccessControlUpgradeable.sol
  lines:
  - 156
  - 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: revokeRole removes a key from the merchant set
  for:
  - action
  - evidence-3
- id: role-admin
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x30e6fc300d0102d23ab89c0a2ed9eaf7d57da9d8519827239fcb86dd76b8484b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the merchant role's admin is DEFAULT_ADMIN_ROLE
  for:
  - evidence-3
- id: admin-live
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3f0447a6d6691c6f1cface729befd2827c5819d7'
  is: true
  says: an account still holds DEFAULT_ADMIN_ROLE at the block, so the merchant set can be changed
  for:
  - action
- id: role
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x30e6fc300d0102d23ab89c0a2ed9eaf7d57da9d8519827239fcb86dd76b8484b'
  - '0x97967a35d2a9737f1ad128e7d5cdc2b864e22cae'
  is: true
  says: a merchant key holds MERCHANT_ROLE at the block
  for:
  - what
- id: paused
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: class
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: classes(uint8)((address,uint8,bool,bool))
  args:
  - 1
  is:
  - '0xA3002248E38bd263214f074a3915981D93191bC2'
  - 2
  - true
  - true
  says: the Land class is enabled and bound to its collection
  for:
  - what
- id: currency
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: currencyAllowed(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: native ETH is an allowed currency at the block
  for:
  - what
- id: floor
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: minPriceFor(uint8,address)(uint256)
  args:
  - 1
  - '0x0000000000000000000000000000000000000000'
  is: '250000000000000'
  says: the Land class has a non-zero ETH floor, so a settle passes the floor gate
  for:
  - what
- id: rate
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: maxPerWindow(uint8)(uint32)
  args:
  - 1
  is: 25
  says: the Land class has a rate limit set, so the limit gate is readable
  for:
  - what
- id: used-seller
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: mintedInWindow(uint8)(uint32)
  args:
  - 1
  is: 1
  says: the Land seller-mode bucket is below its cap at the block
  for:
  - what
- id: used-platform
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: mintedInWindow(uint8)(uint32)
  args:
  - 129
  is: 0
  says: the Land platform-mode bucket is empty at the block
  for:
  - what
- id: sale-logs
  logs: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  topic: '0x2e03cfb48eba5bce5ce8289315f78ecb5d5bfac13609305e64feaa39a00769dd'
  from: 26430958
  to: 26430958
  count: 1
  says: a sale was announced by this address at block 26,430,958
  for:
  - evidence-2
  - what
- id: sale-tx
  tx: '0x8fa630754c42522f950dd723bb12398f8e51e4fbcfad0ac3eb411fbb2ae8ea0a'
  to: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  ok: true
  says: that settle transaction succeeded
  for:
  - evidence-2
  - what
- id: seller-erc1271
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: project/contracts/payments/PrimarySale.sol
  lines:
  - 679
  - 681
  has: SignatureChecker.isValidSignatureNow(auth.seller, _hashTypedDataV4(_hashSellAuth(auth)), sellerAuthSig)
  says: the seller's own authorization is checked through ERC-1271-aware SignatureChecker
  for:
  - notes
- id: team
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: project/contracts/payments/PrimarySale.sol
  line: 67
  has: '@author EarthMeta 2026.'
  says: the contract's author line names EarthMeta
  for:
  - project
- id: name-line
  source: '0x0b7a1408fceb951b8e4e5b427c8367f7376204ba'
  file: project/contracts/payments/PrimarySale.sol
  line: 125
  has: contract PrimarySale is
  says: the verified source names the contract PrimarySale
  for:
  - name
- id: merchant-code
  code: '0x97967a35d2a9737f1ad128e7d5cdc2b864e22cae'
  is: empty
  says: the merchant key holds no code at the block, so it can still sign today
  for:
  - what
- id: admin-code
  code: '0x3f0447a6d6691c6f1cface729befd2827c5819d7'
  is: empty
  says: the account holding DEFAULT_ADMIN_ROLE is an account without code, so it can send the grant
  for:
  - action
- id: class-city
  call: '0x3aa07cd56d3e46c7b8613681dc2734cf17f267d0'
  fn: classes(uint8)((address,uint8,bool,bool))
  args:
  - 0
  is:
  - '0xA97E2F92BE26015e785a82b6Ec584bfD3a2A34B7'
  - 1
  - false
  - true
  says: the City class is enabled and bound to its collection
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3aa07cd5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PrimarySale (a proxy whose implementation is verified on Sourcify; the dossier''s unverified
    read is stale) settles a sale only on a signature that recovers to a MERCHANT_ROLE holder, and the role moves
    with grantRole/revokeRole from a live DEFAULT_ADMIN_ROLE account, so the merchant key rotates before its account
    takes real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). Live at the block: not paused, classes
    enabled, rate buckets clear, a real settle at 26,430,958. Refuter agreed, including that code: verified and
    evidence_level: source match what a reader can open. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle recovers with ECDSA and requires MERCHANT_ROLE (1226-1227), the role moves via grantRole/revokeRole by a live admin, the path is live (not paused, a settle at 26,430,958); the source is an exact Sourcify match"
  claims: "af943bccdf98b5d907244d956d83cafbe3096801e1349a064727a2e7b62e8bef"
related: []
---

## What happens

City and Land NFTs are minted on a merchant-signed voucher, recovered with ECDSA against a stored role. A merchant that takes real code stops counting; an EIP-7702 delegation keeps working. At block 26,438,999 the path is live: not paused, a merchant holds the role, a sale settled at 26,430,958.

## Evidence

- settle recovers the merchant with ECDSA and requires MERCHANT_ROLE ([PrimarySale.sol, lines 1225-1228](https://repo.sourcify.dev/contracts/full_match/1/0x0b7a1408fceb951b8e4e5b427c8367f7376204ba)).
- A sale settled here at block 26,430,958 ([transaction](https://etherscan.io/tx/0x8fa630754c42522f950dd723bb12398f8e51e4fbcfad0ac3eb411fbb2ae8ea0a)).
- grantRole and revokeRole replace a merchant key, gated on the role's admin ([AccessControlUpgradeable.sol](https://repo.sourcify.dev/contracts/full_match/1/0x0b7a1408fceb951b8e4e5b427c8367f7376204ba)).

## Reviewer notes

### Mechanism

Code: the dossier's facts say unverified, but Sourcify answers exact_match for the proxy (2026-08-10) and for the implementation PrimarySale (2026-12-04); every line cited below is from that verified source. settle (PrimarySale.sol 567-572, whenNotPaused) calls _requireMerchant at 577. _requireMerchant (1225-1228) does address signer = ECDSA.recover(digest, signature) and reverts NotAuthorized unless hasRole(MERCHANT_ROLE, signer); its comment (1219-1224) says the merchant is EOA-only, identified by recovery. The merchant set is AccessControl storage: grantRole (AccessControlUpgradeable 141-143) and revokeRole (156-158) change it, gated on getRoleAdmin(MERCHANT_ROLE) = DEFAULT_ADMIN_ROLE, which 0x3f0447a6d6691c6f1cface729befd2827c5819d7 holds at the block. The seller's own signature goes through SignatureChecker.isValidSignatureNow (680), which asks a contract seller through ERC-1271, so only the merchant path is ECDSA-only. Guards read at the block: paused false; classes(1) enabled with collection 0xA3002248E38bd263214f074a3915981D93191bC2; currencyAllowed(0) true and minPriceFor(1,0) 250000000000000; maxPerWindow(1) 25 with 1 used in the seller bucket and 0 in the platform bucket; an AssetSold log and a successful settle at block 26,430,958.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the seller's own signature: SignatureChecker.isValidSignatureNow (lines 679-681) asks a contract seller through ERC-1271, so a seller with real code still sells; not this pattern.
- Ruled out: the v1 redeem door: its body is removed and it always reverts LegacyDisabled (lines 532-533), so it is closed for good and carries no signature check.
- Ruled out: a fixed gas amount for the recovery: the study's scan found no constant gas and the ECDSA library call forwards all gas.
- Ruled out: an ERC-1271 path for the merchant: _requireMerchant uses ECDSA.recover only, and the code's own comment (1219-1224) says a contract merchant makes every settle revert NotAuthorized.
- Ruled out: a dormant or closed path: not paused, a merchant key holds the role, the Land class is enabled, ETH is an allowed currency with a floor, the rate limit has room, and a sale settled at block 26,430,958.
- Ruled out: the other address running this code: this card is about this proxy alone.
- Ruled out: the per-voucher gates (buyer, deadline, payer is the caller, nonce, sold flag, parentId, level cap) are inputs of one call, not contract-wide switches: a fresh voucher passes them.
- Ruled out: the EMT reserve and oracle gates: they sit inside the PAYOUT_SELLER branch (_payParties, 874-905) and a platform-mode sale never reads them, so the merchant path stays open even with a short reserve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
