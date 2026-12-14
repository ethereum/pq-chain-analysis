---
id: proxy-808e27b5-rotate-signer-before-migrating
format: 2
title: Commoners mint signers must rotate keys before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint is closed now; reopened, it counts only listed signers, whose list the admin can change.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x808e27b53ff68fbee8eddcd4119525c8485caa5c'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x808e27b53ff68fbee8eddcd4119525c8485caa5c#code
  copies: 2
  family: b6fc0488cd1b27302f225800ffcd137b
  admin: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Authorise a new signing key with setAuth before an authorised signer's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x808e27b53ff68fbee8eddcd4119525c8485caa5c'
  fn: name()(string)
  is: Commoners
  says: the contract reports its name
  for:
  - what
- id: impl
  storage: '0x808e27b53ff68fbee8eddcd4119525c8485caa5c'
  slot: '0x0'
  is: '0x000000000000000000000000ccd75706e0fc21a7de7238ab0caf3322f8008099'
  says: the proxy's first slot holds the address whose code runs
  for:
  - what
- id: wlcall
  source: '0xccd75706e0fc21a7de7238ab0caf3322f8008099'
  file: Commoners.sol
  has: require(isValidSignature(msg.sender, signature), "invalid signature");
  says: whitelistMint requires a valid signature
  line: 1779
  for:
  - evidence-1
  - what
- id: recover
  source: '0xccd75706e0fc21a7de7238ab0caf3322f8008099'
  file: Commoners.sol
  has: address signer_ = hash.toEthSignedMessageHash().recover(signature);
  says: the signer is recovered with ECDSA
  line: 1790
  for:
  - evidence-1
  - justification
  - what
- id: authmap
  source: '0xccd75706e0fc21a7de7238ab0caf3322f8008099'
  file: Commoners.sol
  has: return auth[signer_];
  says: the recovered signer must be in the authorised list, with no ERC-1271 call
  line: 1791
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xccd75706e0fc21a7de7238ab0caf3322f8008099'
  file: Commoners.sol
  has: require(saleStatus == 1, "wl is not active");
  says: whitelistMint needs sale status 1
  line: 1777
  for:
  - justification
  - what
- id: sale
  call: '0x808e27b53ff68fbee8eddcd4119525c8485caa5c'
  fn: saleStatus()(uint8)
  is: 3
  says: the sale status reads 3, not 1
  for:
  - justification
  - what
- id: setsale
  source: '0xccd75706e0fc21a7de7238ab0caf3322f8008099'
  file: Commoners.sol
  has: function setSaleStatus(uint8 status_) public {
  says: the sale status can be set to any value
  lines:
  - 1699
  - 1702
  for:
  - what
- id: setsaleguard
  source: '0xccd75706e0fc21a7de7238ab0caf3322f8008099'
  file: Commoners.sol
  has: require(msg.sender == admin, "not admin");
  says: only the admin sets it
  line: 1700
  for:
  - what
- id: setauth
  source: '0xccd75706e0fc21a7de7238ab0caf3322f8008099'
  file: Commoners.sol
  has: function setAuth(address add, bool isAuth) external {
  says: the authorised list can be changed
  lines:
  - 1734
  - 1737
  for:
  - action
  - justification
- id: setauthguard
  source: '0xccd75706e0fc21a7de7238ab0caf3322f8008099'
  file: Commoners.sol
  has: require(msg.sender == admin);
  says: only the admin changes the list
  line: 1735
  for:
  - action
- id: admin
  call: '0x808e27b53ff68fbee8eddcd4119525c8485caa5c'
  fn: admin()(address)
  is: '0x77E4F140C21C50eFDD763A9c0da17785EC9dDeB9'
  says: the admin address
  for:
  - action
  - what
- id: admincode
  code: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  is: empty
  says: the admin account has no code
  for:
  - action
- id: adminnonce
  nonce: '0x77e4f140c21c50efdd763a9c0da17785ec9ddeb9'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner or admin can replace; the signer''s account state and the live/dormant/closed state are stated from checks;
    refuter agreed, no objections (808e27b5: the refuter was unsure only because the authorised-signer list cannot
    be enumerated through the gateway).'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (Commoners.sol:1777-1791) needs saleStatus==1 (reads 3), recovers via ECDSA and requires auth[signer]; only the admin can reopen or setAuth."
  claims: "0e729d8bdfbe30f01f644a943cb41e1c542d012f3bcac33e4bdf90b867dd111f"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All fourteen checks re-ran clean at block 26438999, state read through the proxy and source from the implementation 0xccd7...8099 (slot 0). The signature path is real and has no other branch: whitelistMint (1779) requires isValidSignature, which recovers with bare ecrecover (1790) and returns auth[signer_] (1791), no ERC-1271 call. Mint is closed now (saleStatus 3, gate needs 1) and only the admin can reopen it (setSaleStatus, 1700) or change the list (setAuth, 1735); the admin 0x77e4...eb9 is a live EOA (nonce 340). The earlier refuter hesitation about not enumerating the auth mapping does not touch this card: the action is to authorise a new key with setAuth before a known signer's account takes code, which the project can do for its own keys without reading the mapping on chain. Nothing is taken or locked; a reopened presale would just refuse migrated signers. INFORMATIONAL migration-notice fits PQ-17."
  claims: "0e729d8bdfbe30f01f644a943cb41e1c542d012f3bcac33e4bdf90b867dd111f"
related: []
---

## What happens

Commoners checks a whitelist mint by recovering the signer with ECDSA and requiring that signer to be in its authorised list. A signer whose account takes real code stops being recovered. Mint is closed now; the admin can reopen it.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xccd75706e0fc21a7de7238ab0caf3322f8008099#code) accepts a signature only if its recovered signer is authorised.

## Reviewer notes

### Mechanism

wlcall: whitelistMint requires isValidSignature. recover and authmap: the signer is recovered with ECDSA and looked up in the auth list; no other branch. gate and sale: whitelistMint needs sale status 1, which reads 3. setsale and setsaleguard: only the admin sets it. setauth and setauthguard: only the admin changes the list. admin and admincode: the admin has no code and has sent transactions. impl: the proxy delegates to this code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: recover and authmap show the recovered address is looked up directly in the list, with no call to the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
