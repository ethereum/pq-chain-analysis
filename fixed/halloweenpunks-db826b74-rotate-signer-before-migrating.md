---
id: halloweenpunks-db826b74-rotate-signer-before-migrating
format: 2
title: HalloweenPunks signed mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The signed mint is off; if reopened, it stops only when its signer moves to real code, which the
  owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb826b7492409a358e44702fd022565554430d3e'
  name: HalloweenPunks
  code: verified
  code_url: https://etherscan.io/address/0xdb826b7492409a358e44702fd022565554430d3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf4a6c36461b3a403bd835601138ed58f8171e4d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that key's account moves to real code, if the signed mint is reopened.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdb826b7492409a358e44702fd022565554430d3e'
  file: contracts/halloweenPunks.sol
  line: 170
  has: return signer == data.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the stored signer only
  for:
  - evidence-1
  - justification
  - what
- id: authgate
  source: '0xdb826b7492409a358e44702fd022565554430d3e'
  file: contracts/halloweenPunks.sol
  lines:
  - 150
  - 153
  has: if (saleState != SaleState.AUTH) revert SaleInactive();
  says: publicAuthMint runs only in the AUTH phase and checks the signature
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xdb826b7492409a358e44702fd022565554430d3e'
  file: contracts/halloweenPunks.sol
  lines:
  - 208
  - 210
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstate
  source: '0xdb826b7492409a358e44702fd022565554430d3e'
  file: contracts/halloweenPunks.sol
  lines:
  - 192
  - 194
  has: function setSaleState(uint8 _state) external onlyOwner {
  says: the owner can set the sale phase
  for:
  - evidence-2
  - what
- id: signer
  call: '0xdb826b7492409a358e44702fd022565554430d3e'
  fn: signer()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the signer is unset at the block
  for:
  - justification
  - what
- id: state
  call: '0xdb826b7492409a358e44702fd022565554430d3e'
  fn: saleState()(uint8)
  args: []
  is: '1'
  says: the sale is in its OPEN phase, not AUTH
  for:
  - what
- id: authrevert
  call: '0xdb826b7492409a358e44702fd022565554430d3e'
  fn: publicAuthMint(uint256,bytes)
  args:
  - '1'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x3f886774'
  says: the signed mint reverts with SaleInactive at the block
  for:
  - what
- id: owner
  call: '0xdb826b7492409a358e44702fd022565554430d3e'
  fn: owner()(address)
  args: []
  is: '0xdf4a6c36461b3a403bd835601138ed58f8171e4d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xdf4a6c36461b3a403bd835601138ed58f8171e4d'
  is: empty
  says: the owner is an account without code, able to call the setters
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-db826b74, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HalloweenPunks: publicAuthMint mints only with an ECDSA signature recovered to one stored signer,
    no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if a signer''s account
    takes real code, and the owner, a live account without code, can replace it with setSigner. Dormant at the block:
    no signer set and the sale in its open phase, where publicMint needs no signature; the owner can set a signer
    and the signed phase again, with 3,198 of 3,333 tokens unminted. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicAuthMint (halloweenPunks.sol:150-171) compares an ECDSA-recovered address with the stored signer; signer() is zero, saleState() is 1, owner EOA can reopen via setSigner/setSaleState"
  claims: "a6607e646258e44fc911c6e7608762c4d43be7c9066ff72d18e57771b73598d3"
related: []
---

## What happens

HalloweenPunks's signed sale phase mints only with a signature from one stored signer key. The signer is unset and the sale is in its open phase, so the signed mint is off; the owner can set both again. A signer whose account takes real code would stop counting; an EIP-7702 delegation still works.

## Evidence

- [publicAuthMint](https://etherscan.io/address/0xdb826b7492409a358e44702fd022565554430d3e#code) runs only in the signed phase and requires the recovered address to equal the stored signer.
- [setSigner and setSaleState](https://etherscan.io/address/0xdb826b7492409a358e44702fd022565554430d3e#code) let the owner set the signer key and the sale phase.

## Reviewer notes

### Mechanism

publicAuthMint (halloweenPunks.sol, lines 150-163) reverts unless saleState is AUTH (line 151), then isValidSignature (lines 165-171) recovers the signer of keccak256(sender, qty) as an Ethereum signed message with OpenZeppelin ECDSA 4.7.3 and compares it with the stored signer (line 170). setSigner (lines 208-210) and setSaleState (lines 192-194) are onlyOwner. At block 26,438,999 signer() is the zero address, saleState() is 1 (OPEN) and a call to publicAuthMint reverts with SaleInactive. The owner is an account with no code and nonce 13, so it can still set a signer and the AUTH phase. In the OPEN phase publicMint mints the same tokens with no signature (lines 129-139).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature compares only the ECDSA-recovered address (line 170).
- Ruled out: the zero signer matching a bad signature: OpenZeppelin ECDSA.recover reverts on an invalid signature instead of returning the zero address (ECDSA.sol lines 90-93).
- Ruled out: a closed path: the owner has no code and can call setSigner and setSaleState, so the signed mint can be reopened; it is dormant, not closed.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin's ecrecover with all gas, so nothing fails under the change with nobody migrating.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
