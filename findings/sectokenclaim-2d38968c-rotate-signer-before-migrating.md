---
id: sectokenclaim-2d38968c-rotate-signer-before-migrating
format: 2
title: 'SECTokenClaim: replace the signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  name: SECTokenClaim
  code: verified
  code_url: https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code
  copies: 2
  family: 249daade567343b57684cbd07d4776fc
  upgradeable: 'no'
  admin: '0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  file: SECTokenClaim.sol
  line: 73
  has: address recovered = ethHash.recover(signature);
  says: claim recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  file: SECTokenClaim.sol
  line: 74
  has: require(recovered == signer, "Invalid signature");
  says: claim accepts only the address stored in signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  file: SECTokenClaim.sol
  line: 20
  has: return ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly with all gas
  for:
  - justification
  - what
- id: pays
  source: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  file: SECTokenClaim.sol
  line: 86
  has: require(secToken.transfer(msg.sender, amount), "Token transfer failed");
  says: claim transfers the contract's SEC tokens to the caller
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  file: SECTokenClaim.sol
  lines:
  - 109
  - 113
  has: function setSigner(address newSigner) external onlyOwner
  says: setSigner is owner-only and replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  file: SECTokenClaim.sol
  line: 111
  has: signer = newSigner;
  says: setSigner writes the new signer into storage
  for:
  - action
  - evidence-2
  - what
- id: onlyowner
  source: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  file: SECTokenClaim.sol
  lines:
  - 50
  - 53
  has: require(msg.sender == owner, "Not owner");
  says: only the stored owner passes the onlyOwner check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  fn: owner()(address)
  is: '0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2'
  says: the owner at the block is 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: signer
  call: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  fn: signer()(address)
  is: '0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2'
  says: the stored signer at the block is 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2'
  is: 296
  says: the owner account has sent transactions and is live at the block
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer account holds an EIP-7702 delegation that keeps recovering
  for:
  - evidence-3
  - justification
  - what
- id: open
  call: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  fn: claimsOpen()(bool)
  is: true
  says: claims are open at the block
  for:
  - what
- id: token-address
  call: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  fn: secToken()(address)
  is: '0x9b81520008cdb9609fe3cc2ca3769a633402ca3e'
  says: the token contract the claim pays from is 0x9b81520008cdb9609fe3cc2ca3769a633402ca3e
  for:
  - evidence-1
  - what
- id: token-symbol
  call: '0x9b81520008cdb9609fe3cc2ca3769a633402ca3e'
  fn: symbol()(string)
  is: SEC
  says: the token contract's symbol is SEC
  for:
  - evidence-1
  - what
- id: token-balance
  call: '0x9b81520008cdb9609fe3cc2ca3769a633402ca3e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  is: 0
  says: the claim contract holds no SEC tokens at the block
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x2d38968c159f86ccf44894e2889c86a3d09e8eb8'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2d38968c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SECTokenClaim accepts a claim only on an ECDSA signature of its stored signer, and the owner
    (the same account) can replace that key with setSigner. The study filed the row LOW; a notice that breaks only
    when that key holder moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed
    on every part. The signer currently holds an EIP-7702 delegation, which still recovers, and the contract holds
    no tokens so no claim pays yet. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: SECTokenClaim.sol 73-74 recovers and matches the stored signer; setSigner is owner-only and owner, signer and claimsOpen are read at the block."
  claims: "32fd1f86fd4980274c7ab184d81d6b1f961e39d8e29d706eeeed06be6d428348"
related: []
---

## What happens

SECTokenClaim releases SEC tokens on an ECDSA signature from the signer it stores; claims are open and it holds no SEC tokens. If that account takes real code its signatures are refused; an EIP-7702 delegation still works. The owner is also the signer and can replace that key with setSigner.

## Evidence

- [claim](https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code) recovers the signature with ECDSA and accepts only the signer it stores; no ERC-1271 path exists, and the contract holds no SEC tokens.
- [setSigner](https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code) changes the signer, and only the owner can call it; the owner is [0x87b9…49d2](https://etherscan.io/address/0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2).
- The signer at the block is the same [0x87b9…49d2](https://etherscan.io/address/0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

claim (SECTokenClaim.sol, line 65) requires claimsOpen, a fee of 0.002 ETH, an unclaimed caller and a 65-byte signature over keccak256(abi.encodePacked(msg.sender, amount)). It recovers the signer with ECDSA at line 73 and requires recovered == signer at line 74; neither ERC-1271 selector appears in the runtime code. setSigner (line 109, onlyOwner at lines 50-53) writes a new signer at line 111. At block 26,438,999 owner() and signer() are both 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2, an account with nonce 296 whose code is an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. That delegation still recovers under EIP-8151; if the account takes real code, ecrecover returns nothing, recovered is zero and claim reverts on the signer check until setSigner replaces the signer. claimsOpen() is true and the contract's SEC balance is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and claim compares the recovered address only with the stored signer (line 74).
- Ruled out: Fixed or capped gas: ECDSA.recover calls ecrecover directly at line 20 with no literal gas amount, so nothing fails for everyone on activation day; not a gas finding.
- Ruled out: Path closed for good: claimsOpen() is true and signer() is set to a live account (nonce 296, EIP-7702 delegation); the owner can toggle claims or set another signer. The contract holds 0 SEC tokens at the block, so no claim can pay out until tokens are sent in, but the path is open and not closed for good.
- Ruled out: Signature rechecked later by another party: the signature is checked and used in the same claim call to pay the caller; no other party relies on it before the on-chain check, so this is not a signature-rechecked finding.
- Ruled out: Direct path: claim is the only function that pays tokens to a caller; withdrawTokens and withdrawETH are owner-only and send to an address the owner chooses, so a user has no direct path to the tokens without the signer's signature.
- Ruled out: Copies: the row counts 2 addresses running this code; this card states this address's own state and checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
