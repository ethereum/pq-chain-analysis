---
id: natgoldpresale-d48faa29-signer-upgrade-only
format: 2
title: NatGold presale stops sales if its KYC signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd48faa29ce2288be729dab7ff4502df7d97e9880'
  code: bytecode
  code_url: https://etherscan.io/address/0x0a01fbf6c343a61f1959437ed4d5733bf0135178#code
  proxy_of: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  copies: 1
  upgradeable: 'yes'
  admin: '0xacda9dba1c1863ec128b362ca26d288ec9196e6d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade to code that can replace the KYC signer before that key's account moves to real code.
evidence_level: source
checks:
- id: purchase
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: project/contracts/NatGoldPresale.sol
  line: 160
  has: requireKyc(signature, payload);
  says: purchase calls requireKyc before taking the buyer's USDT
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: project/contracts/NatGoldPresale.sol
  line: 143
  has: address recovered = ECDSA.recover(digest, signature);
  says: the KYC approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: kyc
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: project/contracts/NatGoldPresale.sol
  line: 144
  has: require(recovered == kycSigner, Unauthorized());
  says: the recovered address must equal the stored kycSigner
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: project/contracts/NatGoldPresale.sol
  line: 126
  has: kycSigner = signer;
  says: initialize writes kycSigner
  for:
  - action
  - evidence-2
  - what
