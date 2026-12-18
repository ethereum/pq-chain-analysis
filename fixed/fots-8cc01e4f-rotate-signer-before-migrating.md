---
id: fots-8cc01e4f-rotate-signer-before-migrating
format: 2
title: FOTS presale signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the live owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  name: FOTS
  code: verified
  code_url: https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa737af60b85342fd850b6bd58d1206c44d85a101'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  file: contracts/Whitelist.sol
  line: 19
  has: ECDSA.recover(messageDigest, sig) == whitelistSigner,
  says: the presale signature is recovered with ECDSA and compared with the stored whitelist signer
  for:
  - evidence-1
  - what
- id: presale
  source: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  file: contracts/FOTS.sol
  lines:
  - 51
  - 61
  has: isSenderWhitelisted(hash, sig)
  says: the presale mint applies the whitelist signature check
  for:
  - evidence-1
  - what
- id: signer
  call: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  fn: whitelistSigner()(address)
  is: '0x9c07328b5dff39a3f10bef8dda26c289b0b7b22a'
  says: the stored whitelist signer is set to this account
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x9c07328b5dff39a3f10bef8dda26c289b0b7b22a'
  is: empty
  says: the whitelist signer has no code at the block, so its signatures recover today
  for:
  - justification
  - what
- id: ecrecover
  source: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature check uses the ecrecover precompile
  for:
  - what
- id: invalid
  source: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that yields no address is an invalid signature
  for:
  - what
- id: throw
  source: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 102
  - 106
  has: _throwError(error);
  says: recover throws when tryRecover reports an error
  for:
  - what
- id: revert
  source: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the presale mint
  for:
  - what
- id: rotate
  source: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  file: contracts/Whitelist.sol
  lines:
  - 26
  - 28
  has: function setWhitelistSigner(address signer) external onlyOwner
  says: setWhitelistSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  fn: owner()(address)
  is: '0xa737af60b85342fd850b6bd58d1206c44d85a101'
  says: the owner account that can call setWhitelistSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xa737af60b85342fd850b6bd58d1206c44d85a101'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xa737af60b85342fd850b6bd58d1206c44d85a101'
  min: 1
  says: the owner has sent transactions, so it is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale-state
  call: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  fn: isPreSalesActivated()(bool)
  is: false
  says: the presale is not active at the block
  for:
  - evidence-3
  - what
- id: presale-end
  call: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  fn: preSalesEndTime()(uint256)
  is: 1649628000
  says: the presale window ended on 10 April 2022
  for:
  - evidence-3
  - what
- id: public-state
  call: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  fn: isPublicSalesActivated()(bool)
  is: true
  says: the public sale is active at the block
  for:
  - evidence-3
  - what
- id: reopen
  source: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  file: contracts/PreSalesActivation.sol
  lines:
  - 29
  - 31
  has: function setPreSalesTime(uint256 _startTime, uint256 _endTime) external onlyOwner
  says: the owner can set a new presale window
  for:
  - evidence-3
  - what
- id: supply
  call: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  fn: totalSupply()(uint256)
  is: 204
  says: 204 tokens are minted at the block
  for:
  - notes
- id: maxsupply
  call: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  fn: MAX_SUPPLY()(uint256)
  is: 5000
  says: the collection cap is 5,000 tokens, so the cap is not reached
  for:
  - notes
