---
id: credits-47964e9f-fixed-signer
format: 2
title: Credit vouchers stop working if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the contract cannot replace that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  name: CREDITs
  code: verified
  code_url: https://etherscan.io/address/0x47964e9f91c888eea2329309a88352f43bec31f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb53139a490aa9e6ae009f143805d5e5bd7791bdd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: ecdsa
  source: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  file: SignatureParser_new.sol
  line: 24
  has: return ecrecover(hash, v, r, s);
  says: the voucher's signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  file: ERC20.sol
  line: 380
  has: require(signer == addr, 'Invalid Signature');
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  file: ERC20.sol
  line: 375
  has: require(msg.sender == receiver, "Invalid sender");
  says: the user named as receiver sends the transaction that checks the voucher
  for:
  - evidence-1
  - what
- id: mint
  source: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  file: ERC20.sol
  lines:
  - 283
  - 287
  has: require(_isValidSignature(account, amount, nonce, signature), "Invalid Signature");
  says: mintCredits mints to the account only when the signature check passes
  for:
  - evidence-1
  - what
- id: airdrop
  source: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  file: ERC20.sol
  lines:
  - 447
  - 451
  has: require(_isValidSignature(receiver, amount, signature), "Invalid Signature");
  says: claimAirdrop mints to the receiver only when the signature check passes
  for:
  - evidence-1
  - what
- id: decl
  source: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  file: SignatureParser_new.sol
  line: 5
  has: address public signer = 0x32f33EE03c50C3bFA057B5fd38aeb872A301c2cc;
  says: the signer is set at its declaration
  for:
  - evidence-2
  - justification
  - what
- id: slot0
  storage: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  slot: '0x0'
  is: '0x00000000000000000000000032f33ee03c50c3bfa057b5fd38aeb872a301c2cc'
  says: the stored signer at the block is still the declared key
  for:
  - evidence-2
  - justification
  - what
- id: nosetter1
  selector: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the runtime code
  for:
  - evidence-2
  - what
- id: nosetter2
  selector: '0x47964e9f91c888eea2329309a88352f43bec31f5'
  fn: updateSigner(address)
  absent: true
  says: no updateSigner function in the runtime code
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x32f33ee03c50c3bfa057b5fd38aeb872a301c2cc'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
- id: signernonce
  nonce: '0x32f33ee03c50c3bfa057b5fd38aeb872a301c2cc'
  is: 3
  says: the signer account has sent 3 transactions
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47964e9f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BattleStar CREDITs: mints only against vouchers from one signer key set at its declaration with no
    setter; users send their own vouchers (msg.sender == receiver), and minting is still open. PQ-17 INFORMATIONAL
    with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Kept a candidate: the action is empty
    because nobody established who holds the key (not the owner), and whose the 275,300 CREDIT it holds is is open.
    Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. BattleStar CREDITs: mints only against vouchers from one signer key set at its declaration with no setter; users send their own vouchers (msg.sender == receiver), and minting is still open. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Kept a candidate: the action is empty because nobody established who holds the key (not the owner), and whose the 275,300 CREDIT it holds is is open. Refuter agrees; no corrections."
  claims: "9a7c44fe31a1ff366f9d84214e4fce3a9a17d3d257a6fef549409b808711f0d6"
related: []
---

## What happens

BattleStar CREDITs mints credits to a user who sends a voucher signed by one key set in the contract, which no function replaces. If that key's account takes real code, vouchers fail; the users who send them cannot make the key vouch. An EIP-7702 delegation keeps working.

## Evidence

- [mintCredits and claimAirdrop](https://etherscan.io/address/0x47964e9f91c888eea2329309a88352f43bec31f5#code) recover the voucher's signer with ECDSA, compare it with the stored signer, and require the caller to be the receiver.
- The [signer](https://etherscan.io/address/0x32f33ee03c50c3bfa057b5fd38aeb872a301c2cc) is set where it is declared and no function writes it; it is an ordinary account with 3 sent transactions.

## Reviewer notes

### Mechanism

mintCredits (ERC20.sol 283-289) and claimAirdrop (447-453) call _isValidSignature (371-393), which requires msg.sender == receiver, hashes receiver, amount (and the receiver's nonce for mintCredits) with the eth_sign prefix, recovers the address with ecrecover (SignatureParser_new.sol line 24) and requires it to equal signer. signer is a storage variable (slot 0) initialised at its declaration (SignatureParser_new.sol line 5); no function in the verified source writes it, and the contract is not a proxy. Under EIP-8151 a signer account with real code makes ecrecover return nothing unless that account vouches in the same transaction; the transaction is sent by the user who holds the voucher (the caller must be the receiver), so the signer's code does not run first unless the user calls it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: _isValidSignature has none (ERC20.sol 371-393).
- Ruled out: a setter for signer: none of setSigner, updateSigner or changeSigner is in the runtime code, and no function in the source writes signer; owner functions set only mint flags and the whitelist.
- Ruled out: a closed path: mintCredits and claimAirdrop have no pause or flag; isMinting and isTokenMinting gate only the paid mint paths.
- Ruled out: key state: slot 0 holds 0x32f3...c2cc, which has no code and nonce 3 at the block.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity built-in, which forwards all gas.

### Questions

- Who holds the signer key 0x32f33ee03c50c3bfa057b5fd38aeb872a301c2cc (the team's server, the owner 0xb531...1bdd, or another party)? The action stays empty until that is known.
- Is the signed mint path still used? The dossier has no activity data for this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
