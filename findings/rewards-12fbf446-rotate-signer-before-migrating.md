---
id: rewards-12fbf446-rotate-signer-before-migrating
format: 2
title: Quest reward vault stops paying if its signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; any signer can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  name: Rewards
  code: verified
  code_url: https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addWhitelistSigner and remove the old one before moving a signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  file: contracts/Rewards.sol
  line: 327
  has: address signer = ECDSA.recover(signedHash, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  file: contracts/Rewards.sol
  line: 330
  has: if (whitelistSigners[signer] && !usedSignatures[signature]) {
  says: the recovered address must be a whitelisted signer
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  file: contracts/Rewards.sol
  line: 185
  has: signatureCheck(questId, _msgSender(), tokenAddress, tokenIds, amounts, nonce, expiration, "withdrawERC20",
    signature);
  says: a withdrawal checks the signature first
  for:
  - what
- id: deposit
  source: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  file: contracts/Rewards.sol
  line: 89
  has: signatureCheck(questId, _msgSender(), tokenAddress, tokenIds, amounts, nonce, expiration, "depositERC20",
    signature);
  says: a deposit checks the signature first
  for:
  - what
- id: rotate
  source: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  file: contracts/Rewards.sol
  lines:
  - 289
  - 291
  has: function addWhitelistSigner(address _signer) external onlyRole(MANAGER_ROLE) {
  says: a manager adds a signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  file: contracts/Rewards.sol
  lines:
  - 293
  - 295
  has: function removeWhitelistSigner(address signer) external onlyRole(MANAGER_ROLE) {
  says: a manager removes a signer
  for:
  - action
  - evidence-2
- id: grant
  source: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  file: contracts/Rewards.sol
  line: 301
  has: _grantRole(MANAGER_ROLE, _signer);
  says: every signer added also gets the manager role
  for:
  - action
  - evidence-2
  - justification
- id: s1
  call: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  fn: whitelistSigners(address)(bool)
  args:
  - '0x571924bedd3a110c86d7d28b97922b2ad83c3e4a'
  is: true
  says: 0x5719...3e4a is a signer
  for:
  - what
- id: s2
  call: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  fn: whitelistSigners(address)(bool)
  args:
  - '0x902c2ba9e697a7e3a71dac588b57eb6f37b2c1af'
  is: true
  says: 0x902c...c1af is a signer
  for:
  - what
- id: s3
  call: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  fn: whitelistSigners(address)(bool)
  args:
  - '0x4d1e1099c9f332647ac8fea8463d85e847cd6d5c'
  is: true
  says: 0x4d1e...6d5c is a signer
  for:
  - what
- id: m1
  call: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x571924bedd3a110c86d7d28b97922b2ad83c3e4a'
  is: true
  says: 0x5719...3e4a holds the manager role
  for:
  - evidence-2
- id: m2
  call: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x902c2ba9e697a7e3a71dac588b57eb6f37b2c1af'
  is: true
  says: 0x902c...c1af holds the manager role
  for:
  - evidence-2
- id: m3
  call: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x4d1e1099c9f332647ac8fea8463d85e847cd6d5c'
  is: true
  says: 0x4d1e...6d5c holds the manager role
  for:
  - evidence-2
- id: c1
  code: '0x571924bedd3a110c86d7d28b97922b2ad83c3e4a'
  is: empty
  says: this signer has no code
  for:
  - what
- id: c2
  code: '0x902c2ba9e697a7e3a71dac588b57eb6f37b2c1af'
  is: empty
  says: this signer has no code
  for:
  - what
- id: c3
  call: '0x4d1e1099c9f332647ac8fea8463d85e847cd6d5c'
  fn: VERSION()(string)
  is: 1.3.0
  says: this signer is a Safe 1.3.0, a contract with real code
  for:
  - what
- id: paused
  call: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: added
  logs: '0x12fbf44662db95e8b9e40053766cef0c1c9cea14'
  topic: '0xa5d501ce281a3d4bc9e42f4423f9f117dcd0ea4d09ebcd151b60fb5daeab8fd0'
  from: 20403473
  to: 20403473
  count: 3
  says: the constructor whitelisted three signers at deployment
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Rewards vault takes deposits and pays withdrawals only on an ECDSA signature that recovers
    to a whitelisted signer, with no ERC-1271 path; it is not paused at block 26,438,999. A signer whose account
    moves to real code stops counting: a migration notice, INFORMATIONAL, PQ-17 (was LOW). Any signer holds the
    manager role and can add or remove signers directly, so the fix is to whitelist a new key first. One of the
    three signers set at deployment is already a Safe with real code, so it cannot sign here. Correction on the
    refuter''s objection (it was unsure whether later transactions added signers): the sentence now says the three
    signers set at deployment, which its log check backs, and the mechanism records that an explorer survey of the
    add and remove logs found no later change. The token holdings question stays open, so the card stays a candidate
    and whose stays empty.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (Rewards.sol:327-330) accepts only ECDSA.recover of a whitelisted signer; any signer holds MANAGER_ROLE to rotate (289-301); unpaused and signers read at the block"
  claims: "82fba6878f5a56b0c661de0049099e331f7f37ffab06e28c7be442c73b8616e7"
related: []
---

## What happens

Rewards deposits and withdrawals need an ECDSA signature that recovers to a whitelisted signer. Of the three signers set at deployment, two are plain accounts and one is a Safe, which has real code. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code) recovers the signature with ECDSA and accepts it if the signer is whitelisted.
- [addWhitelistSigner and removeWhitelistSigner](https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code) let any signer, which holds the manager role, change the signer list.

## Reviewer notes

### Mechanism

Every deposit and withdraw function calls signatureCheck, which requires _verifySignature (Rewards.sol 313-336): the message (chain id, quest, this contract, caller, token, ids, amounts, nonce, expiration, function name) is hashed as an eth_sign message, recovered with OpenZeppelin ECDSA.recover, and accepted when whitelistSigners[signer] is true and the signature was not used. _addWhitelistSigner (297-303) sets the flag and grants MANAGER_ROLE; addWhitelistSigner and removeWhitelistSigner are onlyRole(MANAGER_ROLE), so each signer can add a new key or remove one by a direct call, also from an account with code. The constructor (43-49) whitelists the adminWallet, devWallet and vaultWallet and grants PAUSER_ROLE to pauserWallet. At block 26,438,999 the contract is not paused; signers 0x5719...3e4a (nonce 0) and 0x902c...c1af (nonce 3, the deployer) have no code; 0x4d1e...6d5c is a Safe 1.3.0 proxy, 3 of 4 owners. An explorer survey of this address's WhitelistSignerAdded and WhitelistSignerRemoved logs from deployment to the block finds only the three additions at deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature uses ECDSA.recover only (line 327).
- Ruled out: a rated signature finding: each signature is checked in the same call that pays or deposits, carries its own expiration, and any other signer can sign a new one.
- Ruled out: a proxy or implementation: the address runs its own code, set up by its constructor, with no upgrade path.

### Questions

- Which tokens does the contract hold at the block? Its value counts ETH and priced tokens only; the ERC-20, ERC-721 and ERC-1155 it received are not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
