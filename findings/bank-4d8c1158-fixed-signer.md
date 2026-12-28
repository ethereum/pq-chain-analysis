---
id: bank-4d8c1158-fixed-signer
format: 2
title: Token claims stop if their fixed signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the token claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  name: Bank
  code: verified
  code_url: https://etherscan.io/address/0x4d8c115804767cf5c579ab240870b1a541518a9a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new claim contract with a new signer before the trusted signer's account moves to real code; this
  key cannot be replaced.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  file: src/BankClaimOnce.sol
  line: 44
  has: address signer = msgForSign.recover(signature);
  says: the claim's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  file: src/BankClaimOnce.sol
  lines:
  - 45
  - 50
  has: if iszero(eq(signer, trustedSignerAddress))
  says: the claim reverts unless the recovered address is trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  file: src/BankClaimOnce.sol
  line: 12
  has: address immutable public trustedSigner;
  says: trustedSigner is an immutable, fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  file: src/BankClaimOnce.sol
  line: 22
  has: trustedSigner = _signer;
  says: trustedSigner is set only in the constructor
  for:
  - action
- id: transfer
  source: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  file: src/BankClaimOnce.sol
  line: 64
  has: IERC20(token).safeTransferFrom(wallet, msg.sender, amount);
  says: a claim pulls the tokens from the wallet to the claimant
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
- id: signer-eoa
  code: '0xa80749450a6134fcdd9a2657460916b78be855c5'
  is: empty
  says: the trusted signer has no code at the block
  for:
  - justification
- id: signer
  call: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  fn: trustedSigner()(address)
  is: '0xa80749450a6134fcdd9a2657460916b78be855c5'
  says: the trusted signer
  for:
  - notes
- id: paused
  call: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-2
  - what
- id: token
  call: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  fn: token()(address)
  is: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  says: the claimed token
  for:
  - what
- id: symbol
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: symbol()(string)
  is: SUPER
  says: the token is SUPER
  for:
  - notes
- id: wallet
  call: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  fn: wallet()(address)
  is: '0xc99eece57ad9bc3b0f5b4ac9d692809075b2bf4f'
  says: the wallet claims are paid from
  for:
  - evidence-2
  - whose
- id: wallet-eoa
  code: '0xc99eece57ad9bc3b0f5b4ac9d692809075b2bf4f'
  is: empty
  says: the wallet is an account without code
  for:
  - whose
- id: balance
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc99eece57ad9bc3b0f5b4ac9d692809075b2bf4f'
  is: '41210698300000000000000'
  says: the wallet holds 41,210.6983 SUPER
  for:
  - evidence-2
- id: allowance
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: allowance(address,address)(uint256)
  args:
  - '0xc99eece57ad9bc3b0f5b4ac9d692809075b2bf4f'
  - '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  is: '115792089237316195423570985008687907853269984665640564018075182107913129639935'
  says: the wallet approved this contract for far more than its balance
  for:
  - evidence-2
- id: held
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  is: '0'
  says: the contract itself holds no SUPER
  for:
  - whose
- id: admin-role
  call: '0x4d8c115804767cf5c579ab240870b1a541518a9a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb2d216d44d6f0359bee4ccfa4f6c0fbda7241352'
  is: true
  says: the deployer 0xb2d216d4... holds DEFAULT_ADMIN_ROLE, which alone can unpause
  for:
  - what
- id: admin-eoa
  code: '0xb2d216d44d6f0359bee4ccfa4f6c0fbda7241352'
  is: empty
  says: the admin has no code
  for:
  - what
- id: admin-live
  nonce: '0xb2d216d44d6f0359bee4ccfa4f6c0fbda7241352'
  min: 1
  says: the admin has sent transactions
  for:
  - what
- id: "who-sends"
  source: "0x4d8c115804767cf5c579ab240870b1a541518a9a"
  file: "src/BankClaimOnce.sol"
  line: 33
  has: "require(!alreadyWithdraw[msg.sender], \"Already withdraw\");"
  says: "withdraw acts for its sender: claimants send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bank pays SUPER claims from an operator wallet only on a signature from trustedSigner, immutable
    with no setter or proxy. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only if that key moves to real code.
    Paused at the block. Reader correction answering the refuter''s open path-closed attempt: the deployer 0xb2d216d4
    (XATU''s creation record) holds DEFAULT_ADMIN_ROLE at the block, has no code and has sent 18 transactions, so
    claims can resume; checks added and the open question removed.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims require immutable trustedSigner; paused, and the deployer holds DEFAULT_ADMIN_ROLE with no code and 18 transactions"
  claims: "042c1baac1a9c7edc7edd08eb9f84876e779d89471ac559efe694a295bc2a79e"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable trustedSigner (checked); claims pay from the operator's wallet, the contract holds no SUPER, and a refused claim loses no deposit. Paused with a live admin."
  claims: "9c5272ea35cc168a8c87732419beb1e92773dfcc7d8f7c6860aeba9f6974eb97"
related: []
---

## What happens

This contract pays SUPER token claims from an operator wallet when a claim is signed by one trusted signer, fixed at deployment. If that signer's account moves to real code, every claim is refused. Claimants cannot make it vouch. Claims are paused; a live admin can resume them.

## Evidence

- [withdraw](https://etherscan.io/address/0x4d8c115804767cf5c579ab240870b1a541518a9a#code) recovers the claim's signature with ECDSA and reverts unless it is trustedSigner, an immutable set at deployment.
- The [contract](https://etherscan.io/address/0x4d8c115804767cf5c579ab240870b1a541518a9a#readContract) is paused; its operator wallet holds 41,210.7 SUPER and has approved it for far more than that.

## Reviewer notes

### Mechanism

withdraw(amount, pid, signature) (BankClaimOnce.sol, lines 28-66) hashes (this, amount, msg.sender, chainid, pid) as an eth-signed message, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover only, no ERC-1271), and reverts with Unauthorized unless it equals the immutable trustedSigner (line 12, set in the constructor at line 22). It then marks the pid and the caller as used and pulls the amount of token from wallet with safeTransferFrom. The admin can change token and wallet (lines 76-82) and pause or unpause (lines 68-74), but nothing sets trustedSigner, and the code is not a proxy. At block 26,438,999 trustedSigner 0xa807...55c5 has no code and nonce 0; wallet 0xc99e...bf4f is an account without code holding 41,210.6983 SUPER with an allowance to this contract far above that balance; the contract is paused and holds nothing. Amended text: claimants need the key's signature and lose the token claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: withdraw uses ECDSA.recover only (lines 44-51).
- Ruled out: a direct path: no function pays a claim without the signature; the admin functions change only token, wallet and the pause (lines 68-82).
- Ruled out: a key already with code: trustedSigner has no code and nonce 0 at the block.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call through the library, forwarding all gas.
- Ruled out: a signature rechecked later: the claimant submits the signature itself and gets paid at once; nothing is held by another party and checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
