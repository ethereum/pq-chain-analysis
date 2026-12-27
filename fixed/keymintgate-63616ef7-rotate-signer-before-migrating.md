---
id: keymintgate-63616ef7-rotate-signer-before-migrating
format: 2
title: KEY mint gate's attestation signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  name: KEYMintGate
  code: verified
  code_url: https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the attestation signer with setAttestationSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  file: project/contracts/KEYMintGate.sol
  line: 129
  has: require(_recover(_typedDataHash(a), signature) == attestationSigner, "bad attestation");
  says: a mint needs the recovered address to equal the stored attestation signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  file: project/contracts/KEYMintGate.sol
  line: 168
  has: return ecrecover(digest, v, r, s);
  says: the signature is recovered with the ecrecover precompile, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  file: project/contracts/KEYMintGate.sol
  line: 118
  has: require(msg.value == MINT_PRICE, "wrong mint price");
  says: each mint pays a fixed fee
  for:
  - what
- id: mint
  source: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  file: project/contracts/KEYMintGate.sol
  line: 137
  has: token.mintByGate(a.recipient, a.rewardAmount);
  says: a valid attestation mints KEY to the recipient
  for:
  - what
- id: setter
  source: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  file: project/contracts/KEYMintGate.sol
  lines:
  - 88
  - 92
  has: attestationSigner = signer;
  says: setAttestationSigner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  file: project/contracts/KEYMintGate.sol
  line: 88
  has: function setAttestationSigner(address signer) external onlyOwner {
  says: only the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  fn: owner()(address)
  is: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
  is: empty
  says: the owner is a plain key account that can call the setter
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  fn: attestationSigner()(address)
  is: '0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97'
  says: the stored attestation signer at the block
  for:
  - what
- id: signercode
  code: '0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97'
  is: empty
  says: the signer has no code today, so its signatures still recover
  for:
  - what
- id: mintgate
  call: '0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2'
  fn: mintGate()(address)
  is: '0x856e53bcb3d4e085a266132144fc2ca93f32b28d'
  says: the KEY token takes mints from another gate at the block
  for:
  - what
- id: notgate
  call: '0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2'
  fn: mintByGate(address,uint256)
  args:
  - '0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97'
  - '1'
  from: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  reverts_with: not mint gate
  says: a mint from this gate reverts at the token today
  for:
  - what
- id: repoint
  call: '0x75e463f6adfb96fbf2588e05ad73f87bc9126eb2'
  data: '0xf5a4738b00000000000000000000000063616ef7e321c2c1ebadf248e405f310c0272f0d'
  from: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
  is: 0x
  says: the token's owner can set this address as the mint gate again (setMintGate)
  for:
  - what
- id: minted
  call: '0x63616ef7e321c2c1ebadf248e405f310c0272f0d'
  fn: publicMinted()(uint256)
  is: '0'
  says: nothing has been minted through this gate
  for:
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
- who: r-63616ef7, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author and refuter agree: INFORMATIONAL PQ-17'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mints need ecrecover to equal attestationSigner; the live owner replaces it; the token names another gate and its owner can point it back: dormant notice."
  claims: "a0d0fe4ea6c2b03ab0a98293c193c9b3f69bd9f272849f925c311cb5b2038dd5"
related: []
---

## What happens

This gate mints KEY to a caller who pays a fee and brings an attestation signed by one stored ECDSA key. It is dormant: the token takes mints from another gate, which its owner can point back here. If the signer's account takes real code, every mint here fails; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithAttestation](https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code) requires the ecrecover result to equal the stored attestationSigner.
- [setAttestationSigner](https://etherscan.io/address/0x63616ef7e321c2c1ebadf248e405f310c0272f0d#code) lets the owner, a plain key account, install a new signer.

## Reviewer notes

### Mechanism

mintWithAttestation (KEYMintGate.sol, lines 117-140) checks the fee, recipient, deadline, replay ids, wallet cap, reward hash and pool, then requires _recover(_typedDataHash(a), signature) == attestationSigner (line 129). _recover (lines 156-169) calls ecrecover directly; there is no ERC-1271 path. On success it forwards the fee to the treasury vault and calls token.mintByGate (lines 136-137). setAttestationSigner (lines 88-92) is onlyOwner; owner at the block is an account with no code and nonce 15. The attestation signer at the block has no code and nonce 0 (presumed live). At the block the KEY token's mintGate() is a different address (0x856e53bc...), so mintByGate from this gate reverts with 'not mint gate' and publicMinted is 0: the gate is dormant. The token's owner (the same account) can call setMintGate to point the token back to this gate (eth_call from the owner succeeds), so the path is not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _recover calls ecrecover only (lines 156-169).
- Ruled out: a direct mint without a signature: the only function that mints is mintWithAttestation, which always checks the attestation (line 129).
- Ruled out: the path being closed for good: the token's owner can call setMintGate to reinstate this gate (eth_call succeeds at the block), and the owner is an account with no code.
- Ruled out: a gas or rated effect: ecrecover is called with all available gas, so nothing breaks under the change unless the signer moves to real code.
- Ruled out: the gate the token uses now (0x856e53bcb3d4e085a266132144fc2ca93f32b28d) runs different bytecode and has the same attestation signer; it is not this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
