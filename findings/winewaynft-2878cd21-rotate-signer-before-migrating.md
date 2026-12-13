---
id: winewaynft-2878cd21-rotate-signer-before-migrating
format: 2
title: Coupon mint signer key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the coupon signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  name: WineWayNFT
  code: verified
  code_url: https://etherscan.io/address/0x2878cd21acd4f61859e17867ab3cdc529345c675#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27201d2702405bbb8e53e006a950e6384071a533'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the coupon signer key with setFreeMintAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  file: contracts/WineWayNFT.sol
  line: 10
  has: contract WineWayNFT is
  says: the contract is named WineWayNFT
  for:
  - name
  - what
- id: recover
  source: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  file: contracts/WineWayNFT.sol
  line: 157
  has: address signer = ECDSA.recover(
  says: the coupon signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  file: contracts/WineWayNFT.sol
  line: 165
  has: require(signer == freeMintAddress
  says: the recovered signer must equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  file: contracts/WineWayNFT.sol
  line: 123
  has: function setFreeMintAddress(address addr) external onlyOwner
  says: only the owner replaces the stored key
  for:
  - action
  - evidence-2
  - justification
- id: setmint
  source: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  file: contracts/WineWayNFT.sol
  line: 114
  has: function setPublicMinting(bool state) external onlyOwner
  says: only the owner switches public minting
  for:
  - what
- id: gate
  source: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  file: contracts/WineWayNFT.sol
  lines:
  - 176
  - 180
  has: publicMintEnabled
  says: the coupon mint requires public minting to be on
  for:
  - what
- id: owner
  call: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  fn: owner()(address)
  is: '0x27201d2702405BBb8e53e006A950e6384071a533'
  says: the owner is this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintoff
  call: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  fn: isPublicMinting()(bool)
  is: false
  says: public minting is off
  for:
  - what
- id: signer
  call: '0x2878cd21acd4f61859e17867ab3cdc529345c675'
  fn: getFreeMintAddress()(address)
  from: '0x27201d2702405BBb8e53e006A950e6384071a533'
  is: '0x869D7701810856Bc0B51bCF3CdaAB9386C106C0f'
  says: the stored coupon key
  for:
  - what
- id: signercode
  code: '0x869d7701810856bc0b51bcf3cdaab9386c106c0f'
  is: empty
  says: the stored key has no code
  for:
  - what
- id: signernonce
  nonce: '0x869d7701810856bc0b51bcf3cdaab9386c106c0f'
  is: 0
  says: the stored key has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x2878cd21, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant/closed state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-92"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Coupon path ecrecovers and requires signer == freeMintAddress (WineWayNFT.sol:157,165); only owner sets it; minting flag false, stated as dormant; no ERC-1271."
  claims: "fa058b42140ce6a2f3aff93795350b9a758bf96f2203353f7b1d2bfbafa3878a"
related: []
---

## What happens

WineWayNFT lets a buyer mint with a coupon signed by one stored key, recovered with ECDSA. Minting is switched off at the block; the owner can switch it on. The signer key has no code and has sent no transaction. If that key's account took real code, its coupons would stop working.

## Evidence

- [mintHandleCoupon](https://etherscan.io/address/0x2878cd21acd4f61859e17867ab3cdc529345c675#code) recovers the coupon signer with ECDSA and requires it to equal the stored key.
- [setFreeMintAddress](https://etherscan.io/address/0x2878cd21acd4f61859e17867ab3cdc529345c675#code) replaces the stored key and only the owner can call it.

## Reviewer notes

### Mechanism

recover and compare: the coupon path recovers the signer with ECDSA and requires it to equal the stored key. setter and owner: only the owner can replace that key. gate, mintoff, setmint: the coupon mint needs the public-minting flag, which is false at the block and which the owner can set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the recovery in recover is followed only by the comparison in compare.
- Ruled out: a path that skips the minting flag: gate shows the coupon mint requires it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
