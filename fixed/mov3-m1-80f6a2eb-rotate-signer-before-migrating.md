---
id: mov3-m1-80f6a2eb-rotate-signer-before-migrating
format: 2
title: M1 NFT sale's whitelist signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace it with setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  name: MOV3_M1
  label: 'MOVΞ M1: M1 Token'
  code: verified
  code_url: https://etherscan.io/address/0x80f6a2eb89f2488479794629ab6f09a38a616dd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb457dd3e6d006289c24d086f7d683d25ca30138d'
value:
  usd: 1444
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  file: MOV3_M1.sol
  line: 123
  has: return (keccak256(data).toEthSignedMessageHash().recover(signature) == _signer);
  says: the signature is recovered with ECDSA and compared with the given signer
  for:
  - evidence-1
  - justification
  - what
- id: wl
  source: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  file: MOV3_M1.sol
  line: 103
  has: require(verifySignature(abi.encode(msg.sender, discounted), signature, signer), "Invalid signature provided");
  says: whitelistMint requires a signature from the stored signer over the buyer and the discount flag
  for:
  - evidence-1
  - justification
  - what
- id: price
  source: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  file: MOV3_M1.sol
  line: 42
  has: uint public constant DiscountedMintPrice = 0.2 ether;
  says: the discounted whitelist price is 0.2 ETH
  for:
  - what
- id: public
  source: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  file: MOV3_M1.sol
  lines:
  - 82
  - 86
  has: require(MintPrice == msg.value, "Incorrect ETH amount sent");
  says: publicMint takes the 0.4 ETH price with no signature, and refuses only in the WHITELIST state
  for:
  - what
- id: lib
  source: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the precompile and has no ERC-1271 branch
  for:
  - what
- id: setter
  source: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  file: MOV3_M1.sol
  lines:
  - 149
  - 151
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: cap
  source: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  file: MOV3_M1.sol
  line: 77
  has: require(_mintIndex <= MaxSupply - Reserved + reservedMinted, "Mint would exceed supply");
  says: mints stop once the index passes 425 plus the reserved tokens minted
  for:
  - what
