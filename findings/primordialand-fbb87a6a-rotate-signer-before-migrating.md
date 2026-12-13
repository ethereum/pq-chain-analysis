---
id: primordialand-fbb87a6a-rotate-signer-before-migrating
format: 2
title: NFT sale voucher signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher key's account takes real code; an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  name: PrimordiaLand
  code: verified
  code_url: https://etherscan.io/address/0x142c2f340d12b612f36ccd8da78ebc9ea07bce12#code
  proxy_of: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  copies: 1
  upgradeable: 'yes'
  admin: '0x143fc65c6fd89d738e7a6c15ab0db58ff4724b8c'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the voucher key with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  says: the proxy runs PrimordiaLand's code through its EIP-1967 implementation slot
  for:
  - notes
- id: ecdsa
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 424
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature_);
  says: the holder-mint voucher is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 425
  has: require(recoveredSigner == signer, "Unauthorized holder mint request");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: comparewl
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  lines:
  - 435
  - 437
  has: recoveredSigner == signer,
  says: the whitelist voucher is recovered with ECDSA and must equal the stored signer
  for:
  - what
- id: comparepub
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 450
  has: require(recoveredSigner == signer, "Unauthorized public mint request");
  says: the public-mint voucher must equal the stored signer
  for:
  - what
- id: rotate
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  lines:
  - 190
  - 192
  has: function setSigner(address signer_) external onlyAdmin {
  says: an admin can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyadmin
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: '@chocolate-factory/contracts/admin-manager/AdminManagerUpgradable.sol'
  line: 29
  has: require(isAdmin(msg.sender), "Not an admin");
  says: onlyAdmin admits accounts in the admin mapping
  for:
  - action
  - evidence-1
  - what
- id: whennotpaused
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 105
  has: whenNotPaused
  says: the signed holder mint runs only when not paused
  for:
  - what
- id: unpause
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 206
  has: function unpause() external onlyAdmin {
  says: an admin can unpause
  for:
  - evidence-2
  - what
- id: payment
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 379
  has: require(msg.value >= price_, "Invalid payment");
  says: buyers pay the signed price into the contract
  for:
  - whose
- id: withdraw
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  lines:
  - 214
  - 215
  has: payable(payee).transfer(address(this).balance);
  says: 'an admin sends the sale proceeds to the payee: the ETH held is the operator''s'
  for:
  - whose
- id: signerval
  call: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  fn: signer()(address)
  is: '0xe44a6e27fc594f5a1f764f4eedc312f5aed9bb00'
  says: the voucher key stored at this proxy is set
  for:
  - what
- id: signercode
  code: '0xe44a6e27fc594f5a1f764f4eedc312f5aed9bb00'
  is: empty
  says: the voucher key has no code today, so it can sign
  for:
  - what
- id: paused
  call: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  fn: paused()(bool)
  is: true
  says: the sale is paused at this block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  fn: totalSupply()(uint256)
  is: 2888
  says: '2,888 tokens were minted at this proxy: it is in use'
  for:
  - evidence-2
  - what
- id: maxsupply
  call: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  fn: maxSupply()(uint256)
  is: 8088
  says: the supply cap is 8,088
  for:
  - what
- id: keys
  call: '0x0b4dccabf3c011b168574c70d395d6133a14ddc2'
  fn: totalSupply(uint256)(uint256)
  args:
  - '1'
  is: 31
  says: 31 Primordia Keys are outstanding and are reserved against the cap, leaving room for signed mints
  for:
  - what
- id: owner
  call: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  fn: owner()(address)
  is: '0x98229a914d556728f9350d5a2401b0f8192456ba'
  says: the owner of the sale at this proxy
  for:
  - action
  - what
- id: isadmin
  call: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  fn: isAdmin(address)(bool)
  args:
  - '0x98229a914d556728f9350d5a2401b0f8192456ba'
  is: true
  says: the owner is an admin and can unpause, set the signer and raise maxSupply
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - what
- id: no1271b
  bytecode: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of the ERC-1271 selector
  for:
  - what
- id: setmax
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: '@chocolate-factory/contracts/supply/SupplyUpgradable.sol'
  line: 23
  has: function setMaxSupply(uint256 maxSupply_) external onlyAdmin {
  says: an admin can change the supply cap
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
- who: r-fbb87a6a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PrimordiaLand proxy in use (runs 0x142c2f34): the voucher mints trust one stored ECDSA signer key
    that an admin replaces with setSigner, with no ERC-1271 path: PQ-17 INFORMATIONAL. Dormant at block 26438999:
    the sale is paused and an admin (the owner is one) can unpause; 2,888 minted plus outstanding keys leave room
    under the 8,088 cap, and the signer has no code. whose operator: buyers pay into the contract and withdraw sends
    the balance to the payee. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All five signed mints require ECDSA recover == signer (PrimordiaLand.sol:424-450); setSigner/unpause are onlyAdmin, owner isAdmin, paused=true, 2,888 minted, signer has no code."
  claims: "882fdfb8c769604b6a2d6447501de940d65db75114af436529d97ce7f92a2d40"
related: []
---

## What happens

This NFT sale mints against vouchers signed by one stored key, checked with ECDSA only. At this block it is paused; an admin, such as the owner, can unpause it. If the key's account takes real code, vouchers fail until an admin replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- [Each mint voucher](https://etherscan.io/address/0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c#code) is recovered with ECDSA and must equal the stored signer; an admin replaces it with setSigner.
- [The sale](https://etherscan.io/address/0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c#readProxyContract) is paused at this block after 2,888 mints; an admin can unpause it.

## Reviewer notes

### Mechanism

The proxy runs PrimordiaLand (EIP-1967 slot). moonrunnersHolderMint, dragonhordeHolderMint, withStakedTokensMint, whitelistMint and publicMint recover an EIP-712 voucher with ECDSAUpgradeable.recover and require the stored signer (lines 424-425, 435-439, 449-450), then onlyInSupply (amount plus the Primordia Key supply against maxSupply) and whenNotPaused; payment stays in the contract and withdraw sends it to the payee. At the block the signer is set and has no code, the sale is paused, and the cap (8,088) less 2,888 minted and 31 outstanding keys leaves room, so only the pause holds the signed mints. setSigner, unpause and setMaxSupply are onlyAdmin; the owner is an admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: none in the source; recovery is ECDSAUpgradeable.recover only, and the implementation's bytecode holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a direct twin of the signed mint: paperMint is limited to three fixed Paper addresses, claim burns a Primordia Key, adminMint is the admins' own act.
- Ruled out: closed for good: paused only; the owner is an admin and can unpause, set the signer and raise maxSupply.
- Ruled out: the implementation 0x142c2f34 is a separate address with its own state; this card covers the proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
