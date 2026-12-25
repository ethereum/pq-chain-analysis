---
id: bank-cc027bf5-fixed-signer
format: 2
title: Bank claims stop if its fixed signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc027bf599f5b22688b4474d9f77fed6a012778b'
  name: Bank
  code: verified
  code_url: https://etherscan.io/address/0xcc027bf599f5b22688b4474d9f77fed6a012778b#code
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
action: Deploy a new Bank with another signer before the trusted signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcc027bf599f5b22688b4474d9f77fed6a012778b'
  file: src/BankClaim.sol
  line: 42
  has: address signer = msgForSign.recover(signature);
  says: withdraw recovers the claim's signer with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xcc027bf599f5b22688b4474d9f77fed6a012778b'
  file: src/BankClaim.sol
  lines:
  - 43
  - 49
  has: if iszero(eq(signer, trustedSignerAddress))
  says: withdraw reverts unless the recovered address equals trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: immut
  source: '0xcc027bf599f5b22688b4474d9f77fed6a012778b'
  file: src/BankClaim.sol
  line: 12
  has: address immutable public trustedSigner;
  says: the trusted signer is an immutable set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0xcc027bf599f5b22688b4474d9f77fed6a012778b'
  file: src/BankClaim.sol
  line: 61
  has: IERC20(token).safeTransferFrom(wallet, msg.sender, amount);
  says: a claim pulls tokens from the operator's wallet to the caller
  for:
  - what
  - whose
- id: setters
  source: '0xcc027bf599f5b22688b4474d9f77fed6a012778b'
  file: src/BankClaim.sol
  lines:
  - 73
  - 79
  has: function setWallet(address newWallet)
  says: the admin setters change only token and wallet, not the signer
  for:
  - action
- id: signer
  call: '0xcc027bf599f5b22688b4474d9f77fed6a012778b'
  fn: trustedSigner()(address)
  is: '0xA80749450a6134fcDD9A2657460916b78bE855c5'
  says: the trusted signer at the block
  for:
  - notes
- id: signercode
  code: '0xa80749450a6134fcdd9a2657460916b78be855c5'
  is: empty
  says: the trusted signer has no code at the block
  for:
  - what
- id: paused
  call: '0xcc027bf599f5b22688b4474d9f77fed6a012778b'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: symbol
  call: '0x0df6e3000b680c6233690d61a2312a139dfcba4d'
  fn: symbol()(string)
  is: MOCKSUPER
  says: the claimed token is MOCKSUPER
  for:
  - what
- id: walletbal
  call: '0x0df6e3000b680c6233690d61a2312a139dfcba4d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb2d216d44d6f0359bee4ccfa4f6c0fbda7241352'
  is: '999480445000000000000000'
  says: the operator's wallet holds the claimable tokens
  for:
  - whose
- id: "who-sends"
  source: "0xcc027bf599f5b22688b4474d9f77fed6a012778b"
  file: "src/BankClaim.sol"
  line: 61
  has: "IERC20(token).safeTransferFrom(wallet, msg.sender, amount);"
  says: "withdraw acts for its sender: the user sends it with the signature"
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
- who: r-cc027bf5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bank pays signed token claims from the operator''s wallet only when the ECDSA signature recovers
    to trustedSigner, an immutable set at deployment that no function replaces. Migration notice (PQ-17), re-rated
    from MEDIUM to INFORMATIONAL: nothing breaks unless the signer moves its account to real code. Fix: a new Bank
    with another signer. The refuter agreed and checked that the operator wallet holds the admin and manager roles,
    so it can already void claims without migrating (not PQ-15). No corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: withdraw recovers and requires the immutable trustedSigner (BankClaim.sol:42-49), no setter replaces it, no other path pays; signer has no code at the block"
  claims: "898710b40f10face033264861b25c241a154e38c81568f5406b36d85bf524090"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "9de759900c851c0993bd4dc269283ad96d5a228dbe83b099d706a4b9411c266a"
related: []
---

## What happens

Bank pays a claim from the operator's wallet when the claim carries an ECDSA signature of one signer fixed at deployment. If that signer's account moves to real code, every claim is refused. Claimants cannot make it vouch. The contract is not paused and its token is named MOCKSUPER.

## Evidence

- [withdraw](https://etherscan.io/address/0xcc027bf599f5b22688b4474d9f77fed6a012778b#code) recovers the signer and reverts unless it equals the immutable trustedSigner.

## Reviewer notes

### Mechanism

withdraw (BankClaim.sol, lines 27-63) hashes (this, amount, msg.sender, chainid, pid) as an Ethereum signed message, recovers it with OpenZeppelin ECDSA (line 42) and reverts unless the result equals trustedSigner (lines 43-49), an immutable set in the constructor (lines 12, 21). It then marks pid used and pulls amount of token from wallet to the caller with transferFrom (line 61). The admin can change token and wallet (lines 73-79) and pause, but nothing replaces trustedSigner. At the block trustedSigner 0xa80749450a6134fcdd9a2657460916b78be855c5 has no code and nonce 0; the wallet holds 999,480.445 MOCKSUPER and has approved this contract for 9,999,500. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or second signed path: withdraw is the only payout and accepts only the recovered address (lines 27-63).
- Ruled out: a direct path without signature: no function moves the wallet's tokens without the signature.
- Ruled out: a rated issue: OpenZeppelin ECDSA uses ecrecover with all gas forwarded, so no fixed gas amount; the signer holds the signature it issues, nothing is rechecked against a party who acted on it.
- Ruled out: the contract holds no ETH or priced tokens; the claimed tokens sit in the operator's wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
