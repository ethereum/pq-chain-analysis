---
id: vault-12366-36c54110-rotate-signer-before-migrating
format: 2
title: Vault refuses its main or rescue key once that key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The key check fails only once a key's account moves to real code, and the admin can replace either
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  name: Vault_12366
  code: verified
  code_url: https://etherscan.io/address/0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6#code
  proxy_of: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  copies: 2
  family: 2cfd3f5ca6e9c64f9340b09095d9eb20
  upgradeable: 'no'
  admin: '0xaa2500ab62b5187649323967834a1723bbe17fa3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the main or rescue key with setMainSigner or setRescueSigner before moving that key's account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  file: 000000666.sol
  lines:
  - 260
  - 261
  has: require(signer == targetSigner, "auth fail");
  says: the recovered address must equal the stored key passed in
  for:
  - evidence-1
  - justification
  - what
- id: mainauth
  source: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  file: 000000666.sol
  line: 207
  has: mainNonce = _commonAuthCheck(mainSigner,
  says: main-key checks compare with the stored mainSigner
  for:
  - evidence-1
  - what
- id: rescueauth
  source: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  file: 000000666.sol
  line: 221
  has: rescueNonce = _commonAuthCheck(rescueSigner,
  says: rescue-key checks compare with the stored rescueSigner
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  file: 000000666.sol
  lines:
  - 355
  - 369
  has: _authCheck("ADMIN_WITHDRAW_NATIVE", bizData, sig);
  says: a withdrawal is onlyAdmin and needs the main key's signature
  for:
  - what
- id: setmain
  source: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  file: 000000666.sol
  lines:
  - 291
  - 311
  has: _authCheck("SET_SEC_SIGNER", data, sig);
  says: the admin replaces the main key with the main key's signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rescuemain
  source: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  file: 000000666.sol
  lines:
  - 338
  - 352
  has: _authRescueCheck("RESCUE_SET_SEC_SIGNER", data, sig);
  says: the admin installs a new main key with the rescue key's signature
  for:
  - evidence-3
  - justification
  - what
- id: setrescue
  source: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  file: 000000666.sol
  lines:
  - 314
  - 335
  has: _authRescueCheck("SET_RESCUE_SIGNER", data, sig);
  says: the admin replaces the rescue key with the rescue key's signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: belongs
  source: '0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6'
  file: 000000666.sol
  line: 10
  has: All tokens in this Vault and its clones belong to their legitimate Admin,
  says: the vault's tokens belong to its admin, the user it was opened for
  for:
  - whose
- id: admin
  call: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  fn: admin()(address)
  is: '0xaa2500ab62b5187649323967834a1723bbe17fa3'
  says: the admin that calls the setters
  for:
  - action
  - evidence-3
- id: mainkey
  call: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  fn: mainSigner()(address)
  is: '0x196280a8698b3215af96277f53a17f0aa159ba00'
  says: the stored main key
  for:
  - evidence-2
  - what
- id: rescuekey
  call: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  fn: rescueSigner()(address)
  is: '0xd0b2f2f85c996e7b945d6a3eea20182ebfae306b'
  says: the stored rescue key
  for:
  - evidence-2
  - what
- id: maincode
  code: '0x196280a8698b3215af96277f53a17f0aa159ba00'
  is: empty
  says: the main key's account has no code
  for:
  - evidence-2
- id: rescuecode
  code: '0xd0b2f2f85c996e7b945d6a3eea20182ebfae306b'
  is: empty
  says: the rescue key's account has no code
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  is: '0'
  says: the vault holds no ETH
  for:
  - evidence-2
- id: init
  call: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  fn: initialized()(bool)
  is: 'true'
  says: the vault was initialized; the entry signature is spent
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36c54110, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: vault 12366 admin withdrawals and key changes need stored main/rescue key
    signatures; the admin can replace each key; what-1 and evidence-3 narrowed after the refuter''s objections,
    refuter re-checked and agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vault refuses its main or rescue key once that key's account takes real code: all 15 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card c"
  claims: "3c66af3fa292787e5c9c6fb33cb4d9f75ff63364cab50368b88aac795bad9e00"
related: []
---

## What happens

Withdrawals from this vault need its admin and an ECDSA signature of its stored main key; the admin's key changes need a stored key's signature too. If a key's account moves to real code, that key stops counting until it is replaced; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6#code) recovers each signature with ECDSA and requires the stored main or rescue key.
- The [vault](https://etherscan.io/address/0x36c54110936d18ecb11ddd1aaad73e1488888800) holds no ETH; its main and rescue keys are set, and neither key's account has code.
- A [rescue key signature](https://etherscan.io/address/0xe7ddc6fccceb89b1e54e288e3b3e5f2bb22f30e6#code) lets the admin install a new main key, and the admin replaces each key with that key's own signature.

## Reviewer notes

### Mechanism

Every signed function goes through _commonAuthCheck (lines 236-265): it builds an EIP-712 digest, recovers it with ECDSAUpgradeable.recover and requires the result to equal the stored target key (line 261). _authCheck uses mainSigner (line 207); _authRescueCheck uses rescueSigner (line 221). Withdrawals (AdminWithdrawNative, AdminWithdrawErc20, AdminWithdrawErc223) and adminCallExternal are onlyAdmin and use the main key. When the admin calls, setMainSigner needs the main key, rescueSetMainSigner (lines 338-352) installs a new main key on a rescue key signature, and setRescueSigner (lines 314-335) needs the rescue key. The admin is msg.sender, not a recovered key, so an admin account with real code still calls. At the block mainPasswordNonceSwitch is false, so keys do not rotate automatically. If the main key moves to real code, withdrawals stop until the rescue key installs another.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The entry signature: initialize (lines 135-164) recovers the user's own signature once, from the factory, under initializer; initialized() is true at the block, so that path is closed and the stored keys are what the vault trusts now.
- Ruled out: An ERC-1271 or code-size path for a key with code: _commonAuthCheck has none (lines 236-265).
- Ruled out: Two admin transactions (0x0b5e5735... adminCallExternal, 0xd7b7fc05... setRescueSigner) revert in the EIP-8151 replay with no key migrated, near their tight gas limits; the recovery forwards all gas, so this belongs to this address's sender-gas-limits row, not to this notice.
- Ruled out: The family has 2 addresses; the other copy is not in the dossier and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read: the rescue key installs a new main key, another key (#6053 step 2), and losing the rescue key costs only the vault's holder: covered, and it returns to fixed/.
