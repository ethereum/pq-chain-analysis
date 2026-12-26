---
id: burnminttokenpool-55042569-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint TEST through an older CCIP router"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x55042569836d203456d013defa8c670ad865d451"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55042569836d203456d013defa8c670ad865d451#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5c19826e72a40cf73681f757d6bf90f5cda89414"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the pool at a router whose off-ramps check post-quantum signatures, once one exists; until then keep its limits low."
evidence_level: executed
checks:
- id: "mint"
  source: "0x55042569836d203456d013defa8c670ad865d451"
  file: "src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 37
  has: "IBurnMintERC20(address(i_token)).mint(releaseOrMintIn.receiver, releaseOrMintIn.amount);"
  says: "a delivered message mints the tokens to its receiver"
  for: [what, evidence-2, notes]
- id: "onlyramp"
  source: "0x55042569836d203456d013defa8c670ad865d451"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 384
  has: "if (!s_router.isOffRamp(remoteChainSelector, msg.sender)) revert CallerIsNotARampOnRouter(msg.sender);"
  says: "only an off-ramp its router lists may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  fn: "getRouter()(address)"
  is: "0x8c6d31fc27770ebcc5593c9d10adb9211181ed46"
  says: "the pool trusts the router 0x8c6d31fc"
  for: [evidence-1, notes]
- id: "ramp"
  call: "0x8c6d31fc27770ebcc5593c9d10adb9211181ed46"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["1346049177634351622", "0x794ae32b63b8a82a6e2ec5017bbc6bfbdda5ce96"]
  is: true
  says: "that router lists off-ramp 0x794ae32b for one of its source chains"
  for: [evidence-1, notes]
- id: "store"
  call: "0x794ae32b63b8a82a6e2ec5017bbc6bfbdda5ce96"
  data: "0x06285c69"
  is: "0x00000000000000000000000095deb0c4bb9168202d50e874865f9a1842b82d6400000000000000000000000000000000000000000000000045849994fc9c7b1500000000000000000000000000000000000000000000000012ae20986b1a2a06000000000000000000000000c319484ef6cda3a7f4d470e660b343fb569e9a1e000000000000000000000000d5083684ee92ddea117636ae5e2f1cb7fe4dfd46000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6"
  says: "that off-ramp takes its roots from commit store 0x95deb0c4"
  for: [evidence-1, notes]
- id: "recover"
  source: "0x95deb0c4bb9168202d50e874865f9a1842b82d64"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 256
  has: "address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "the commit store recovers each signature with ECDSA"
  for: [what, evidence-1, justification]
- id: "f-plus-one"
  source: "0x95deb0c4bb9168202d50e874865f9a1842b82d64"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 228
  has: "expectedNumSignatures = configInfo.f + 1;"
  says: "a report needs f + 1 signatures"
  for: [what, evidence-1]
- id: "sender"
  source: "0x95deb0c4bb9168202d50e874865f9a1842b82d64"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 237
  has: "msg.sender == s_transmitters[transmitter.index]"
  says: "the report comes from a listed sender"
  for: [what, notes]
- id: "f-n"
  storage: "0x95deb0c4bb9168202d50e874865f9a1842b82d64"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "f = 5 and 16 signers, so 6 of 16 sign"
  for: [what, evidence-1]
- id: "live"
  call: "0x95deb0c4bb9168202d50e874865f9a1842b82d64"
  fn: "isUnpausedAndNotCursed()(bool)"
  is: true
  says: "the commit store takes reports at the block"
  for: [notes]
- id: "token"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  fn: "getToken()(address)"
  is: "0xb006a31a279fd90be4cdfffab5fd45dd605d33cc"
  says: "the token of the pool"
  for: [what, evidence-2]
- id: "symbol"
  call: "0xb006a31a279fd90be4cdfffab5fd45dd605d33cc"
  fn: "symbol()(string)"
  is: "TEST"
  says: "its symbol is TEST"
  for: [what, evidence-2]