- id: noerc1271
  bytecode: '0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 signature selector is absent from the runtime code
  for:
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
- who: r-8cc01e4f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FOTS 0x8cc01e4f: PresalesMint (FOTS.sol lines 51-69) runs isSenderWhitelisted (Whitelist.sol lines
    14-24), which requires ECDSA.recover(messageDigest, sig) == whitelistSigner (line 19); setWhitelistSigner is
    onlyOwner and the owner 0xa737af60 is a live codeless EOA (nonce 283). The stored signer 0x9c07328b has no code.
    PQ-17 INFORMATIONAL migration notice (candidate, source): the presale window ended April 2022 (owner can reopen
    with setPreSalesTime), public sale active; no ERC-1271 path. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the presale mint recovers with ECDSA and compares with the stored whitelistSigner; setWhitelistSigner is onlyOwner and the owner is a live codeless EOA; the signer has no code; the presale ended in April 2022 and the owner can reopen it; no ERC-1271 path; checks all re-ran green at block 26,438,999. PQ-17 INFORMATIONAL migration notice."
  claims: "0ec0001be617dc4ed82814e950996889ada6794a64337fc2f310f63acc7856db"
related: []
---

## What happens

Presale mints need an ECDSA signature from one stored whitelist signer. If the signer's account takes real code, presale mints revert until the owner replaces the signer; an EIP-7702 delegation still works. The presale ended in April 2022; the public sale is active and the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code) checks each presale mint's signature with ECDSA against the stored whitelist signer, so presale buyers rely on that key.
- `setWhitelistSigner` is restricted to [the owner](https://etherscan.io/address/0xa737af60b85342fd850b6bd58d1206c44d85a101), a live account with no code, so the signer can be replaced.
- The presale window ended in April 2022 and the public sale is [active](https://etherscan.io/address/0x8cc01e4f6987d2eb7a5b3b6ab656a31b3f0c396a#code); the owner can set a new presale window.

## Reviewer notes

### Mechanism

PresalesMint (contracts/FOTS.sol lines 51-69) runs the isSenderWhitelisted modifier (contracts/Whitelist.sol lines 14-24): it hashes the supplied hash into an Ethereum signed message digest and requires ECDSA.recover(messageDigest, sig) == whitelistSigner, then that the signature was not used before. The OpenZeppelin ECDSA library calls ecrecover at line 169 and treats address(0) as InvalidSignature (lines 170-172); _throwError reverts with "ECDSA: invalid signature" at line 27. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so presale mints revert until whitelistSigner is replaced. setWhitelistSigner (Whitelist.sol lines 26-28) is onlyOwner. At block 26,438,999 owner() is 0xa737af60b85342fd850b6bd58d1206c44d85a101 (no code, nonce 283, live) and whitelistSigner is 0x9c07328b5dff39a3f10bef8dda26c289b0b7b22a (no code, nonce 0), so signatures recover today. The presale window (preSalesStartTime 1649541600, preSalesEndTime 1649628000) has ended: isPreSalesActivated() is false, isPublicSalesActivated() is true. setPreSalesTime (PreSalesActivation.sol lines 29-39) is onlyOwner; totalSupply is 204 of MAX_SUPPLY 5,000. The runtime code has one STATICCALL (to 0x01), preceded by GAS: all gas is forwarded, no fixed-gas issue.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: isSenderWhitelisted (Whitelist.sol lines 14-24) compares ECDSA.recover with whitelistSigner and has no contract-signature branch; selector 0x1626ba7e is absent from the runtime code.
- Ruled out: Signer key unset or already a contract: whitelistSigner() is 0x9c07328b5dff39a3f10bef8dda26c289b0b7b22a (nonzero), the account has no code and nonce 0, so its signatures recover today.
- Ruled out: Path closed for good: the presale is inactive (preSalesEndTime 1649628000, 2022-04-10), but owner() is a live account (no code, nonce 283) that can call setPreSalesTime (onlyOwner) and setWhitelistSigner; totalSupply 204 is below MAX_SUPPLY 5,000.
- Ruled out: Different root issue: the recovered address is compared with a stored signer, not the caller or a named user; the whitelist signature is the signer's, not the user's own; no signature is checked after another party relied on it; the only ecrecover call forwards all gas (one STATICCALL preceded by GAS), so no fixed-gas issue.
- Ruled out: Direct path: PublicSalesMint needs no signature, but it is the public sale, not the presale mint.
- Ruled out: Other copies: dossier copies 1, no other address runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
