---
id: rarebears-c782ab25-rotate-signer-before-migrating
format: 2
title: RareBears presale signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the presale signer moves its account to real code; the owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  name: RareBears
  code: verified
  code_url: https://etherscan.io/address/0xc782ab25dac76565d3fdede36fcf87227c9217da#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f553f20c580aa9c58fea239e27b07fd072b2b95'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Replace the presale signer with setInternalSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  file: contracts/RearBears.sol
  line: 242
  has: return _internalSignerAddress == hash.recover(signature);
  says: the recovered address must equal the one stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  file: contracts/RearBears.sol
  line: 94
  has: require(isInternalSigner(hash, sig), "Direct mint unavailable");
  says: presaleMint requires the stored signer's signature
  for:
  - evidence-2
  - what
- id: setter
  source: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  file: contracts/RearBears.sol
  lines:
  - 245
  - 247
  has: function setInternalSigner(address addr) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: toggle
  source: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  file: contracts/RearBears.sol
  lines:
  - 162
  - 164
  has: presaleLive = !presaleLive;
  says: the owner can switch the presale on and off
  for:
  - what
- id: owner
  call: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  fn: owner()(address)
  is: '0x3f553f20c580aa9c58fea239e27b07fd072b2b95'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x3f553f20c580aa9c58fea239e27b07fd072b2b95'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: signer
  call: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  fn: getInternalSigner()(address)
  from: '0x3f553f20c580aa9c58fea239e27b07fd072b2b95'
  is: '0xc2d41712ea1fc16506f6b429ceef752fbb462454'
  says: the stored presale signer
  for:
  - what
- id: signer-eoa
  code: '0xc2d41712ea1fc16506f6b429ceef752fbb462454'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: presale-off
  call: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  fn: presaleLive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: public-off
  call: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  fn: publicSaleLive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - what
- id: counter
  call: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  fn: _tokenIdCounter()(uint256)
  is: 2349
  says: the next token id is 2349
  for:
  - what
- id: max
  call: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  fn: maxSupply()(uint256)
  is: 2348
  says: maxSupply is 2348, so the public and admin mints are sold out
  for:
  - what
- id: mint-tx
  tx: '0xb494a357ffdff3f7b7a34cf5564c463c0fdc89b4644a5cafa2e8fcd7c91319dc'
  to: '0xc782ab25dac76565d3fdede36fcf87227c9217da'
  ok: true
  says: a presale mint with the signer's signature succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-c782ab25, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; RareBears presaleMint accepts only the stored internal signer, owner
    setInternalSigner. Dormant: presale off, live owner can reopen; presale has no supply cap. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint ECDSA vs stored internal signer, owner setInternalSigner; state stated: presale off, public sold out, owner can reopen presale"
  claims: "1f3cb1e19fba751f4dfccc906dcf4cf485fc82d70e01e9dffea6cc94a88a6725"
related: []
---

## What happens

RareBears presale mints need a signature from one stored key, recovered with ECDSA. If that key's account takes real code, presale mints fail; an EIP-7702 delegation keeps working. The presale is off and the public sale is sold out; the owner can turn the presale on again.

## Evidence

- [isInternalSigner](https://etherscan.io/address/0xc782ab25dac76565d3fdede36fcf87227c9217da#code) compares the ECDSA-recovered address with the stored signer; setInternalSigner lets the owner replace it.
- [A presale mint](https://etherscan.io/tx/0xb494a357ffdff3f7b7a34cf5564c463c0fdc89b4644a5cafa2e8fcd7c91319dc) went through with the signer's signature.

## Reviewer notes

### Mechanism

presaleMint (lines 80-103) requires presaleLive, checks the hash against msg.sender and the mint type, then requires isInternalSigner(hash, sig) (line 94), which compares hash.recover(signature) with _internalSignerAddress (line 242). There is no ERC-1271 branch. setInternalSigner (lines 245-247, onlyOwner) replaces the key; the owner is an account with no code. togglePresaleStatus (lines 162-164, onlyOwner) switches the presale on and off. At the block presaleLive and publicSaleLive are false; the token counter is 2349 and maxSupply 2348, so mint and adminMint (which check counter + qty <= maxSupply) are sold out, and setNewMaxSupply can only lower maxSupply. presaleMint has no supply check, so the owner can reopen the signed path. The stored signer has no code and sent 2 transactions. Recoveries in the public table are all from March 2022, all of this signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: presaleMint has no maxSupply check (lines 80-103) and the owner, an account without code, can toggle the presale back on (lines 162-164).
- Ruled out: an ERC-1271 or code-size path for a signer with code: isInternalSigner has none (lines 237-243).
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA.recover, a plain call to the precompile with all gas.
- Ruled out: a direct path without a signature for the same mint: mint and adminMint are bounded by maxSupply, which is reached.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
