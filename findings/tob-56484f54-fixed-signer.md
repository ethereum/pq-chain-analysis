---
id: tob-56484f54-fixed-signer
format: 2
title: Whitelist mints stop if the fixed signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  name: TOB
  code: verified
  code_url: https://etherscan.io/address/0x56484f540a9ec6245546dee71a78896e36f83b4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x671f658a6a234119d84d81bcf18767f64554e760'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist key's account free of real code while whitelist mints are wanted, or deploy a new contract.
evidence_level: source
checks:
- id: signer-const
  source: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  file: TOB.sol
  line: 1460
  has: address private constant signer = 0xA9640de361D1aCf02269fABF4961464BfeD60Af9;
  says: the whitelist signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  file: TOB.sol
  line: 1519
  has: require(OriginalLogic._isWhitelisted(msg.sender, signature) == signer, "Must be whitelisted");
  says: mintWhitelist reverts unless the recovered address equals the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  file: TOB.sol
  line: 1446
  has: address singer = chash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA over an EIP-191 hash of the caller
  for:
  - what
- id: white-max
  source: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  file: TOB.sol
  line: 1416
  has: uint256 public constant WHITE_MINT_MAX = 15;
  says: whitelist buyers may mint up to 15
  for:
  - what
- id: sale-max
  source: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  file: TOB.sol
  line: 1417
  has: uint256 public constant SALE_MINT_MAX = 10;
  says: public buyers may mint up to 10
  for:
  - what
- id: public-mint
  source: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  file: TOB.sol
  lines:
  - 1526
  - 1543
  has: function mint(uint8 _mintAmount)
  says: the public mint takes no signature
  for:
  - what
- id: signer-nocode
  code: '0xa9640de361d1acf02269fabf4961464bfed60af9'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - action
  - justification
- id: signer-nonce
  nonce: '0xa9640de361d1acf02269fabf4961464bfed60af9'
  is: 0
  says: the signer key has never sent a transaction, so it is presumed live
  for:
  - action
- id: stage
  call: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  fn: saleStage()(uint8)
  is: 2
  says: the sale is in its public stage, where both mints are open
  for:
  - evidence-2
  - what
- id: paused
  call: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - evidence-2
  - what
- id: supply
  call: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  fn: totalSupply()(uint256)
  is: 164
  says: 164 tokens are minted
  for:
  - evidence-2
- id: allgas
  bytecode: '0x56484f540a9ec6245546dee71a78896e36f83b4d'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL with all remaining gas
  for:
  - notes
- id: "who-sends"
  source: "0x56484f540a9ec6245546dee71a78896e36f83b4d"
  file: "TOB.sol"
  line: 1522
  has: "_safeMint(msg.sender, supply + START_AT + i);"
  says: "mintWhitelist acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-56484f54, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Original Bat NFT (verified): the whitelist mint accepts signatures only from the constant
    0xA964...0Af9 (no code, nonce 0), no setter, no ERC-1271; stage 2, not paused, 164 of 10,000 minted; the public
    mint needs no signature but allows fewer per buyer, so it is not the same act. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The Original Bat NFT (verified): the whitelist mint accepts signatures only from the constant 0xA964...0Af9 (no code, nonce 0), no setter, no ERC-1271; stage 2, not paused, 164 of 10,000 minted; th..."
  claims: "f3ab325886e74c9a24c797e67c8990615c91e17f9202a9972517d91ce2505cc9"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Whitelist mints are a refused act; the public mint needs no signature and neither mint is payable; the signer is a constant with no code; all 13 checks pass."
  claims: "88bab7cda146944687c7f49673ee8ad44dc71d352969c1cdd3ec069aaae973e0"
related: []
---

## What happens

This NFT sale lets whitelisted buyers mint up to 15 tokens each with a signature from one key fixed in its code. If that key's account takes real code, every whitelist mint fails. Allowlisted buyers cannot make it vouch. The sale is open, and the public mint, up to 10 each, needs no signature.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x56484f540a9ec6245546dee71a78896e36f83b4d#code) reverts unless the signature recovers to 0xA9640de361D1aCf02269fABF4961464BfeD60Af9, a constant in the code.
- [saleStage](https://etherscan.io/address/0x56484f540a9ec6245546dee71a78896e36f83b4d#readContract) is 2, the public stage, and paused is false; 164 of 10,000 tokens are minted.

## Reviewer notes

### Mechanism

mintWhitelist (lines 1505-1524) checks pause, stage 1 or 2 and a cap of 15 per caller (OriginalLogic._canMint, lines 1427-1433), then requires that ECDSA.recover of the EIP-191 hash of "The original bat" and msg.sender (lines 1445-1446) equals the private constant signer (line 1460, compared at line 1519). The constant is in the runtime code and the contract is not a proxy, so only a new deployment changes the key. mint (lines 1526-1543) needs no signature in stage 2 and allows 10 per tx.origin, sharing the same counter. Neither mint function is payable and the contract holds no ETH, so no money is at stake here; whitelisted buyers lose the 5 extra mints and the stage 1 early access. The owner (an EOA with 22 transactions) can pause or move to stage 3, which ends all minting, but cannot change the signer. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the only call to the precompile is a STATICCALL with all remaining gas (GAS before STATICCALL), so there is no fixed-gas-recovery issue and the dossier lists no such row.
- Ruled out: an ERC-1271 path for a signer with code: ECDSA.recover (lines 1325-1354) has none.
- Ruled out: a closed path: at the block saleStage is 2 and paused is false, so whitelist mints are open; the signer has no code and has sent no transaction, so it is presumed live.
- Ruled out: a setter for the signer: it is a constant (line 1460); no function writes it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