- id: initonce
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: project/contracts/NatGoldPresale.sol
  line: 102
  has: external initializer {
  says: initialize can run only once
  for:
  - action
  - evidence-2
  - what
- id: authup
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: project/contracts/NatGoldPresale.sol
  line: 132
  has: function _authorizeUpgrade(address newImpl) view internal override onlyOwner { }
  says: only the owner may upgrade the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: uups
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: npm/@openzeppelin/contracts-upgradeable@5.4.0/proxy/utils/UUPSUpgradeable.sol
  lines:
  - 92
  - 95
  has: _authorizeUpgrade(newImplementation);
  says: upgradeToAndCall asks _authorizeUpgrade and then installs the new code
  for:
  - action
  - what
- id: usdtin
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: project/contracts/NatGoldPresale.sol
  line: 163
  has: usdtToken.safeTransferFrom(msg.sender, address(this), usdtAmount);
  says: the USDT the presale holds comes from buyers
  for:
  - whose
- id: refund
  source: '0x0a01fbf6c343a61f1959437ed4d5733bf0135178'
  file: project/contracts/NatGoldPresale.sol
  line: 306
  has: usdtToken.safeTransfer(user, refundAmount);
  says: unspent USDT is refunded to the buyer
  for:
  - whose
- id: phase
  call: '0xd48faa29ce2288be729dab7ff4502df7d97e9880'
  fn: phase()(uint8)
  is: 0
  says: the presale is in phase Purchase
  for:
  - what
- id: deposited
  call: '0xd48faa29ce2288be729dab7ff4502df7d97e9880'
  fn: totalUsdtDeposited()(uint256)
  is: 0
  says: no USDT has been deposited
  for:
  - what
- id: signer
  call: '0xd48faa29ce2288be729dab7ff4502df7d97e9880'
  fn: kycSigner()(address)
  is: '0x45d7d402d80b108c0ca2b6581a1c092678dab58a'
  says: the stored KYC signer
  for:
  - what
- id: signercode
  code: '0x45d7d402d80b108c0ca2b6581a1c092678dab58a'
  is: empty
  says: the KYC signer's account has no code
  for:
  - what
- id: owner
  call: '0xd48faa29ce2288be729dab7ff4502df7d97e9880'
  fn: owner()(address)
  is: '0xacda9dba1c1863ec128b362ca26d288ec9196e6d'
  says: the owner who may upgrade
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safecode
  code: '0xacda9dba1c1863ec128b362ca26d288ec9196e6d'
  is: contract
  says: the owner is a contract
  for:
  - evidence-3
  - what
- id: threshold
  call: '0xacda9dba1c1863ec128b362ca26d288ec9196e6d'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs 3 signatures
  for:
  - evidence-3
  - justification
- id: "who-sends"
  source: "0x0a01fbf6c343a61f1959437ed4d5733bf0135178"
  file: "project/contracts/NatGoldPresale.sol"
  line: 163
  has: "usdtToken.safeTransferFrom(msg.sender, address(this), usdtAmount);"
  says: "purchase acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0x0a01fbf6c343a61f1959437ed4d5733bf0135178"
  file: "project/contracts/NatGoldPresale.sol"
  lines: [282, 284]
  has: "function claimFor(address user) external {"
  says: "bought tokens and refunds are claimed without a signature"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-d48faa29, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NatGold presale proxy (implementation 0x0a01fbf6): a USDT purchase needs an approval signed by
    the stored KYC key, checked by ECDSA alone; the key is written only by initialize, so only an upgrade by the
    owner, a 3-of-6 Safe, can replace it. Re-rated from HIGH to INFORMATIONAL PQ-17 on the same root issue: sales
    stop only if the KYC key''s account takes real code (an EIP-7702 delegation keeps working); the sale is open
    but has no purchases and holds $0. Fix: upgrade to code with a key setter, or replace the key by upgrade, before
    it migrates. The refuter agreed with every part.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requireKyc (NatGoldPresale.sol:140-149) needs ECDSA.recover == kycSigner, set only in initialize (l.126); only an owner upgrade (l.132) replaces it; node: phase 0, signer EOA nonce 0, Safe threshold 3"
  claims: "768e9eb33c30851759b463f2557c1251dbcc33d69c4771b1a678847784c769ba"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: kycSigner is set once in initialize; only the owner's UUPS upgrade replaces it. A refused purchase is atomic, and claims and refunds need no signature (way-out check); nothing deposited yet."
  claims: "7faa9beed58ca18ce5f069fa6eaf47e696b042c9ab40ac6b3d0dd673d87027c8"
related: []
---

## What happens

The presale takes USDT purchases only with a KYC approval signed by its stored key; the sale is open and has no purchases yet. The key is set once at setup; only an upgrade by the owner Safe can replace it. If the key's account takes real code, sales stop. Buyers cannot make it vouch.

## Evidence

- [purchase](https://etherscan.io/address/0x0a01fbf6c343a61f1959437ed4d5733bf0135178#code) needs a signature that ECDSA recovers to kycSigner; there is no ERC-1271 path.
- [initialize](https://etherscan.io/address/0x0a01fbf6c343a61f1959437ed4d5733bf0135178#code) writes kycSigner and runs once; the owner alone may upgrade the code.
- The [owner](https://etherscan.io/address/0xacda9dba1c1863ec128b362ca26d288ec9196e6d) is a Safe with a threshold of 3.

## Reviewer notes

### Mechanism

purchase (lines 151-177) requires a positive amount and phase Purchase, then calls requireKyc (lines 140-149): it hashes the payload, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile, all gas forwarded) and requires it to equal the stored kycSigner, then requires the payload's user to be the caller and its expiry to be in the future. Only then does it pull the buyer's USDT and queue the purchase. kycSigner is written only in initialize (line 126), guarded by initializer; no other function writes it. _authorizeUpgrade is onlyOwner (line 132), so the owner, a Safe 1.4.1 with threshold 3, can upgrade the proxy through upgradeToAndCall and install code that replaces the key. At the block the proxy is in phase Purchase, the KYC signer is an account without code that has sent no transaction, and no purchase has been made. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Their way out needs no signature of it: claimFor pays bought tokens and refunds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a KYC signer with code: requireKyc uses ECDSA.recover only (lines 140-149).
- Ruled out: a key that is unset or already a contract: kycSigner is 0x45d7d402d80b108c0ca2b6581a1c092678dab58a, an account without code.
- Ruled out: a closed path: phase is 0 (Purchase) at the block; the admin can still end it with transitionSettle, but has not.
- Ruled out: a direct path: purchase is the only function that queues a purchase, and it always calls requireKyc.
- Ruled out: a break with nobody migrating: ECDSA.recover calls the precompile with all remaining gas, so no gas amount is fixed in the code.
- Ruled out: an unused address: this is the initialized proxy in use; its implementation 0x0a01fbf6c343a61f1959437ed4d5733bf0135178 disables its own initializers (line 89).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
