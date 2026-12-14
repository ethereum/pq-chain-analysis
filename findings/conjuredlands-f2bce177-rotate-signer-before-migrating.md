---
id: conjuredlands-f2bce177-rotate-signer-before-migrating
format: 2
title: Conjured Lands signed mint passes stop if the issuer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the issuer key moves to real code; the owner can approve another issuer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  name: ConjuredLands
  code: verified
  code_url: https://etherscan.io/address/0xf2bce1776a49250a5cad0f81aeb5c21be72f537a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x17a491e04abcb946a1abd750e81a3d171819a774'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve a new issuer key with setIssuerForSignedMessages before the current issuer's account moves to real
  code.
evidence_level: source
checks:
- id: consume
  source: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  file: contracts/SignedMessages.sol
  line: 21
  has: if (!issuers[recoverSigner(message, sig)]) {
  says: a pass counts only when the recovered signer is an approved issuer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  file: contracts/SignedMessages.sol
  line: 48
  has: return ecrecover(_message, v, r, s);
  says: the signer is recovered with a bare ecrecover
  for:
  - evidence-1
- id: mintsig
  source: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  file: contracts/ConjuredLands.sol
  lines:
  - 374
  - 380
  has: require(SignedMessages.consumePass(message, _sig, _nonce), "Error in signed msg");
  says: the signed mint checks the pass and mints, with no check of mintingActive
  for:
  - what
- id: ctor
  source: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  file: contracts/ConjuredLands.sol
  line: 89
  has: SignedMessages.setIssuer(msg.sender, true);
  says: the deployer is approved as an issuer
  for:
  - what
- id: setissuer
  source: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  file: contracts/ConjuredLands.sol
  lines:
  - 189
  - 191
  has: function setIssuerForSignedMessages(address issuer, bool status) public onlyOwner(){
  says: the owner can approve or remove an issuer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  fn: owner()(address)
  is: '0x17a491e04abcb946a1abd750e81a3d171819a774'
  says: the owner is set to a live address
  for:
  - action
  - evidence-2
  - justification
- id: issuer
  call: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  fn: getIssuerStatus(address)(bool)
  args:
  - '0x17a491e04abcb946a1abd750e81a3d171819a774'
  is: 'true'
  says: the deployer and owner key is an approved issuer
  for:
  - action
  - what
- id: issuercode
  code: '0x17a491e04abcb946a1abd750e81a3d171819a774'
  is: empty
  says: the issuer key has no code at the block
  for:
  - what
- id: active
  call: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  fn: mintingActive()(bool)
  is: 'true'
  says: public minting is switched on
  for:
  - what
- id: lastuse
  tx: '0xb7facb1eb3df5d95d0208e8af72fc778433d9ec9dbe5b5eba152ba4e42e7cff8'
  to: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  ok: true
  says: a signed mint by alignment succeeded in October 2021
  for:
  - what
- id: started
  call: '0xf2bce1776a49250a5cad0f81aeb5c21be72f537a'
  fn: salesStarted()(bool)
  is: 'true'
  says: the public sale has started
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f2bce177, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ConjuredLands: signed mints accept passes only by bare ecrecover from an approved issuer (also
    the owner), no ERC-1271; the owner can setIssuerForSignedMessages. Live. Key-rotation notice: INFORMATIONAL
    (PQ-17), from LOW. Refuter agreed. Candidate: whose open.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "dcb4ae9ba4a585dd735168923ff80138812ef5e8ea9c2d96379b73984d74357e"
related: []
---

## What happens

This NFT sale mints on passes signed with ECDSA by an approved issuer; the deployer's key, an account without code, is one. The signed path is live: it checks no sale switch, and a pass was redeemed in 2021. If the issuer account takes real code, its passes are refused; public minting stays open.

## Evidence

- [consumePass](https://etherscan.io/address/0xf2bce1776a49250a5cad0f81aeb5c21be72f537a#code) accepts a pass only when the address recovered with ecrecover is an approved issuer.
- [setIssuerForSignedMessages](https://etherscan.io/address/0xf2bce1776a49250a5cad0f81aeb5c21be72f537a#code) lets the owner approve or remove any issuer key.

## Reviewer notes

### Mechanism

mintById_SignedMessage, mintByAlignment_SignedMessage and mintAnyAlignment_SignedMessage (ConjuredLands.sol, lines 374-411) build an eth_sign hash of the caller and the pass terms and call consumePass (SignedMessages.sol, lines 15-27), which recovers the signer with a bare ecrecover (line 48) and requires issuers[signer]. The constructor approves the deployer (line 89); setIssuerForSignedMessages (lines 189-191, onlyOwner) changes the set. The owner and the approved issuer are the same EOA 0x17a4...a774 at the block, with no code. onlyOwner checks msg.sender, so the owner can still approve another issuer after moving to real code; passes already signed by the old key would then fail. The signed functions do not check mintingActive; the expiry test is written as expirationTimestamp <= block.timestamp, so a pass becomes usable after its timestamp. Public mint() is open at the block (mintingActive and salesStarted true).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an issuer with code: consumePass and recoverSigner have none (SignedMessages.sol lines 15-49).
- Ruled out: a closed path: the signed functions check no sale switch, the issuer is approved and is an EOA at the block.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and the owner can remove the issuer without migrating, so passes held by buyers add nothing that migration alone takes back.

### Questions

- Whether keys other than the deployer are approved as issuers: setIssuer emits no event, so the set cannot be listed.
- Whose money is at stake: the address holds no ETH at the block; its full token holdings were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
