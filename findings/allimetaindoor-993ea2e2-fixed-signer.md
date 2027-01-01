---
id: allimetaindoor-993ea2e2-fixed-signer
format: 2
title: AlliMetaIndoor's signed mints stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  name: AlliMetaIndoor
  code: verified
  code_url: https://etherscan.io/address/0x993ea2e2203c3e3f1c44018b270298035f2ece4d#code
  copies: 4
  family: 'ac0583cc6fe44cc8d14ee0df9867d79b'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the mint signer key''s account free of real code: no function can replace that key, so a new key needs
  a new deployment.'
evidence_level: source
checks:
- id: recover
  source: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  file: AlliMetaIndoor.sol
  line: 1861
  has: return (ItemSigner == recoverSigner( message, _sig ));
  says: the recovered address must equal the stored ItemSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  file: AlliMetaIndoor.sol
  line: 1846
  has: return ecrecover(message, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: signer-const
  source: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  file: AlliMetaIndoor.sol
  line: 1681
  has: ItemSigner = address(0x3244C695758e077422DDB30Ec229595A6A92DC04);
  says: the constructor sets the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  slot: '0x13'
  is: '0x0000000000000000000000003244c695758e077422ddb30ec229595a6a92dc04'
  says: the signer stored at the block is still the one set at deployment
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x3244c695758e077422ddb30ec229595a6a92dc04'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: mint-sig
  source: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  file: AlliMetaIndoor.sol
  line: 1702
  has: require(verify_signer( hash,_total,_address,_amount,_expiry,_nonce,_sig), "sign error");
  says: mint requires the signer's signature
  for:
  - evidence-1
  - what
- id: spentmint-sig
  source: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  file: AlliMetaIndoor.sol
  line: 1737
  has: require(verify_signer( hash,_total,_address,_amount,_expiry,_nonce,_sig), "sign error");
  says: spentmint requires the signer's signature
  for:
  - evidence-1
  - what
- id: supply
  call: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token exists at the block
  for:
  - what
- id: cap
  call: '0x993ea2e2203c3e3f1c44018b270298035f2ece4d'
  fn: MAX_SUPPLY()(uint256)
  is: '10000'
  says: the mint cap is 10,000 at the block
  for:
  - what
- id: "who-sends"
  source: "0x993ea2e2203c3e3f1c44018b270298035f2ece4d"
  file: "AlliMetaIndoor.sol"
  line: 1721
  has: "_mint(msg.sender, tokenId);"
  says: "mint acts for its sender: minters send it with the signature"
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
- who: r-993ea2e2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17, issue fixed-signer: AlliMetaIndoor''s mint and spentmint accept only a plain
    ECDSA signature from ItemSigner, which the constructor sets and no function replaces; setGovernance does not
    change it.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ItemSigner is set only in the constructor (line 1681), slot 0x13 still holds it, and mint/spentmint require its ecrecover signature (lines 1702, 1737, 1846, 1861); no other path mints."
  claims: "864f2b9973be7a5ce1fbc822fc68ad495b40c5a172533733fed27a6a49712507"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed mint needs a constructor-set ItemSigner, no setter or direct mint path; refused act is a mint; nothing held behind the signature; checks ok"
  claims: "8b0dce6f3fbec22bb99a22c70292035e1d16cda667cba398101e7cd9cc1b47c0"
related: []
---

## What happens

AlliMetaIndoor mints an NFT to a caller who shows an ECDSA signature from one signer key set at deployment, which no function can replace. If that key's account takes real code, signed mints stop. Minters cannot make it vouch. One token is minted at the block, of a cap of 10,000.

## Evidence

- [mint and spentmint](https://etherscan.io/address/0x993ea2e2203c3e3f1c44018b270298035f2ece4d#code) require a signature of the signer written into the contract at deployment.

## Reviewer notes

### Mechanism

mint (line 1697) and spentmint (line 1732) each require verify_signer (lines 1702, 1737). verify_signer packs the contract address, hash, ErcToken, total, msg.sender, expiry, nonce and the address/amount pairs, applies the eth_sign prefix, and requires ItemSigner == recoverSigner(...) (line 1861); recoverSigner splits a 65-byte signature and calls ecrecover (line 1846). ItemSigner is a private storage variable written only in the constructor (line 1681) to 0x3244C695758e077422DDB30Ec229595A6A92DC04; slot 19 holds that address at the block, and that account has no code and has sent 46 transactions. No function writes ItemSigner and the contract is not a proxy, so a new key needs a new deployment. After the signature check, mint and spentmint check the nonce, the cap (MAX_SUPPLY 10,000; totalSupply 1 at the block) and the hash, then call the open wallet for each address/amount pair when ErcToken is set, and mint to the caller. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: the old row's claim that a function replaces the key: ItemSigner is written only in the constructor (line 1681); setGovernance changes the governance account, and setBaseURI, setSupply and setERCToken change other settings, not the signer. The root issue is a fixed signer, not a rotatable one.
- Ruled out: an ERC-1271 path for a signer with code: verify_signer compares the ecrecover result only (lines 1846, 1861).
- Ruled out: the signer already having code: 0x3244C695758e077422DDB30Ec229595A6A92DC04 has no code at the block.
- Ruled out: a direct path without a signature: _mint is reached only from mint and spentmint (lines 1721, 1756), both behind verify_signer; governance has no mint function.
- Ruled out: other copies of this code (the old row named 3 more addresses): this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
