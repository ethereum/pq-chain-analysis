---
id: multitokenclaim-bfaf9335-rotate-signer-before-migrating
format: 2
title: Token claims stop if the signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfaf9335f994991c25dbcee7cba0107e02fd1c64'
  name: MultiTokenClaim
  code: verified
  code_url: https://etherscan.io/address/0x6f27c41c3c589093365e7edd6c818ca5c2a32a93#code
  proxy_of: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfed907d5c101d3b7621698b90068dc2c61e3eaa1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before its account takes real code, and re-issue any claims the old key
  signed.
evidence_level: source
checks:
- id: claim-entry
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: src/MultiTokenClaim.sol
  lines:
  - 118
  - 124
  has: function claim(
  says: claim is the entry point that pays a claim, gated by the pause flag and a reentrancy guard
  for:
  - evidence-1
  - what
- id: eip712
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: src/MultiTokenClaim.sol
  line: 141
  has: bytes32 digest = _hashTypedDataV4(structHash);
  says: the signature is an EIP-712 signature over the caller, token, amount, claim id and deadline
  for:
  - what
- id: ecdsa
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: src/MultiTokenClaim.sol
  line: 142
  has: if (ECDSA.recoverCalldata(digest, signature) != signer) revert InvalidSignature();
  says: the recovered address must equal the stored signer, so a claim signed by any other key is rejected
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-recovery
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: dependencies/@openzeppelin-contracts-5.6.1/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a recovery that yields no address is treated as an invalid signature
  for:
  - evidence-1
  - what
- id: throws
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: dependencies/@openzeppelin-contracts-5.6.1/contracts/utils/cryptography/ECDSA.sol
  line: 277
  has: revert ECDSAInvalidSignature();
  says: recoverCalldata reverts rather than returning when the recovery yields nothing
  for:
  - what
- id: token-transfer
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: src/MultiTokenClaim.sol
  line: 148
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: a claim pays the caller the token amount the signature approved
  for:
  - what
- id: signer
  call: '0xbfaf9335f994991c25dbcee7cba0107e02fd1c64'
  fn: signer()(address)
  is: '0xc1a1bbdba503ceec423fc4815e4b14e09ab42c32'
  says: the stored signer at the block
  for:
  - evidence-3
  - what
- id: signer-eoa
  code: '0xc1a1bbdba503ceec423fc4815e4b14e09ab42c32'
  is: empty
  says: the signer's account holds no code at the block, so its signatures recover today
  for:
  - evidence-3
  - justification
- id: rotate
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: src/MultiTokenClaim.sol
  lines:
  - 163
  - 169
  has: signer = _signer;
  says: setSigner writes the stored signer, which is how the key is replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-owner
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: src/MultiTokenClaim.sol
  line: 165
  has: external onlyOwner {
  says: only the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xbfaf9335f994991c25dbcee7cba0107e02fd1c64'
  fn: owner()(address)
  is: '0xfed907d5c101d3b7621698b90068dc2c61e3eaa1'
  says: the account that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xfed907d5c101d3b7621698b90068dc2c61e3eaa1'
  min: 1
  says: the owner account has sent transactions, so it is a live key that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xbfaf9335f994991c25dbcee7cba0107e02fd1c64'
  fn: paused()(bool)
  is: false
  says: claims are open at the block
  for:
  - evidence-3
  - what
- id: claimed
  call: '0xbfaf9335f994991c25dbcee7cba0107e02fd1c64'
  fn: isClaimed(uint256)(bool)
  args:
  - 1
  is: true
  says: claim 1 has been used, so the claim path and its signer have been used here
  for:
  - evidence-3
- id: initialized
  call: '0xbfaf9335f994991c25dbcee7cba0107e02fd1c64'
  fn: initialize(address,address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  reverts_with: '0xf92ee8a9'
  says: the proxy is already initialized (InvalidInitialization), so the stored signer can be replaced only through
    setSigner
  for:
  - notes
- id: no-1271
  selector: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check, so a signer with real code is never asked another way
  for:
  - evidence-1
  - what
- id: rescue
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: src/MultiTokenClaim.sol
  lines:
  - 172
  - 180
  has: IERC20(token).safeTransfer(to, amount);
  says: the owner can send the contract's tokens anywhere, so a claim can be paid by hand
  for:
  - notes
- id: pause
  source: '0x6f27c41c3c589093365e7edd6c818ca5c2a32a93'
  file: src/MultiTokenClaim.sol
  lines:
  - 182
  - 185
  has: function pause() external onlyOwner
  says: the owner can stop every claim without anyone migrating
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns empty output for an account with real code, and still recovers an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bfaf9335, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-67, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiTokenClaim (the proxy 0xbfaf9335 over the verified 0x6f27c41c) pays ERC-20 claims against
    an EIP-712 signature over the caller, token, amount, claimId and deadline, recovered with ECDSA and required
    to equal the stored signer, which setSigner (onlyOwner) replaces; the owner 0xfed907d5 is a live EOA (nonce
    28) and there is no ERC-1271 path. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). Claims are open
    at the block (claim 1 used, not paused) and the address holds /bin/bash. Kept PQ-17 rather than PQ-15 because
    the owner can already pause every claim or pay any claim by hand with rescueTokens without anyone migrating,
    which the card''s notes say. Refuter agreed; the reader added the live state to What happens and re-checked.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim recovers with ECDSA and must equal the stored signer, which setSigner replaces for a live EOA owner; no ERC-1271 selector exists and claims are open at the block."
  claims: "23dfaa6423167fc69022e5dc20a292fd983ef1e907cea36c488456937b02b288"
related: []
---

## What happens

The contract pays ERC-20 claims against an EIP-712 signature from one stored signer. Claims are open at the block; if the key's account takes real code, every claim fails, and EIP-7702 still works. The owner can replace the key with setSigner; old-key claims then stop matching.

## Evidence

- The [verified source](https://etherscan.io/address/0x6f27c41c3c589093365e7edd6c818ca5c2a32a93#code) recovers each claim's signature with ECDSA and rejects it unless the stored signer matches.
- The [owner](https://etherscan.io/address/0xfed907d5c101d3b7621698b90068dc2c61e3eaa1) can replace the signer with setSigner, and it has sent transactions.
- The [signer](https://etherscan.io/address/0xc1a1bbdba503ceec423fc4815e4b14e09ab42c32) holds no code, claims are not paused, and claim 1 is already used.

## Reviewer notes

### Mechanism

claim (src/MultiTokenClaim.sol lines 118-149) builds an EIP-712 digest over the caller, token, amount, claimId and deadline (line 141), recovers the signature with ECDSA.recoverCalldata and reverts InvalidSignature unless the result equals the stored signer (line 142); it then sets the claim bit and transfers the token to the caller (lines 144-148). The stored signer is written only by initialize (line 104) and by setSigner (lines 163-169), which is onlyOwner. The ECDSA library turns a recovery that yields no address into a revert (ECDSA.sol lines 190-192 and 277), so under EIP-8151 a signer whose account has real code makes every claim revert. No ERC-1271 path exists: the isValidSignature selector is absent from the runtime code. owner() is 0xfed907d5c101d3b7621698b90068dc2c61e3eaa1, an EOA with a non-zero nonce, so setSigner is callable today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the implementation's runtime code has no isValidSignature selector, and claim only calls ECDSA.recoverCalldata (line 142).
- Ruled out: No other writer of the stored signer: initialize (line 104) and setSigner (line 168) are its only writes, and initialize reverts on this proxy because it is already initialized.
- Ruled out: This address is not an unused implementation: it is the proxy, and it has a signer, an owner and claim 1 already used.
- Ruled out: Not PQ-15: the owner can already stop every claim by pausing (claim is whenNotPaused, pause is onlyOwner) and can pay any claim by hand with rescueTokens (lines 172-180) without anyone migrating, so this stays a notice.
- Ruled out: No fixed gas amount: the only recovery is Solidity's ecrecover builtin through ECDSA.recoverCalldata, which sets no gas limit of its own.
- Ruled out: No gas-limit finding: the dossier holds no replay of a claim transaction, and no transaction of this contract's own is known to fail at its sender's limit.
- Ruled out: Copies: the row counts one address running this code, so the card covers this proxy alone.
- Ruled out: Holdings read at the block: 0 ETH and 1,000 raw units of USDT (0.001 USDT), the one priced token held, so no priced value is at stake; tokens outside the registry's list were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