- id: "pays"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000012ae20986b1a2a0600000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000152d02c7e14af6800000000000000000000000000000b006a31a279fd90be4cdfffab5fd45dd605d33cc0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a39f98def1be406adfdc29bd3e4f4542f313c18300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x794ae32b63b8a82a6e2ec5017bbc6bfbdda5ce96"
  is: "0x00000000000000000000000000000000000000000000152d02c7e14af6800000"
  says: "on the word of that off-ramp the pool mints 100,000 TEST to an account it names"
  for: [what, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000012ae20986b1a2a0600000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000152d02c7e14af6800000000000000000000000000000b006a31a279fd90be4cdfffab5fd45dd605d33cc0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a39f98def1be406adfdc29bd3e4f4542f313c18300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000c0ffee01"
  reverts: true
  says: "the same call from any other account is refused"
  for: [what, evidence-1, notes]
- id: "owner"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  fn: "owner()(address)"
  is: "0x5c19826e72a40cf73681f757d6bf90f5cda89414"
  says: "the owner of the pool"
  for: [evidence-3, justification, action]
- id: "eoa"
  code: "0x5c19826e72a40cf73681f757d6bf90f5cda89414"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "setrouter-src"
  source: "0x55042569836d203456d013defa8c670ad865d451"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 133
  has: "function setRouter(address newRouter) public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, justification, action]
- id: "routerowner"
  call: "0x8c6d31fc27770ebcc5593c9d10adb9211181ed46"
  fn: "owner()(address)"
  is: "0x5c19826e72a40cf73681f757d6bf90f5cda89414"
  says: "the same account owns that router"
  for: [notes]
- id: "setrouter"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x5c19826e72a40cf73681f757d6bf90f5cda89414"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  data: "0xcf7401f300000000000000000000000000000000000000000000000012ae20986b1a2a06000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5c19826e72a40cf73681f757d6bf90f5cda89414"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  data: "0xcf7401f300000000000000000000000000000000000000000000000012ae20986b1a2a06000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "limitadmin"
  call: "0x55042569836d203456d013defa8c670ad865d451"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "owner-nonce"
  nonce: "0x5c19826e72a40cf73681f757d6bf90f5cda89414"
  min: 1
  says: "the owner has sent transactions, so its public key is on chain"
  for: [notes]
- id: "membership"
  source: "0x95deb0c4bb9168202d50e874865f9a1842b82d64"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 260
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered signer must hold the Signer role"
  for: [what, evidence-1, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b168-87ba-712c-b04e-d22cf99a786f, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: plain-account owner, mint 100,000 TEST from the 6-of-16 ECDSA commit store, router and rate-limit setter calls, value $0 and checks re-read; code verified."
  claims: "9ce13fbaee54848f98e5bc423ca1dea1b7e433b2aaac6103c1bd07d212b99170"
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This pool mints TEST on Ethereum when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. One message mints up to 100,000; a limit refills it by 14,428,800 a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x55042569836d203456d013defa8c670ad865d451#code) acts only for an off-ramp its router lists, such as [this one](https://etherscan.io/address/0x794ae32b63b8a82a6e2ec5017bbc6bfbdda5ce96#code), whose [commit store](https://etherscan.io/address/0x95deb0c4bb9168202d50e874865f9a1842b82d64#code) accepts reports on ECDSA signatures from 6 of 16 signers.
- One message mints its receiver up to 100,000 [TEST](https://etherscan.io/token/0xb006a31a279fd90be4cdfffab5fd45dd605d33cc): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0x5c19826e72a40cf73681f757d6bf90f5cda89414), a plain account, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. The pool uses router 0x8c6d31fc, not CCIP's main one. That router lists neither of CCIP's two current off-ramps, but it lists older ones. Off-ramp 0x794ae32b (CCIP 1.5) pays messages proven against a root in commit store 0x95deb0c4, which takes a root on f + 1 = 6 ECDSA signatures from a listed sender. The signatures and the sender's transactions are public, so their public keys are too.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. The owner is one plain account, which owns the router too: forging its key also hands over the pool.

### Checks

- The mint was simulated from the off-ramp for 100,000 TEST, the most the limit lets out at once; from another account the same call reverts.
- CCIP's two current off-ramps, 0x26d3681d and 0x408428bc, are refused here, as this router does not list them.
- All 13 source chains carry the same limit: 100,000 at once, 167 a second.
- eth_getCode at block 26,700,000: 14,732 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x5c19826e72a40cf73681f757d6bf90f5cda89414
- Sourcify for 0x55042569836d203456d013defa8c670ad865d451: verified, name BurnMintTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by hand for #5421: the script had found no payout, because it tried only the main router's two current off-ramps.
