---
id: metasphere-ae619f94-rotate-signer-before-migrating
format: 2
title: MetaSphere presale passes fail if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  name: MetaSphere
  code: verified
  code_url: https://etherscan.io/address/0xae619f94d35328b4c15d235d45ac72ebdeca93f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
value:
  usd: 722
  whose: operator
  basis: held
activity:
  txs_90d: 35
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account takes real code, if the presale
  reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  file: MetaSphere.sol
  lines:
  - 1115
  - 1125
  has: signerAddress ==
  says: the pass, a signature over the caller's address, is recovered with ecrecover and compared with the stored
    signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  file: MetaSphere.sol
  line: 1153
  has: require(isValidAccessMessage(v, r, s), "Not whitelisted.");
  says: preSaleMint refuses a buyer whose pass does not recover the signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  file: MetaSphere.sol
  lines:
  - 1088
  - 1090
  has: function setSignerAddress(address addr) external onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen
  source: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  file: MetaSphere.sol
  lines:
  - 1092
  - 1098
  has: function setPublicSaleStart(uint32 timestamp) public onlyOwner {
  says: the owner moves the presale and public sale start times
  for:
  - evidence-2
  - what
- id: window
  source: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  file: MetaSphere.sol
  lines:
  - 1100
  - 1104
  has: publicSaleStart > block.timestamp;
  says: the presale runs only before the public sale starts
  for:
  - what
- id: withdraw
  source: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  file: MetaSphere.sol
  lines:
  - 1187
  - 1208
  has: function withdraw() external onlyOwner {
  says: the ETH held is sale proceeds that the owner pays out to four fixed team addresses
  for:
  - whose
- id: signer-slot
  storage: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  slot: '0x4'
  is: '0x00000000000000000000000098eb87ddbc85b2720fc0a89a7aad2f42480e823d'
  says: the stored signer is 0x98eb87ddbc85b2720fc0a89a7aad2f42480e823d
  for:
  - what
- id: signer-code
  code: '0x98eb87ddbc85b2720fc0a89a7aad2f42480e823d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  fn: owner()(address)
  is: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  says: the owner who can replace the signer and move the sale dates
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  min: 394
  says: the owner has sent 394 transactions, so its key is live
  for:
  - justification
  - what
- id: presale-off
  call: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  fn: preSaleIsActive()(bool)
  is: false
  says: the presale is not active at the block
  for:
  - what
- id: pubstart
  call: '0xae619f94d35328b4c15d235d45ac72ebdeca93f9'
  fn: publicSaleStart()(uint32)
  is: 1643310000
  says: the public sale, which ends the presale, started on 2022-01-27
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae619f94, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaSphere (verified): the presale mints only with a pass whose ECDSA recovery equals the stored
    signerAddress (no ERC-1271), and the owner (no code, 394 transactions) can replace it with setSignerAddress.
    A signer that takes real code makes a reopened presale refuse every pass until then: a migration notice (PQ-17),
    re-rated from the old LOW to INFORMATIONAL, impact liveness. Dormant: the presale closed on 2022-01-27; the
    owner can reopen it by moving the sale dates. The 0.4 ETH is sale proceeds only the owner can pay out (operator).
    The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint (MetaSphere.sol:1153) needs ecrecover to return signerAddress, an EOA; the live owner can rotate it (setSignerAddress, 1088) and reopen the presale (1092-1098)."
  claims: "b987114e19e3759998b05c84a5dd919ef45a89bc61b33e9db6d3c92d96feeb06"
related: []
---

## What happens

Meta Sphere's presale mints only for buyers holding a pass signed by one stored key, checked with ECDSA. The presale has been closed since January 2022; the owner can reopen it. If the signer's account takes real code, a reopened presale refuses every pass until the owner sets a new key.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xae619f94d35328b4c15d235d45ac72ebdeca93f9#code) recovers the buyer's pass with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0xf312133fe779fe8a2e2e66198fa3075dbab66b27) can replace the signer with setSignerAddress and reset the sale dates.

## Reviewer notes

### Mechanism

preSaleMint (lines 1146-1162) requires preSaleIsActive (preSaleStart <= now < publicSaleStart, lines 1100-1104) and isValidAccessMessage (lines 1110-1126), which recovers an eth_sign signature over keccak256(msg.sender) with ecrecover and compares it with signerAddress (storage slot 4, 0x98eb...823d at the block, an account with no code and nonce 0). Under EIP-8151 a signer with real code recovers nothing, so every pass fails with 'Not whitelisted.'. setSignerAddress (onlyOwner, lines 1088-1090) replaces the key; setPreSaleStart and setPublicSaleStart (onlyOwner) move the sale window. The owner is an account without code that has sent 394 transactions. The publicSaleMint path and the owner's batchMint mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidAccessMessage has none (lines 1110-1126).
- Ruled out: path closed for good: the presale is inactive at the block (publicSaleStart 1643310000 is past), but the owner, an account without code with nonce 394, can move preSaleStart and publicSaleStart (lines 1092-1098); totalSupply 1466 is below the presale cap 4444.
- Ruled out: the key unset or already a contract: slot 4 holds 0x98eb87ddbc85b2720fc0a89a7aad2f42480e823d, which has no code at the block.
- Ruled out: a failure with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, and the scan found no constant gas.
- Ruled out: a forged pass if ecrecover returns nothing: the stored signer is not zero, so address(0) never matches.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