- id: withdraw
  source: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  file: MOV3_M1.sol
  lines:
  - 157
  - 163
  has: function withdraw(address to) external onlyOwner {
  says: only the owner withdraws the mint proceeds
  for:
  - whose
- id: owner
  call: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  fn: owner()(address)
  is: '0xB457Dd3E6D006289C24d086F7D683d25ca30138d'
  says: the owner is set
  for:
  - action
  - evidence-1
  - justification
- id: owner-code
  code: '0xb457dd3e6d006289c24d086f7d683d25ca30138d'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xb457dd3e6d006289c24d086f7d683d25ca30138d'
  min: 41
  says: the owner account has sent transactions
  for:
  - action
  - justification
- id: signer-slot
  storage: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  slot: 11
  is: '0x000000000000000000000000fade30b12a9a8a7b1db4be3aeb2c14dc4ea262f9'
  says: the stored signer is 0xfade30b1...
  for:
  - justification
  - what
- id: signer-then
  storage: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  slot: 11
  at: 14455126
  is: '0x000000000000000000000000fade30b12a9a8a7b1db4be3aeb2c14dc4ea262f9'
  says: the same signer was stored when the whitelist mint went through
  for:
  - evidence-2
- id: signer-code
  code: '0xfade30b12a9a8a7b1db4be3aeb2c14dc4ea262f9'
  is: empty
  says: the signer account has no code yet
  for:
  - justification
- id: state
  call: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  fn: currentSaleState()(uint8)
  is: '4'
  says: the sale is in its PUBLIC state, which also lets whitelistMint pass
  for:
  - what
- id: minted
  call: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  fn: totalSupply()(uint256)
  is: '71'
  says: 71 tokens are minted
  for:
  - what
- id: reserved
  call: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  fn: reservedMinted()(uint256)
  is: '63'
  says: 63 reserved tokens are minted, so the cap is 488 and far from reached
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  is: '800000000000000000'
  says: the contract holds 0.8 ETH
  for:
  - whose
- id: tx
  tx: '0x8fd45820d6f98885e009e52b9434193a0c46d9567554bc34666241656abaa1e7'
  to: '0x80f6a2eb89f2488479794629ab6f09a38a616dd0'
  ok: true
  says: a whitelistMint call succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80f6a2eb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MOVΞ M1 NFT sale (verified MOV3_M1). whitelistMint requires an ECDSA signature recovering to
    the one stored signer (slot 11, 0xfade30b1, no code); setSigner (onlyOwner) replaces it and the owner 0xb457dd3e
    is a live account with no code (nonce 41). The sale is PUBLIC (state 4) and 72 is far under the 488 cap, so
    the signed path is open at the block; publicMint at 0.4 ETH needs no signature, so only the whitelist and its
    0.2 ETH discount are lost. Re-rated LOW -> INFORMATIONAL PQ-17 (a migration notice for the signer key). The
    0.8 ETH is mint proceeds only the owner withdraws (operator). The refuter agreed. Reader check: the evidence
    transaction 0x8fd45820 calls selector 0xf39c0dff, whitelistMint(bool,bytes); its tx check shows only that it
    succeeded. No corrections to the draft.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: whitelistMint requires ECDSA recover == stored signer (MOV3_M1.sol:103,123), setSigner is onlyOwner (149); signer has no code and nonce 0; no ERC-1271 branch, no duplicate card."
  claims: "97923c87b4d6ab98e4c28c199fcfad7a1d62c5e4605f63aa95d06e86bc188b2d"
related: []
---

## What happens

The M1 NFT sale mints whitelist tokens, some at a 0.2 ETH discount, only with a signature from one stored key. The sale is open. If that key's account takes real code, whitelist mints fail; the 0.4 ETH public mint still works, as does an EIP-7702 delegation.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x80f6a2eb89f2488479794629ab6f09a38a616dd0#code) recovers the signature with ECDSA and requires the stored signer; the owner replaces it with setSigner.
- [A whitelist mint](https://etherscan.io/tx/0x8fd45820d6f98885e009e52b9434193a0c46d9567554bc34666241656abaa1e7) went through with a signature from the same signer key.

## Reviewer notes

### Mechanism

whitelistMint (MOV3_M1.sol, lines 93-107) runs mintChecks (sale state at least WHITELIST, tx.origin == msg.sender, _mintIndex <= 425 + reservedMinted), then requires verifySignature(abi.encode(msg.sender, discounted), signature, signer); verifySignature (line 123) hashes, applies the eth_signed prefix and compares ECDSA.recover with the stored signer (slot 11). setSigner (lines 149-151, onlyOwner) replaces the signer. At block 26,438,999: currentSaleState is 4 (PUBLIC, which passes the whitelist check), totalSupply 71 and reservedMinted 63, so _mintIndex 72 is far under the cap of 488; the signer 0xfade30b1... is an account with no code and nonce 0 (signs off chain only); the owner 0xb457dd3e... is an account with no code and nonce 41. The contract holds 0.8 ETH of mint proceeds, which only the owner withdraws (lines 157-163). publicMint (lines 82-91) mints at 0.4 ETH without a signature while the state is PUBLIC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature only compares the ECDSA recovery (line 123; ECDSA.sol line 169 calls ecrecover).
- Ruled out: path closed: the state is PUBLIC (4) and 72 is under the cap of 425 + 63, so whitelistMint is open at the block; the owner can also change the state with setSaleState.
- Ruled out: a rated issue: the library calls ecrecover with no fixed gas amount, and the dossier lists no replays or recent calls (none in the 90 days to the block).
- Ruled out: signature-rechecked: a buyer acts on the signature at once by calling whitelistMint; nothing is held against the signer later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
