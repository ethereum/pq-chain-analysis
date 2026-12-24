---
id: wickedaliens-fff89883-fixed-signer
format: 2
title: NFT voucher sale stops for good if its minter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfff89883ececde272485db1aa68f555698df1188'
  name: WickedAliens
  code: verified
  code_url: https://etherscan.io/address/0xfff89883ececde272485db1aa68f555698df1188#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c4a0724dc884076b9196fff7606623409613adf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the minter account free of real code while vouchers are redeemed, or move the sale to a new contract
  first.
evidence_level: source
checks:
- id: redeem
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  lines:
  - 213
  - 217
  has: function redeem(
  says: anyone can call redeem with vouchers and pay for them
  for:
  - what
- id: recover
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  line: 359
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signer is recovered with ECDSA from the EIP-712 digest
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 branch
  for:
  - evidence-1
- id: minter-check
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  line: 289
  has: hasRole(MINTER_ROLE, signer),
  says: the recovered signer must hold the minter role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-grant
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  line: 71
  has: _setupRole(MINTER_ROLE, minter);
  says: the constructor grants the minter role; it is the contract's only role grant
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-admin
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: granting a role needs that role's admin role
  for:
  - evidence-2
  - justification
  - what
- id: default-admin
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 57
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: a role with no admin set is administered by role 0x00, which the contract never grants
  for:
  - evidence-2
  - what
- id: sold-out-guard
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  line: 280
  has: getNextTokenID() <= MAX_PUBLIC_RANGE,
  says: a voucher redeems only while the next id is within the public range
  for:
  - what
- id: presale-guard
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  line: 294
  has: if (getNextTokenID() > presaleLimit) {
  says: during the presale, ids above presaleLimit cannot be redeemed
  for:
  - what
- id: proceeds
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  line: 235
  has: pendingWithdrawals += msg.value;
  says: the ETH it holds is buyers' payments, sale proceeds
  for:
  - notes
- id: withdraw-to
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  line: 240
  has: require(_msgSender() == withdrawalAddress, "Unauthorized withdrawal");
  says: only the operator's withdrawal address takes the proceeds out, with no signature
  for:
  - notes
- id: minter-holds
  call: '0xfff89883ececde272485db1aa68f555698df1188'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1c4a0724dc884076b9196fff7606623409613adf'
  is: true
  says: the constructor's minter still holds the minter role
  for:
  - action
  - evidence-3
  - what
- id: minter-code
  code: '0x1c4a0724dc884076b9196fff7606623409613adf'
  is: delegation
  says: the minter's account holds an EIP-7702 delegation, not real code, so it signs today
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  for:
  - evidence-3
  - what
- id: next-id
  call: '0xfff89883ececde272485db1aa68f555698df1188'
  fn: currentTokenID()(uint256)
  is: 76
  says: 76 tokens minted through vouchers; the next id is 77
  for:
  - what
- id: public-cap
  call: '0xfff89883ececde272485db1aa68f555698df1188'
  fn: MAX_PUBLIC_RANGE()(uint256)
  is: 8800
  says: the public range cap is 8,800, above the next id
  for:
  - what
- id: presale-on
  call: '0xfff89883ececde272485db1aa68f555698df1188'
  fn: presaleStatus()(bool)
  is: false
  says: the presale is over, so presaleLimit does not stop redemptions
  for:
  - what
- id: increment
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: Wicked.sol
  line: 307
  has: _incrementTokenId();
  says: the counter rises with each voucher redemption
  for:
  - what
- id: who-sends
  source: '0xfff89883ececde272485db1aa68f555698df1188'
  file: 'Wicked.sol'
  line: 213
  has: 'function redeem('
  says: 'redeem does not test its sender: any account can send it with the signature'
  for:
  - what
  - justification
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
- who: r-fff89883, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WickedAliens: vouchers must be signed by the MINTER_ROLE holder, granted only in the constructor;
    no admin role is ever granted, so no function adds or replaces the minter: fixed-signer, not a signer to rotate
    (moved from rotate-signer-before-migrating). PQ-17 migration notice, INFORMATIONAL (was LOW), impact liveness;
    the sale is live at the block and the minter holds an EIP-7702 delegation. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _redeem requires hasRole(MINTER_ROLE, ECDSA signer) (288-291); the only grant is the constructor's and no admin exists; next id 77 under 8,800, presale off"
  claims: "8dec458a237306d1261a78932204097ca64e57eb8778175697c15e47d42c3806"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "6b7ef08892b3917190c6e45b2cc79cf3df2bd79244fad60d186cab028e324911"
related: []
---

## What happens

Buyers mint these NFTs with vouchers the minter signs with ECDSA. No function can add a minter: nobody holds the role that grants it. If the minter's account takes real code, vouchers stop for good and buyers can't make it vouch. The sale is open: 76 of 8,800 public tokens are minted.

## Evidence

- [_redeem](https://etherscan.io/address/0xfff89883ececde272485db1aa68f555698df1188#code) recovers the voucher's signer with ECDSA and requires it to hold the minter role.
- The [constructor](https://etherscan.io/address/0xfff89883ececde272485db1aa68f555698df1188#code) grants the minter role once; another needs the default admin role, which the contract never grants.
- The minter [0x1c4a…3adf](https://etherscan.io/address/0x1c4a0724dc884076b9196fff7606623409613adf) holds the role at the block; its account holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

redeem (Wicked.sol 213-236) calls _redeem per voucher (274-315): it requires the next token id within MAX_PUBLIC_RANGE (279-282), recovers the EIP-712 voucher signer with ECDSA.recover (_verify, 353-360) and requires hasRole(MINTER_ROLE, signer) (288-291). While the presale is on, ids above presaleLimit revert (294-299); after both sale flags end, presale vouchers revert (302-304). It then mints to the redeemer; payment must cover the voucher prices (231-234). MINTER_ROLE is granted only in the constructor (line 71). grantRole needs the role's admin (AccessControl 130), which is the default admin role 0x00; the contract never grants it and never sets another admin, so no one can add or replace a minter. At the block the presale is off, so presaleLimit does not apply, and the next id 77 is within 8,800: the path is live. The minter's account is an EIP-7702 delegation, which still recovers under the change. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a minter with code: _verify uses ECDSA.recover only, and no isValidSignature call exists in the source.
- Ruled out: A direct twin: ownerMint (182-193) mints only to the withdrawal address and only above MAX_PUBLIC_RANGE, so buyers have no plain-call path; not a signed shortcut.
- Ruled out: A signature re-checked after others relied on it: the buyer pays in the same call that checks the voucher.
- Ruled out: Locked funds: sale proceeds leave by withdraw (239-249), a plain call by the withdrawal address with no signature.
- Ruled out: A proxy or implementation-only address: the minter role and the sale counter are read at this address itself.
- Ruled out: A closed path: the minter holds its role and its account has no real code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
