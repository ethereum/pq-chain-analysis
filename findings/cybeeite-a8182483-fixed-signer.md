---
id: cybeeite-a8182483-fixed-signer
format: 2
title: Cybee reward claims stop for good if the fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the payout and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  name: CybeeITE
  code: verified
  code_url: https://etherscan.io/address/0xa818248352c21ba16ca6238911d5e46d9a5195d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x072cf2fac84d72e4808e3160fecf1ebd029c168e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code; deploy a new contract with a new signer before it migrates.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  file: CybeeITE.sol
  line: 634
  has: ECDSA.recover(digest, signature) == cSigner,
  says: withdraw requires the ECDSA-recovered signer to equal cSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  file: CybeeITE.sol
  line: 443
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: immutable
  source: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  file: CybeeITE.sol
  line: 592
  has: address public immutable cSigner;
  says: the signer is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  file: CybeeITE.sol
  line: 608
  has: cSigner = _cSigner;
  says: the signer is set once in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: onlypause
  source: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  file: CybeeITE.sol
  lines:
  - 655
  - 661
  has: function unpause() public onlyOwner {
  says: the owner functions are pause and unpause only
  for:
  - action
  - justification
  - what
- id: pay
  source: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  file: CybeeITE.sol
  lines:
  - 640
  - 645
  has: token.transfer(msg.sender, tokenAmount);
  says: a valid claim sends ETH and tokens to the caller
  for:
  - evidence-1
  - what
- id: token
  call: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  fn: token()(address)
  is: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  says: the token paid out
  for:
  - what
- id: cbdsym
  call: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  fn: symbol()(string)
  is: CBD
  says: the token is CBD
  for:
  - what
- id: signer
  call: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  fn: cSigner()(address)
  is: '0xb528adaf059ce15a951137a8a9ccd51c70038b5d'
  says: the fixed signer
  for:
  - action
- id: signercode
  code: '0xb528adaf059ce15a951137a8a9ccd51c70038b5d'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: paused
  call: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: cbd
  call: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  is: 0
  says: the contract holds no CBD
  for:
  - what
- id: who-sends
  source: '0xa818248352c21ba16ca6238911d5e46d9a5195d3'
  file: 'CybeeITE.sol'
  line: 626
  has: 'msg.sender,'
  says: 'the signed data names the caller, so the user sends the call'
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-a8182483, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty; the card should say: keep signer 0xb528…8b5d as a plain account or EIP-7702 delegation,
    and deploy a new contract with a new signer before it takes real code (nothing can replace it here) (the card
    was edited after this answer)'
- who: reader-11, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CybeeITE (verified): withdraw pays ETH and CBD only when the recovered signer equals the immutable
    cSigner (ecrecover line 443, withdraw line 634); the owner can only pause, no rescue. The earlier removal (''no
    ecrecover'') was wrong. Migration notice PQ-17 INFORMATIONAL, impact liveness (0 ETH, 0 CBD), re-rated from
    HIGH. Refuter objected that the action was empty; I wrote it (keep the signer account free of real code, deploy
    a new contract with a new signer before it migrates), backed by the immutable and onlypause checks, and resubmitted.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks the node re-ran: withdraw pays only if ECDSA.recover equals the immutable cSigner, the owner can only pause, the signer has no code, and the contract holds 0 ETH and 0 CBD. No other card covers this contract."
  claims: "d897f3e60bfddbe1b39f0e60d445b188f363e4d1833eac7492d098feb7f44d23"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the payout; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "b2a7385d472270f60e0cc67f992db4a6e77b97e8f755ee93d9473b757f7996ae"
related: []
---

## What happens

This Cybee invite-to-earn contract pays ETH and CBD to a caller only with a claim signed by a signer fixed at deployment. If that signer's account takes real code, every claim fails and nothing can set a new signer. It holds no ETH or CBD today. Claimants can't make the key vouch.

## Evidence

- [withdraw](https://etherscan.io/address/0xa818248352c21ba16ca6238911d5e46d9a5195d3#code) pays out only when the recovered signer equals cSigner, an immutable set in the constructor.

## Reviewer notes

### Mechanism

withdraw(etherAmount, tokenAmount, signature) builds an EIP-712 digest of the caller, the amounts and the caller's nonce, recovers the signer with OpenZeppelin ECDSA (ecrecover with all gas forwarded) and requires it to equal cSigner, an immutable set in the constructor to 0xb528adaf059ce15a951137a8a9ccd51c70038b5d. It then bumps the nonce and sends the ETH and CBD to the caller. The owner can only pause and unpause; there is no setter for cSigner, no proxy and no other function that moves funds out. At the block the contract is not paused, holds 0 ETH and 0 CBD, the signer has no code and nonce 0, and the owner is an account without code. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: withdraw only compares the ECDSA-recovered address with cSigner (line 634).
- Ruled out: a way to replace the signer: cSigner is immutable (line 592); the owner functions are pause and unpause only (lines 655-661), and the contract is not a proxy.
- Ruled out: the earlier removal for 'no ecrecover call': the verified source calls ecrecover (line 443) from withdraw (line 634).
- Ruled out: the signer already having code: the signer account has no code at the block.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas, so nothing breaks under the change by itself.
- Ruled out: a paused path: paused() is false at the block, and the owner could lift a pause anyway.
- Ruled out: a rated signed-claim issue: an unredeemed claim is a voucher on the operator's own pool, which the contract does not hold today (0 ETH, 0 CBD).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
