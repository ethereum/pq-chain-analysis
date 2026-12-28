---
id: mtrxfreemnt-d98ebfea-fixed-signer
format: 2
title: NFT mint loses its signed prices if the fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint at the signed price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  name: MTRXFREEMNT
  code: verified
  code_url: https://etherscan.io/address/0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x136caa995d37007682958c70770c71747794184e'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the price signer's account free of real code while signed prices are wanted, or deploy a new contract
  with another key.
evidence_level: source
checks:
- id: signer-const
  source: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  file: MTRXFREE.SOL
  line: 13
  has: address public immutable signer = 0x20b1897FfEb6883533851FA4a8C6b1712239A152;
  says: the signer is an immutable fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-bytes
  bytecode: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  has: 20b1897ffeb6883533851fa4a8c6b1712239a152
  says: the signer address is embedded in the runtime code
  for:
  - action
  - justification
- id: compare
  source: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  file: MTRXFREE.SOL
  line: 33
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: the recovered address is compared with the fixed signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  file: MTRXFREE.SOL
  line: 38
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: fallback
  source: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  file: MTRXFREE.SOL
  line: 24
  has: 'uint256 finalPrice = verifySignature(msg.sender, priceInWei, signature) ? priceInWei : FALLBACK_PRICE;'
  says: a signature that does not match makes the mint cost the fallback price
  for:
  - evidence-1
  - what
- id: fallback-price
  call: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  fn: FALLBACK_PRICE()(uint256)
  is: '50000000000000000000'
  says: the fallback price is 50 ETH
  for:
  - what
- id: supply
  call: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token has been minted
  for:
  - what
- id: signer-code
  code: '0x20b1897ffeb6883533851fa4a8c6b1712239a152'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x20b1897ffeb6883533851fa4a8c6b1712239a152'
  is: 0
  says: the signer account has sent no transaction
  for:
  - evidence-2
- id: withdraw
  source: '0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7'
  file: MTRXFREE.SOL
  lines:
  - 66
  - 67
  has: payable(owner()).transfer(address(this).balance);
  says: mint payments are withdrawn by and to the owner
  for:
  - whose
- id: "who-sends"
  source: "0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7"
  file: "MTRXFREE.SOL"
  line: 27
  has: "_safeMint(msg.sender, 1);"
  says: "mint acts for its sender: minters send it with the signature"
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
- who: r-d98ebfea, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MTRX free mint (verified): signed prices are checked by plain ecrecover against an immutable
    signer 0x20b1...a152 (no code, nonce 0); a mint without a valid signature still goes through at the 50 ETH fallback,
    so only signed prices stop (liveness). Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter
    agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MTRX free mint (verified): signed prices are checked by plain ecrecover against an immutable signer 0x20b1...a152 (no code, nonce 0); a mint without a valid signature still goes through at the 50 E..."
  claims: "67fc91fafcf0173280933bdcbe69727d663d6ddb56a0755cf61b3cb25c8f3ac6"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A mint at the signed price is a refused act (the fallback price is 50 ETH, paid by the minter in the call); the signer is an immutable, the owner only withdraws; all 11 checks pass."
  claims: "2ff42c2ee4cf78aa1144500aecb4f1fcc4e639abf6241bf6b01202e2f1e07a91"
related: []
---

## What happens

This NFT collection mints at a price signed by one key fixed in its code; any other mint costs 50 ETH. If that key's account takes real code, every signed price fails and mints cost 50 ETH. Minters cannot make it vouch; an EIP-7702 delegation keeps working. No token has been minted yet.

## Evidence

- [mint](https://etherscan.io/address/0xd98ebfeac3cc0017fc7225ae2c8ac9a260d446b7#code) charges the signed price only when ecrecover returns the immutable signer, else 50 ETH.
- The [signer](https://etherscan.io/address/0x20b1897ffeb6883533851fa4a8c6b1712239a152) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

mint (MTRXFREE.SOL lines 20-28) calls verifySignature with msg.sender and the price; verifySignature (lines 30-34) hashes them with the Ethereum signed-message prefix, recoverSigner calls ecrecover (line 38), and the result is compared with signer, an immutable set to 0x20b1897f...a152 in its declaration (line 13). A mismatch does not revert: the price becomes FALLBACK_PRICE, 50 ETH (lines 12, 24). The owner can only set the base URI and extension and withdraw (lines 58-68); nothing sets signer, and the contract is not upgradeable. Amended text: minters need the key's signature and lose the mint at the signed price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter or upgrade for the signer: signer is immutable (line 13) and embedded in the runtime code; the owner's functions are setBaseURI, setBaseExtension and withdraw (lines 58-68), and the tool found no proxy.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature compares the ecrecover result only (lines 30-38).
- Ruled out: a key already unusable: the signer account has no code and nonce 0 at the block, so it is presumed live.
- Ruled out: a closed path: totalSupply is 0 of 888 and there is no pause, so the mint is open.
- Ruled out: a failure with nobody migrating: ecrecover is a plain Solidity call that forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
