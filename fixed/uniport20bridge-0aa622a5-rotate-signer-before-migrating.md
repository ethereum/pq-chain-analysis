---
id: uniport20bridge-0aa622a5-rotate-signer-before-migrating
format: 2
title: UniPort bridge mints stop if a signer's account moves to real code first
status: confirmed
severity: INFORMATIONAL
justification: Mints work until a signer's account takes real code; the live owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  name: UNIPORT20Bridge
  code: verified
  code_url: https://etherscan.io/address/0x0aa622a534fe7ea17b59193777c16fe219853aa0#code
  copies: 2
  family: d24ca83cc07467e55f2fdf665488a966
  upgradeable: 'no'
  admin: '0x5495dfc1ac430c296471bb3ec080d13d97abda52'
value:
  usd: 19
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove the old one before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  file: UNIPORT20Bridge.sol
  lines:
  - 869
  - 870
  has: require(isSigner(signer), "invalid signer");
  says: each signature is recovered with ecrecover and must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: thr
  source: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  file: UNIPORT20Bridge.sol
  lines:
  - 847
  - 849
  has: require(signatures.length >= _threshold * 65, "invalid signature");
  says: mint needs threshold signatures
  for:
  - evidence-1
  - what
- id: tokenmint
  source: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  file: UNIPORT20Bridge.sol
  lines:
  - 165
  - 168
  has: require(msg.sender == bridge, "unauthorized");
  says: the bridge's tokens are minted only by the bridge
  for:
  - what
- id: add
  source: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  file: UNIPORT20Bridge.sol
  lines:
  - 957
  - 960
  has: function addSigner(address account) external onlyOwner {
  says: the owner adds a signer by direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remove
  source: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  file: UNIPORT20Bridge.sol
  lines:
  - 962
  - 965
  has: function removeSigner(address account) external onlyOwner {
  says: the owner removes a signer by direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setthr
  source: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  file: UNIPORT20Bridge.sol
  lines:
  - 931
  - 934
  has: function setThreshold(uint256 _threshold) external onlyOwner {
  says: the owner sets the threshold
  for:
  - what
- id: fee
  source: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  file: UNIPORT20Bridge.sol
  line: 905
  has: require(msg.value >= chainFees[dstChainId], "invalid fee");
  says: the ETH it holds comes from burn fees
  for:
  - whose
- id: withdraw
  source: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  file: UNIPORT20Bridge.sol
  lines:
  - 921
  - 924
  has: function withdraw(address to) external onlyOwner {
  says: only the owner takes the ETH out
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  is: '10598764542511018'
  says: the bridge holds about 0.0106 ETH
  for:
  - whose
- id: threshold
  call: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  fn: threshold()(uint256)
  is: '2'
  says: two signatures are needed
  for:
  - what
- id: count
  call: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  fn: signerCount()(uint256)
  is: '2'
  says: two signers are stored
  for:
  - what
- id: sig1
  code: '0x26b88977be3f5bbe1471522b2d8d24eb988541e5'
  is: empty
  says: the first signer has no code
  for:
  - what
- id: sig2
  code: '0x6cec7333029e1c2c23dccbc4322c703d4aaed591'
  is: empty
  says: the second signer has no code
  for:
  - what
- id: owner
  call: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  fn: owner()(address)
  is: '0x5495dfc1ac430c296471bb3ec080d13d97abda52'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x5495dfc1ac430c296471bb3ec080d13d97abda52'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x5495dfc1ac430c296471bb3ec080d13d97abda52'
  min: 20
  says: the owner has sent transactions
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x7ec954f92da577462c7f5040809e348faf8249246f58ece9f8f9bdabf820fd3c'
  to: '0x0aa622a534fe7ea17b59193777c16fe219853aa0'
  ok: true
  says: a mint with two signatures succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-0aa622a5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UniPort20 bridge: mints need signatures from its two stored signers (threshold 2), no ERC-1271;
    the live owner can swap signers or change the threshold. PQ-17 migration notice, INFORMATIONAL from LOW. Refuter
    agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires two recovered signatures from the stored signers, threshold 2; addSigner/removeSigner/setThreshold owner-only; owner EOA nonce 20"
  claims: "62909c3a35bd099ecd22eec8f36bbc6244b7cc103685b960064a06731f4bdc6f"
related: []
---

## What happens

The bridge mints its tokens to users only with ECDSA signatures from two of its two stored signers. If a signer's account takes real code, every mint fails; an EIP-7702 delegation still works. The live owner can swap signers or change the threshold.

## Evidence

- [mint](https://etherscan.io/address/0x0aa622a534fe7ea17b59193777c16fe219853aa0#code) requires threshold signatures that ECDSA recovers to stored signers; the owner edits them with addSigner and removeSigner.
- [A mint](https://etherscan.io/tx/0x7ec954f92da577462c7f5040809e348faf8249246f58ece9f8f9bdabf820fd3c) that passed the signature check.

## Reviewer notes

### Mechanism

mint (lines 839-884) builds an EIP-712 digest, marks it used, then for i below threshold splits the i-th 65-byte signature, calls ecrecover and requires isSigner(signer) and no duplicate (lines 867-875), then calls UNIPORT20.mint, which only the bridge may call (lines 165-168). At the block threshold is 2 and the stored set holds two EOAs, so both must sign each mint. Under EIP-8151 a signer whose account has real code recovers nothing and isSigner fails. The owner (an EOA with nonce 20) can addSigner/removeSigner (lines 957-965) and setThreshold (lines 931-934) by direct call. Burn fees (line 905) stay in the contract and only the owner withdraws them (lines 921-924).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: mint has none (lines 867-875).
- Ruled out: a direct mint without signatures: UNIPORT20.mint accepts only the bridge (line 166) and the bridge's mint always checks signatures; so this is not a signed shortcut.
- Ruled out: a key already with code: both signers have no code at the block; signer 0x26b88977be3f5bbe1471522b2d8d24eb988541e5 has nonce 0 and is presumed live.
- Ruled out: a separate notice for the tokens it deploys: UNIPORT20.permit uses ecrecover against the holder (line 217); that belongs to the token contracts, not this card.
- Ruled out: project: the source names the domain "UniPort" (line 721), but no source line or team page names the team, so no project is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
