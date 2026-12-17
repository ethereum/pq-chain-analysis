---
id: hardcaptoken-d1e86646-signed-shortcut-lost
format: 2
title: WorldCup holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  name: HardcapToken
  code: verified
  code_url: https://etherscan.io/address/0xd1e8664620bd3c4a252734264109cabacfeb3402#code
  copies: 2
  family: eeaa35a09233553f1a5e68ce878236ec
  admin: '0xfe4fe5c3a93c552a431f540417023eaf4bfeb85d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell future holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  fn: symbol()(string)
  is: WorldCup
  says: the token's symbol is WorldCup
  for:
  - what
- id: supply
  call: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - action
  - evidence-3
  - what
- id: mintable
  call: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  fn: remainingMintable()(uint256)
  is: 1000000000000000000000000000
  says: a billion tokens can still be minted
  for:
  - what
- id: minting-open
  call: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  fn: mintingFinished()(bool)
  is: false
  says: minting is not finished at the block
  for:
  - what
- id: permit-fn
  selector: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-recover
  source: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered signer must equal the holder (the owner argument)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a matching permit sets the holder's allowance
  for:
  - what
- id: ecrecover-builtin
  source: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: ecrecover-zero
  source: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 192
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is refused as an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-body
  source: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve takes the allowance's owner from the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-src
  source: '0xd1e8664620bd3c4a252734264109cabacfeb3402'
  file: project/contracts/HardcapToken.sol
  line: 42
  has: function mint(address to, uint256 amount) external onlyOwner canMint {
  says: mint is owner-only
  for:
  - evidence-3
  - what
- id: owner-live
  nonce: '0xfe4fe5c3a93c552a431f540417023eaf4bfeb85d'
  is: 21
  says: the owner account has sent 21 transactions, a live key
  for:
  - what
- id: owner-delegated
  code: '0xfe4fe5c3a93c552a431f540417023eaf4bfeb85d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account runs an EIP-7702 delegation at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d1e86646, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: not a defect in the card, but a datum I could not re-check: the header''s ''(this address)'' (contract.copies
    2, family eeaa35a09233553f1a5e68ce878236ec) comes from the study''s row, is absent from the published results
    tables (code_family.csv, family_value.csv, copies/), and no wide scan is possible through the gateway; it changes
    no reader-visible claim, since $0 is this address''s own either way'
- who: reader-139, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as an INFORMATIONAL PQ-19 migration notice: the chain token is Fantasy League World Cup (symbol
    WorldCup) on OZ 5.6.1 ERC20Permit; permit recovers with ECDSA only and neither ERC-1271 selector is in the 5,062-byte
    runtime, direct approve keeps working, 7702 delegations still sign. Nothing minted (supply 0) but minting is
    open: 1e24 units remain under the hardcap and the owner is a live account with a 7702 delegation, so the notice
    is about future holders. Refuter agreed, 17 checks; one datum flagged uncheckable without a wide scan: the row
    copies-2 / family eeaa35a0 appears in no published results table, and this card covers this address only.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok at the block and the card states the dormancy honestly: supply zero, minting open with 1e24 units under the hardcap, permit ECDSA-only with no ERC-1271 selector and approve signature-free. An INFORMATIONAL PQ-19 migration notice about future holders is the right rating."
  claims: "a5974bca0ef90c754150e0c5fdc82598893237d992761c8efeab97dcd302691e"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: all facts and checks re-ran clean on the node at the block, the pattern and rating match the rules, and no other card covers the same issue"
  claims: "a5974bca0ef90c754150e0c5fdc82598893237d992761c8efeab97dcd302691e"
related: []
---

## What happens

The WorldCup token lets a holder approve a spender by signed permit or a direct approve call; nothing is minted yet, and the owner can mint a billion tokens. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and the direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0xd1e8664620bd3c4a252734264109cabacfeb3402#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd1e8664620bd3c4a252734264109cabacfeb3402#code) sets the caller's own allowance without a signature.
- [mint](https://etherscan.io/address/0xd1e8664620bd3c4a252734264109cabacfeb3402#code) is owner-only; the token has no supply at this block.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 50-65) checks the deadline, hashes the permit struct with the token's EIP-712 domain and the holder's nonce, and recovers the signer with ECDSA (line 59); it sets the allowance only when the recovered address equals the owner argument (lines 60-62). ECDSA.recover calls the ecrecover precompile through the Solidity builtin (ECDSA.sol, line 190) and treats an empty answer as an invalid signature (lines 191-192), so under EIP-8151 a holder whose account takes real code cannot permit; an account holding an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 120-124) sets the caller's own allowance with no signature. mint (HardcapToken.sol, line 42) is owner-only and capped by the immutable hardcap; at the block nothing is minted, minting is open, and the owner account itself is an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, which still recovers today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and the verified source never calls the holder's account; permit compares the recovered address with the owner argument only.
- Ruled out: a second signed path: the only ecrecover call in the verified source is ECDSA.sol line 190, reached only by permit; HardcapToken itself adds mint, finishMinting, remainingMintable and mintedPercent, none signed.
- Ruled out: a fixed gas amount on the recovery: the source calls the ecrecover builtin, which forwards all gas, not a constant below the new recovery price.
- Ruled out: a closed path or an empty mint: mintingFinished() is false and remainingMintable() is 1 billion tokens at the block, and the owner account has sent 21 transactions, so the signed path can come into use; the finding states that nothing is minted yet.
- Ruled out: the copy: the study's tables count 2 addresses on this code; this review read this address alone, and no table in this repository names the other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
