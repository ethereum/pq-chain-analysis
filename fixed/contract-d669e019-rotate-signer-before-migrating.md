---
id: contract-d669e019-rotate-signer-before-migrating
format: 2
title: bvgs.io token keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a token's key moves to real code; a signed withdrawal can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  code: bytecode
  code_url: https://etherscan.io/address/0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcea4199742ea93f23091fef77e31b14b59c8d315'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Set a new key for each token, through a signed withdrawal's new-key field, before that key's account takes
  real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmpkey
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 5b5f611c7582886122b1565b60018501549091506001600160a01b03808316911614611cc1576040517f8baa579f
  says: the recovered address must equal word 1 of the token's record, else InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a33320000000060a883015260c48083018290528551808403909101815260e49092019094528051920191909120909190868114611c6a576040517f8b56642d
  says: the signed hash is the eth_sign hash of the token's record, else InvalidMessageHash
  for:
  - evidence-1
- id: rotate
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 84556001600160a01b038516156109ab576001840180546001600160a01b0387167fffffffffffffffffffffffff0000000000000000000000000000000000000000909116179055
  says: after a valid signature the nonce is replaced and a nonzero new-key argument is stored as the token's key
  for:
  - action
  - evidence-2
  - justification
- id: owner-gate
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 5b336108b288611320565b6001600160a01b0316146108f2576040517f30cd7471
  says: the ETH withdrawal requires the caller to be the token's holder, else NotOwner
  for:
  - what
- id: verify-eth
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 5b6108fe86868984611b6e56
  says: the ETH withdrawal runs the signature check, passing its last argument as the new key
  for:
  - action
  - evidence-2
  - what
- id: verify-erc20
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 5b61103b87878a84611b6e56
  says: the ERC-20 withdrawal runs the same signature check
  for:
  - what
- id: verify-nft
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 5b6111cd87878a84611b6e56
  says: the NFT withdrawal runs the same signature check
  for:
  - what
- id: eth-send
  bytecode: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  has: 6040516001600160a01b0385169086156108fc029087905f818181858888f1
  says: the ETH withdrawal sends the amount to the recipient with transfer
  for:
  - what
- id: no-1271
  selector: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a key through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: key0
  call: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: '0x5596bf60013fdb1fbec3246b3571b91bd1badaa3'
  says: token 0's active key, read by its holder
  for:
  - evidence-3
- id: key0-slot
  storage: '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  slot: '0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ef'
  is: '0x0000000000000000000000005596bf60013fdb1fbec3246b3571b91bd1badaa3'
  says: word 1 of token 0's record in slot 0x0d, the key the signature check compares with, is the same address
  for:
  - evidence-3
- id: key0-code
  code: '0x5596bf60013fdb1fbec3246b3571b91bd1badaa3'
  is: empty
  says: token 0's key has no code at the block
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a'
  is: 1385990000000000
  says: the contract holds 0.00138599 ETH
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d669e019, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: bvgs.io (unverified): each token''s deposits leave only on its holder''s call with an ECDSA signature
    from that token''s stored key, and the key changes only after such a signature, so a key taking code locks them
    (funds-locked); no owner rescue. Candidate on bytecode. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: withdrawals compare ecrecover result with the token's stored key (InvalidSignature), no 1271 selectors, a signed withdrawal can store a new key; token 0 key codeless"
  claims: "7ed546f250a8426a6fe87e334c9563ce0d1608a13227ef449532746ad42a2477"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bag''s holder submits the withdrawal or key change after calling the bag key''s account first, whose code vouches for the signature it made; the key is replaceable before or after the migration by the signed rotation, and the payout goes to a recipient the holder names, so nothing else locks'
related: []
---

## What happens

This contract keeps ETH, tokens and NFTs per token and pays them out when the token's holder calls with a signature from the key stored for that token. If that key's account takes real code, its signature stops counting and the deposits stay put; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a#code) recovers the signer with ECDSA and compares it with the token's stored key; it has no ERC-1271 path.
- Each signed withdrawal can store a new key for the token ([code](https://etherscan.io/address/0xd669e019c9bfeccba0f3d1d5f3a2af51f7ef2b4a#code)).
- Token 0's key is [0x5596…daa3](https://etherscan.io/address/0x5596bf60013fdb1fbec3246b3571b91bd1badaa3), an account with no code; the contract holds 0.00138599 ETH.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Three withdrawal functions (selectors 0x0c48002d for ETH, 0x5d7d3876 for ERC-20, 0x6007315b for NFTs) first require msg.sender == ownerOf(tokenId) (error NotOwner) and then call one internal check. That check loads the token's record in mapping slot 0x0d (word 0: a nonce, word 1: the key), builds keccak256(abi.encodePacked(key, address(this), tokenId, nonce)), adds the eth_sign prefix and requires it to equal the hash passed in (InvalidMessageHash). It recovers the signature with an OpenZeppelin 4.x style ECDSA routine (string errors 'ECDSA: invalid signature'), which calls the precompile with all remaining gas, and requires the result to equal word 1 (InvalidSignature). It then sets a fresh nonce from prevrandao and, when the call's last argument (an address) is nonzero, stores it as the token's new key. The mint functions require a nonzero key (KeyRequired) and store it in the same record. The ETH withdrawal sends with transfer to a recipient the caller chooses, and can burn the token. Tokens 0 to 5 exist; all six are held by 0xa7a45b3a…ed64, an account with an EIP-7702 delegation; their keys are 0x5596…daa3 (tokens 0, 1), 0x0ad5…375f (2, 3) and 0x803f…53e6 (4, 5), none with code or transactions. The per-token ETH balances (mapping slot 0x0e) add up to the 0.00138599 ETH the address holds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: another way out for deposits: burn(uint256) only burns the token, and the contract owner's functions are setDefaultImageURI, renounceOwnership and transferOwnership; none releases a deposit.
- Ruled out: a key that already has code: the three stored keys have no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
